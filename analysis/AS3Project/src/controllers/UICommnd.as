package controllers
{
   import flash.display.DisplayObject;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMapBase;
   import viewers.container.ToolBarViewer;
   import viewers.container.ToolBarViewerMediator;
   import viewers.container.layers.TopLayer;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.layers.UILayer;
   import viewers.container.layers.UILayerMediator;
   import viewers.container.uis.BottomBarViewer;
   import viewers.container.uis.BottomBarViewerMediator;
   
   public class UICommnd extends SimpleCommand
   {
      
      protected var load:load_moudule;
      
      public function UICommnd()
      {
         super();
      }
      
      public function addChild(param1:DisplayObject) : void
      {
         getUILayer().addChild(param1);
      }
      
      public function removeChild(param1:DisplayObject) : void
      {
         if(getUILayer().contains(param1))
         {
            getUILayer().removeChild(param1);
         }
      }
      
      protected function addLoad() : void
      {
         load = new load_moudule();
         addChild(load);
         load.loadmc.gotoAndStop(1);
      }
      
      protected function onProgree(... rest) : void
      {
         var _loc2_:Number = rest[0] / rest[1];
         load.txt.text = int(_loc2_ * 100) + "%";
         load.loadmc.gotoAndStop(int(_loc2_ * load.loadmc.totalFrames));
      }
      
      public function getBattleMap() : BattleMapBase
      {
         return facade.retrieveMediator("BattleMapMediator").getViewComponent() as BattleMapBase;
      }
      
      public function getUILayer() : UILayer
      {
         var _loc1_:UILayerMediator = facade.retrieveMediator("UILayerMediator") as UILayerMediator;
         return _loc1_.getViewComponent() as UILayer;
      }
      
      public function getTopLayer() : TopLayer
      {
         var _loc1_:TopLayerMediator = facade.retrieveMediator("TopLayerMediator") as TopLayerMediator;
         return _loc1_.getViewComponent() as TopLayer;
      }
      
      public function getBottomLayer() : BottomBarViewer
      {
         var _loc1_:BottomBarViewerMediator = facade.retrieveMediator("BottomBarViewer") as BottomBarViewerMediator;
         return _loc1_.getViewComponent() as BottomBarViewer;
      }
      
      public function getToolLayer() : ToolBarViewer
      {
         var _loc1_:ToolBarViewerMediator = facade.retrieveMediator("ToolBarViewerMediator") as ToolBarViewerMediator;
         return _loc1_.getViewComponent() as ToolBarViewer;
      }
   }
}

