package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class GuanYinBattleMap extends XingTianBattleMap
   {
      
      private var _birthPoints:Vector.<Point>;
      
      private var _run_tip1:AnimationMovieclip;
      
      private var _funDeadArr:Array = [];
      
      private var _dlxbDeadArr:Array = [];
      
      private var _totalTime:int = 100;
      
      private var _timer:Timer;
      
      private var _timeTip:MovieClip;
      
      private var _nowJf:int = 0;
      
      private var _mc_tipCla:Class;
      
      public function GuanYinBattleMap()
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
         getBgByName("bg11").visible = false;
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(_loc7_.userVo.charID == 3493 || _loc7_.userVo.charID == 3494 || _loc7_.userVo.charID == 3495)
         {
            _loc7_.addHatred(_player1.userVo.entitieId,999999);
            if(_player2)
            {
               _loc7_.addHatred(_player2.userVo.entitieId,999998);
            }
         }
         return _loc7_;
      }
      
      protected function createUI() : void
      {
         var _loc3_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc3_.viewer.createMask();
         var _loc4_:String = "qianshou";
         var _loc1_:Class = AssetManager.getIns().getClass(_loc4_,"fu_start_tip");
         _run_tip1 = new AnimationMovieclip(_loc1_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         _loc3_.viewer.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 130;
         _loc1_ = AssetManager.getIns().getClass(_loc4_,"fu_time_jf_tip");
         _timeTip = new _loc1_();
         tipsprite.addChild(_timeTip);
         _timeTip.x = 940 / 2;
         _timeTip.y = 0;
         _timeTip.txt_jf.text = _nowJf.toString();
         _timeTip.mc_dis["m1"].gotoAndStop(10);
         _timeTip.mc_dis["m2"].gotoAndStop(10);
         _loc1_ = AssetManager.getIns().getClass(_loc4_,"tip");
         var _loc2_:AnimationMovieclip = new AnimationMovieclip(_loc1_,false);
         _loc2_.x = 940 / 2;
         _loc2_.y = 200;
         tipsprite.addChild(_loc2_);
         this._mc_tipCla = AssetManager.getIns().getClass(_loc4_,"mc_tip");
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
         _timer = new Timer(onTimer,1000,0);
         _timer.start();
      }
      
      private function onTimer() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _totalTime -= 1;
         _nowJf = _nowJf + 1;
         BattleModelManager.getIns().levelInfo.addFU(1);
         if(_totalTime <= 0)
         {
            startDown();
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
         _timeTip.txt_jf.text = _nowJf.toString();
      }
      
      private function removeCamp2() : void
      {
         BattleModelManager.getIns().removeCamp(2);
      }
      
      override public function startDown() : void
      {
         var _loc1_:AnimationMovieclip = null;
         super.startDown();
         _timer.destroy();
         if(_nowJf < 60)
         {
            ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
         }
         else
         {
            removeCamp2();
            getBgByName("bg11").visible = true;
            goInNextScreen();
            ApplicationFacade.getInstance().sendNotification("CMD_DirectRevivePlayerCmd");
            _loc1_ = new AnimationMovieclip(this._mc_tipCla,false);
            _loc1_.x = 940 / 2;
            _loc1_.y = 590 / 2;
            tipsprite.addChild(_loc1_);
         }
      }
      
      override public function stop() : void
      {
         super.stop();
      }
      
      override public function goInNextScreen() : void
      {
         creteExitGateway();
         _isComplete = true;
         ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         if(!_map)
         {
            return null;
         }
         if(!map.layers)
         {
            return null;
         }
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
   }
}

