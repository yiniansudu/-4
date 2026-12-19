package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   
   public class FuBattleMap extends BattleMap
   {
      
      private static const FUId:int = 400101;
      
      private static const ZHONGId:int = 400601;
      
      private static const DLXBIds:Array = [400201,400301,400401,400501];
      
      private static const FBIds:Array = [400801,400701];
      
      private var _birthPoints:Vector.<Point>;
      
      private var _run_tip1:AnimationMovieclip;
      
      private var _funDeadArr:Array = [];
      
      private var _dlxbDeadArr:Array = [];
      
      private var _totalTime:int = 60;
      
      private var _timer:Timer;
      
      private var _timeTip:MovieClip;
      
      private var _nowJf:int = 0;
      
      public function FuBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:int = 0;
         super.onMapComplete(param1);
         _birthPoints = new Vector.<Point>();
         _loc2_ = 0;
         while(_loc2_ < _createMonsterTriggers[0].monsterBirths.length)
         {
            _birthPoints.push(new Point(_createMonsterTriggers[0].monsterBirths[_loc2_].x,_createMonsterTriggers[0].monsterBirths[_loc2_].y));
            _loc2_++;
         }
         GameFrame.getCurrentFrame().pause();
         createUI();
      }
      
      protected function createUI() : void
      {
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         var _loc3_:String = "fu";
         var _loc1_:Class = AssetManager.getIns().getClass(_loc3_,"fu_start_tip");
         _run_tip1 = new AnimationMovieclip(_loc1_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         _loc2_.viewer.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 130;
         _loc1_ = AssetManager.getIns().getClass(_loc3_,"fu_time_jf_tip");
         _timeTip = new _loc1_();
         tipsprite.addChild(_timeTip);
         _timeTip.x = 940 / 2;
         _timeTip.y = 0;
         _timeTip.txt_jf.text = _nowJf.toString();
         _timeTip.mc_dis["m1"].gotoAndStop(1);
         _timeTip.mc_dis["m2"].gotoAndStop(7);
      }
      
      protected function onTip1C(param1:Event) : void
      {
         param1.currentTarget.removeEventListener("complete",onTip1C);
         start();
      }
      
      private function start() : void
      {
         GameFrame.getCurrentFrame().resume();
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.viewer.removeMask();
         createFu();
         _timer = new Timer(onTimer,1000,0);
         _timer.start();
      }
      
      private function onTimer() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _totalTime -= 1;
         if(_totalTime <= 0)
         {
            _timer.destroy();
            goInNextScreen();
            removeCamp2();
         }
         var _loc1_:Array = String(_totalTime).split("");
         _loc1_ = _loc1_.reverse();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _timeTip.mc_dis["m" + (_loc2_ + 1)].gotoAndStop(1);
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _timeTip.mc_dis["m" + (_loc3_ + 1)].gotoAndStop(int(_loc1_[_loc3_]) + 1);
            _loc3_++;
         }
      }
      
      private function removeCamp2() : void
      {
         BattleModelManager.getIns().removeCamp(2);
      }
      
      private function createFu() : void
      {
         var _loc4_:int = 0;
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createFu,10000);
         var _loc2_:Array = MathUtil.randNum(0,_birthPoints.length - 1);
         var _loc3_:int = 6;
         var _loc1_:Vector.<Entity> = BattleModelManager.getIns().getPlayerByTypeId(400101);
         _loc3_ = 6 - _loc1_.length;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            send(400101,_birthPoints[_loc2_[_loc4_]]);
            _loc4_++;
         }
      }
      
      private function send(param1:int, param2:Point) : void
      {
         var _loc4_:MonsterConfigVO = ManModelManager.getIns().getManById(param1,"monster") as MonsterConfigVO;
         if(_levInfo.level > 1)
         {
            _loc4_ = ManModelManager.getIns().getManByTypeId(param1,"monster",_levInfo.level) as MonsterConfigVO;
         }
         var _loc5_:Vector2D = new Vector2D(param2.x,param2.y);
         var _loc3_:UserVO = UserVO.buildFrom(_loc4_);
         _loc3_.type = "monster";
         _loc3_.charID = _loc4_.id;
         _loc3_.campId = 2;
         _loc3_.configVo = _loc4_.clone();
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc3_,
            "pos":_loc5_,
            "birthId":1,
            "scaleX":1
         });
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = null;
         if(param1.type == "monster" && param1.campId == 2)
         {
            param3 = 1;
            _loc7_ = super.createMonster(param1,param2,param3,param4,param5);
            _loc7_.dieVelocity.x = _loc7_.dieVelocity.y = 0;
         }
         else
         {
            _loc7_ = super.createMonster(param1,param2,param3,param4,param5);
         }
         return _loc7_;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(_nowJf != _levInfo.fu)
         {
            _nowJf = _levInfo.fu;
            _timeTip.txt_jf.text = _nowJf.toString();
         }
      }
      
      override public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
         var _loc9_:Array = null;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc13_:String = null;
         var _loc5_:Class = null;
         var _loc12_:AnimationMovieclip = null;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         if(!param2)
         {
            _loc9_ = MathUtil.randNum(0,_birthPoints.length - 1);
            if(param1.typeId == 400101)
            {
               _funDeadArr.push(param1.typeId);
               if(_funDeadArr.length >= 3)
               {
                  _loc11_ = getDLSBByRandom();
                  _funDeadArr.splice(0,3);
                  send(_loc11_,_birthPoints[_loc9_[0]]);
               }
            }
            else if(DLXBIds.indexOf(param1.typeId) != -1)
            {
               _dlxbDeadArr.push(param1.typeId);
               _loc8_ = 0;
               while(_loc8_ < 3)
               {
                  _loc10_ = int(_dlxbDeadArr[_loc8_]);
                  _loc10_ = DLXBIds.indexOf(_loc10_);
                  if(_loc10_ > -1)
                  {
                     _loc10_ += 2;
                  }
                  else
                  {
                     _loc10_ = 1;
                  }
                  _timeTip["mc_dlxb" + (_loc8_ + 1)].gotoAndStop(_loc10_);
                  _loc8_++;
               }
               _loc13_ = "fu";
               if(_dlxbDeadArr.length >= 3)
               {
                  _loc6_ = checksame3(_dlxbDeadArr);
                  _loc7_ = checksame2(_dlxbDeadArr);
                  if(_loc6_)
                  {
                     _loc11_ = int(FBIds[0]);
                     _loc5_ = AssetManager.getIns().getClass(_loc13_,"mc_show_fa");
                  }
                  else if(_loc7_)
                  {
                     _loc11_ = 400601;
                     _loc5_ = AssetManager.getIns().getClass(_loc13_,"mc_show_zhong");
                  }
                  else
                  {
                     _loc11_ = int(FBIds[1]);
                     _loc5_ = AssetManager.getIns().getClass(_loc13_,"mc_show_bai");
                  }
                  _loc12_ = new AnimationMovieclip(_loc5_,false);
                  _loc12_.addEventListener("complete",onAcom);
                  _loc12_.x = -35;
                  _loc12_.y = 90;
                  _timeTip.addChild(_loc12_);
                  send(_loc11_,_birthPoints[_loc9_[0]]);
                  _dlxbDeadArr.splice(0,3);
               }
            }
         }
      }
      
      protected function onAcom(param1:Event) : void
      {
         var _loc2_:int = 0;
         param1.currentTarget.removeEventListener("complete",onAcom);
         if(_dlxbDeadArr.length == 0)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _timeTip["mc_dlxb" + (_loc2_ + 1)].gotoAndStop(1);
               _loc2_++;
            }
         }
      }
      
      private function checksame3(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1[0]);
         _loc3_ = 1;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] != _loc2_)
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      private function checksame2(param1:Array) : Boolean
      {
         var _loc2_:Boolean = false;
         if(param1[0] == param1[1])
         {
            _loc2_ = true;
         }
         else if(param1[0] == param1[2])
         {
            _loc2_ = true;
         }
         else if(param1[1] == param1[2])
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      private function getDLSBByRandom() : int
      {
         var _loc1_:int = DLXBIds.length * BattleModelManager.getIns().getRandom();
         return DLXBIds[_loc1_];
      }
      
      private function getFBByRandom() : int
      {
         var _loc1_:int = FBIds.length * BattleModelManager.getIns().getRandom();
         return FBIds[_loc1_];
      }
   }
}

