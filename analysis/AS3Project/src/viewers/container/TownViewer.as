package viewers.container
{
   import com.game.net.AssetManager;
   import com.game.view.component.Component;
   import flash.display.MovieClip;
   import models.managers.UserModelManager;
   import viewers.container.uis.ToolRightBarViewer;
   
   public class TownViewer extends Component
   {
      
      private var _ass:AssetManager;
      
      private var _mc:MovieClip;
      
      private var _toolBar:ToolBarViewer;
      
      private var _toolRightBar:ToolRightBarViewer;
      
      private var _map:TownMap;
      
      public function TownViewer()
      {
         super();
      }
      
      public function get map() : TownMap
      {
         return _map;
      }
      
      public function get toolBar() : ToolBarViewer
      {
         return _toolBar;
      }
      
      public function get toolRightBar() : ToolRightBarViewer
      {
         return _toolRightBar;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         _ass = AssetManager.getIns();
         _map = new TownMap(UserModelManager.getIns().townID);
         addChild(_map);
         _toolBar = new ToolBarViewer();
         addChild(_toolBar);
         _toolRightBar = new ToolRightBarViewer();
         addChild(_toolRightBar);
      }
   }
}

