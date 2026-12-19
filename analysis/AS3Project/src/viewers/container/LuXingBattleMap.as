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
   import models.vo.DropVO;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.DropEntity;
   
   public class LuXingBattleMap extends BattleMap
   {
      
      private static const Yu1:int = 500101;
      
      private static const Yu2:int = 500201;
      
      private static const XianHeId:int = 500301;
      
      private static const LU_UI_NAME:String = "lu";
      
      private var _birthPoints:Vector.<Point>;
      
      private var _monscale:Vector.<int>;
      
      private var _run_tip1:AnimationMovieclip;
      
      private var _funDeadArr:Array = [];
      
      private var _dlxbDeadArr:Array = [];
      
      private var _totalTime:int = 60;
      
      private var _timer:Timer;
      
      private var _timeTip:MovieClip;
      
      private var _nowJf:int = 0;
      
      private var _heNum:int = 0;
      
      public function LuXingBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:int = 0;
         super.onMapComplete(param1);
         _birthPoints = new Vector.<Point>();
         _monscale = new Vector.<int>();
         _loc2_ = 0;
         while(_loc2_ < _createMonsterTriggers[0].monsterBirths.length)
         {
            _birthPoints.push(new Point(_createMonsterTriggers[0].monsterBirths[_loc2_].x,_createMonsterTriggers[0].monsterBirths[_loc2_].y));
            _monscale.push(_createMonsterTriggers[0].monsterBirths[_loc2_].scaleX);
            _loc2_++;
         }
         GameFrame.getCurrentFrame().pause();
         createUI();
      }
      
      protected function createUI() : void
      {
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         var _loc1_:Class = AssetManager.getIns().getClass("lu","fu_start_tip");
         _run_tip1 = new AnimationMovieclip(_loc1_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         _loc2_.viewer.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 130;
         _loc1_ = AssetManager.getIns().getClass("lu","fu_time_jf_tip");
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
         createYu1();
         createYu2();
         _timer = new Timer(onTimer,1000,0);
         _timer.start();
         GameFrame.juggler.delayCall(createXH,10000);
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
      
      private function createYu1() : void
      {
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createYu1,1000);
         var _loc1_:Array = MathUtil.randNum(0,_birthPoints.length - 1);
         send(500101,_birthPoints[_loc1_[0]],_monscale[_loc1_[0]]);
      }
      
      private function createYu2() : void
      {
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createYu2,2500);
         var _loc1_:Array = MathUtil.randNum(0,_birthPoints.length - 1);
         send(500201,_birthPoints[_loc1_[0]],_monscale[_loc1_[0]]);
      }
      
      private function createXH() : void
      {
         if(_totalTime <= 0)
         {
            return;
         }
         if(isDeleted)
         {
            return;
         }
         GameFrame.juggler.delayCall(createXH,10000);
         if(_heNum >= 2)
         {
            return;
         }
         var _loc3_:Number = 300;
         var _loc2_:Array = [new Point(0,_loc3_),new Point(1200,_loc3_)];
         var _loc1_:Point = _loc2_[int(BattleModelManager.getIns().getRandom() * _loc2_.length)];
         send(500301,_loc1_,1);
         _heNum = _heNum + 1;
      }
      
      private function send(param1:int, param2:Point, param3:int) : void
      {
         var _loc5_:MonsterConfigVO = ManModelManager.getIns().getManById(param1,"monster") as MonsterConfigVO;
         if(_levInfo.level > 1)
         {
            _loc5_ = ManModelManager.getIns().getManByTypeId(param1,"monster",_levInfo.level) as MonsterConfigVO;
         }
         var _loc6_:Vector2D = new Vector2D(param2.x,param2.y);
         var _loc4_:UserVO = UserVO.buildFrom(_loc5_);
         _loc4_.type = "monster";
         _loc4_.charID = _loc5_.id;
         _loc4_.campId = 2;
         _loc4_.configVo = _loc5_.clone();
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc4_,
            "pos":_loc6_,
            "birthId":1,
            "scaleX":param3
         });
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(param1.campId == 2)
         {
            param3 = 1;
         }
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         _loc7_.dieVelocity.x = _loc7_.dieVelocity.y = 0;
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
         if(!param2)
         {
            if(param1.id == 500301)
            {
               _heNum = _heNum - 1;
            }
         }
      }
      
      override public function removeDrop(param1:DropEntity) : void
      {
         var _loc2_:int = 0;
         if(!param1)
         {
            return;
         }
         var _loc3_:DropVO = param1.drovo;
         if(_loc3_.getIsLuX())
         {
            _loc2_ = 1;
            if(_loc3_.id == 100000001)
            {
               _loc2_ = 5;
            }
            BattleModelManager.getIns().levelInfo.addFU(-_loc2_);
         }
         BattleModelManager.getIns().removeDrop(param1);
         param1.destory();
      }
   }
}

