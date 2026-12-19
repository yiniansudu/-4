package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.managers.ResourceManager;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   
   public class ZhuoBattleMap extends BattleMap
   {
      
      private var _timeTip:MovieClip;
      
      private var _nowJf:int = 0;
      
      private var _totalTime:int = 60;
      
      private var _timer:Timer;
      
      private var _run_tip1:AnimationMovieclip;
      
      public function ZhuoBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         GameFrame.getCurrentFrame().pause();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("ui3011"),"swf",onAssok);
      }
      
      private function onAssok(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:Class = AssetManager.getIns().getClass("ui3011","fu_start_tip");
         _run_tip1 = new AnimationMovieclip(_loc2_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         tipsprite.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 130;
         var _loc4_:Class = _loc3_.loaderInfo.applicationDomain.getDefinition("ass_time_jf_tip") as Class;
         _timeTip = new _loc4_();
         _timeTip.y = 10;
         _timeTip.x = 940 / 2;
         tipsprite.addChild(_timeTip);
         _timeTip.x = 940 / 2;
         _timeTip.y = 0;
         _timeTip.mc_dis["m1"].gotoAndStop(1);
         _timeTip.mc_dis["m2"].gotoAndStop(7);
      }
      
      protected function onTip1C(param1:Event) : void
      {
         if(isDeleted)
         {
            return;
         }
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
      
      override public function goInNextScreen() : void
      {
         if(_timer)
         {
            _timer.pause();
         }
         super.goInNextScreen();
      }
      
      private function onTimer() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(isDeleted)
         {
            return;
         }
         _totalTime -= 1;
         if(_totalTime <= 0)
         {
            _timer.destroy();
            ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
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
      
      override public function destroy() : void
      {
         if(_timer)
         {
            _timer.destroy();
            _timer = null;
         }
         super.destroy();
      }
      
      override protected function getNeedEnerNpcKeyUp() : Boolean
      {
         return false;
      }
   }
}

