package modules.activity.view
{
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.MovieClip;
   import modules.utils.LoadAction;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropList;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ActivityHelpView extends ActivityCopyView
   {
      
      private var hulushouHelp:MovieClip;
      
      private var mcTabBar:McTabBar;
      
      public function ActivityHelpView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("help_panel");
         hulushouHelp = getMovieClip("hulushouHelp");
      }
      
      override protected function render() : void
      {
         container = mainPanel["container"];
         this.addChild(mainPanel);
         this.addChild(hulushouHelp);
         hulushouHelp.x = 60;
         hulushouHelp.y = 70;
         mcTabBar = getMcTabBar(["btn_tzfx","btn_tzlx","btn_tzsx"],hulushouHelp);
         mcTabBar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(mcTabBar)
         {
            if(mcTabBar.tabbarIndex == 0)
            {
               loadIcon("20005_help_v2.jpg");
            }
            else if(mcTabBar.tabbarIndex == 1)
            {
               loadIcon("20009_help.jpg");
            }
            else if(mcTabBar.tabbarIndex == 2)
            {
               loadIcon("20073_help_v2.jpg");
            }
         }
      }
      
      public function loadIcon(param1:String) : void
      {
         if(PropList.dataActivity[param1] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            icon.x = 940 - icon.width >> 1;
            icon.y = 590 - icon.height >> 1;
            container.addChild(icon);
            loadAction = new LoadAction(icon);
            AssetManager.getIns().loadAsset(AssetsURL.getActivity(param1),"pic",onComplete);
         }
         else
         {
            addIcon();
         }
      }
      
      override public function dispose() : void
      {
         if(mcTabBar)
         {
            mcTabBar.dispose();
            mcTabBar = null;
         }
         super.dispose();
      }
   }
}

