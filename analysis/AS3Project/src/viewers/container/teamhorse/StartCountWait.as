package viewers.container.teamhorse
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.display.Sprite;
   import flash.events.Event;
   import models.managers.ResourceManager;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   
   public class StartCountWait
   {
      
      private var _run_tip1:AnimationMovieclip;
      
      private var _tipsprite:Sprite;
      
      private var link:String;
      
      private var cb:Function;
      
      public function StartCountWait(param1:Sprite, param2:String, param3:Function = null, param4:Boolean = true)
      {
         super();
         this.cb = param3;
         this.link = param2;
         this._tipsprite = param1;
         if(!param2)
         {
            return;
         }
         createUI();
         if(param4 && GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().pause();
         }
      }
      
      private function createUI() : void
      {
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.viewer.createMask();
         var _loc3_:String = ResourceManager.getIns().getAssetURLByName("teamhorseMission");
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(_loc3_);
         if(!_loc2_)
         {
            AssetManager.getIns().loadAsset(_loc3_,"swf",onLoadUI);
         }
         else
         {
            this.onLoadUI(null);
         }
      }
      
      private function onLoadUI(... rest) : void
      {
         var _loc2_:Class = AssetManager.getIns().getClass("teamhorseMission",this.link);
         if(!_loc2_)
         {
            return;
         }
         _run_tip1 = new AnimationMovieclip(_loc2_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         _tipsprite.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 130;
      }
      
      protected function onTip1C(param1:Event) : void
      {
         this.cb && this.cb();
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.removeMask();
      }
   }
}

