package viewers.container
{
   import com.game.engine.animation.DelayedCall;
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
   import viewers.component.WeatherTrigger;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   
   public class ShouXingBattleMap extends BattleMap
   {
      
      public static const ChongTypeID:int = 600101;
      
      private static const FeiTypeID:int = 600201;
      
      private static const XueTypeID:int = 600601;
      
      private static const YueTypeID:int = 600501;
      
      public static const TaoTypeID:int = 600301;
      
      private var _birthPoints1:Vector.<Point>;
      
      private var _birthPoints2:Vector.<Point>;
      
      private var _run_tip1:AnimationMovieclip;
      
      private var _funDeadArr:Array = [];
      
      private var _dlxbDeadArr:Array = [];
      
      private var _totalTime:int = 60;
      
      private var _timer:Timer;
      
      private var _timeTip:MovieClip;
      
      private var _nowJf:int = 0;
      
      private var _taozi:MonsterEntity;
      
      private var _lasetJiFeng:int = 0;
      
      public function ShouXingBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:int = 0;
         super.onMapComplete(param1);
         _birthPoints1 = new Vector.<Point>();
         _birthPoints2 = new Vector.<Point>();
         _loc2_ = 0;
         while(_loc2_ < _createMonsterTriggers[0].monsterBirths.length)
         {
            if(_createMonsterTriggers[0].monsterBirths[_loc2_].y < 200)
            {
               _birthPoints2.push(new Point(_createMonsterTriggers[0].monsterBirths[_loc2_].x,_createMonsterTriggers[0].monsterBirths[_loc2_].y));
            }
            else
            {
               _birthPoints1.push(new Point(_createMonsterTriggers[0].monsterBirths[_loc2_].x,_createMonsterTriggers[0].monsterBirths[_loc2_].y));
            }
            _loc2_++;
         }
         GameFrame.getCurrentFrame().pause();
         createUI();
      }
      
      protected function createUI() : void
      {
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         var _loc3_:String = "shou";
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
         _levInfo.fu = 20;
         _levInfo.fu2 = 20;
         GameFrame.juggler.delayCall(createShou1,1000);
         GameFrame.juggler.delayCall(createShou2,2500);
         GameFrame.juggler.delayCall(createShou3,10000);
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
            _lasetJiFeng = _nowJf;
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
      
      private function createShou1() : void
      {
         var _loc3_:int = 0;
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createShou1,1000);
         var _loc1_:Array = MathUtil.randNum(0,_birthPoints1.length - 1);
         var _loc2_:int = 1;
         _loc2_ = 1;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            send(600101,_birthPoints1[_loc1_[_loc3_]]);
            _loc3_++;
         }
      }
      
      private function createShou2() : void
      {
         var _loc3_:int = 0;
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createShou2,2500);
         var _loc1_:Array = MathUtil.randNum(0,_birthPoints2.length - 1);
         var _loc2_:int = 1;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            send(600201,_birthPoints2[_loc1_[_loc3_]]);
            _loc3_++;
         }
      }
      
      private function createShou3() : void
      {
         var _loc4_:int = 0;
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createShou3,10000);
         var _loc3_:int = 1;
         var _loc1_:int = 600501;
         if(BattleModelManager.getIns().getRandom() > 0.5)
         {
            _loc1_ = 600601;
         }
         var _loc2_:Point = new Point(300,0);
         if(BattleModelManager.getIns().getRandom() > 0.5)
         {
            _loc2_ = new Point(900,0);
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            send(_loc1_,_loc2_);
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
            "birthId":1
         });
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = null;
         if(param1.type == "monster" && param1.campId == 2)
         {
            param3 = 1;
            _loc7_ = super.createMonster(param1,param2,param3,param4,param5);
            if(_loc7_)
            {
               _loc7_.dieVelocity.x = _loc7_.dieVelocity.y = 0;
            }
         }
         else
         {
            _loc7_ = super.createMonster(param1,param2,param3,param4,param5);
         }
         if(param1.configVo.typeId == 600301)
         {
            _taozi = _loc7_;
         }
         else if(_taozi)
         {
            if(_loc7_)
            {
               _loc7_.addHatred(_taozi.userVo.entitieId,999999);
            }
         }
         return _loc7_;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         if(!_timer)
         {
            return;
         }
         super.onEnter(param1);
         if(_lasetJiFeng != 0)
         {
            _levInfo.fu = _lasetJiFeng;
            BattleModelManager.getIns().removeCamp(2);
         }
         if(_nowJf != _levInfo.fu)
         {
            _nowJf = _levInfo.fu;
            _timeTip.txt_jf.text = _nowJf.toString();
         }
         if(_nowJf <= 0)
         {
            _timer.pause();
            ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
         }
         if(_taozi)
         {
            changeTaoziSize();
         }
      }
      
      private function changeTaoziSize() : void
      {
         var _loc1_:Number = 1;
         if(_levInfo.fu <= 79 && _levInfo.fu >= 60)
         {
            _loc1_ = 0.9;
         }
         else if(_levInfo.fu <= 59 && _levInfo.fu >= 40)
         {
            _loc1_ = 0.8;
         }
         else if(_levInfo.fu <= 39 && _levInfo.fu >= 20)
         {
            _loc1_ = 0.7;
         }
         else if(_levInfo.fu <= 19)
         {
            _loc1_ = 0.6;
         }
         _taozi.display.scaleX = _taozi.display.scaleY = _loc1_;
      }
      
      override public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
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
      
      override public function addWeather(param1:WeatherTrigger) : void
      {
         var _loc3_:int = 0;
         var _loc2_:DelayedCall = null;
         super.addWeather(param1);
         if(param1.properties.properties.name == "rain")
         {
            _loc3_ = 0;
            while(_loc3_ < 10)
            {
               _loc2_ = GameFrame.juggler.delayCall(addScore,1000 * (_loc3_ + 1));
               _loc3_++;
            }
         }
      }
      
      private function addScore() : void
      {
         BattleModelManager.getIns().levelInfo.addFU(1);
      }
   }
}

