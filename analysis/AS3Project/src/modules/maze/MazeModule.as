package modules.maze
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextField;
   import modules.ModuleBasic;
   import modules.maze.view.EndShow;
   import modules.maze.view.MazeGame;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MazeModule extends ModuleBasic
   {
      
      private var mazeGame:MazeGame;
      
      private var maskSprite:Sprite;
      
      private var title:TextField;
      
      private var endShow:EndShow;
      
      public function MazeModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "maze";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         mazeGame = new MazeGame(mainContent.container.width,mainContent.container.height);
         mainContent.container.addChild(mazeGame);
         mainContent.container.mask = mainContent.maskMc;
         endShow = new EndShow();
         endShow.newAddEventListener("TIMEOVER",onTimeOver);
         endShow.newAddEventListener("REMOVEMAIN",onTimeOver);
         endShow.x = 170;
         endShow.y = 175;
         title = CreateComponent.createTextField(170,136,298,27,"left",20,16750848);
         this.addChild(title);
         title.text = "目标：寻找迷宫里的宝箱";
         mazeGame.newAddEventListener("find",onFind);
         this.createTitleText(481,525,1,Unify.getEndTimeById(1192));
      }
      
      private function onTimeOver(param1:MoonEvent) : void
      {
         if(mazeGame)
         {
            if(param1.type == "TIMEOVER")
            {
               mazeGame.restart();
               if(this.contains(endShow))
               {
                  this.removeChild(endShow);
               }
            }
            else
            {
               this.backFunction(-1);
            }
         }
      }
      
      public function getBoxPoint() : Point
      {
         return mazeGame.openBox.localToGlobal(new Point());
      }
      
      private function onFind(param1:MoonEvent) : void
      {
         this.backFunction(int(param1.data));
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function setItemId(param1:int, param2:int = 2000) : void
      {
         mazeGame.setItemId(param1);
         endShow.setItemId(param1,param2);
         this.addChild(endShow);
      }
      
      override public function destroy() : void
      {
         mazeGame.dispose();
         mazeGame = null;
         endShow.removeFromParent(true);
         endShow = null;
         super.destroy();
      }
   }
}

