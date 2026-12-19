package modules.npcChange
{
   import flash.display.MovieClip;
   import models.configs.CommonConfig;
   import modules.basic.BasicView;
   import org.moon.sun.McButton;
   
   public class NpcChangeModule extends BasicView
   {
      
      public var mcButton:McButton;
      
      public function NpcChangeModule()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc1_:MovieClip = null;
         super.initialization();
         this.moduleName = "material";
         if(CommonConfig.giveTeacherFlower == 1)
         {
            _loc1_ = getMovieClip("btn_flower");
            this.addChild(_loc1_);
            mcButton = new McButton();
            mcButton.buttonmc = _loc1_;
            mcButton.addEvent();
            mcButton.isButtonModel = true;
         }
      }
      
      override public function dispose() : void
      {
         if(mcButton)
         {
            mcButton.removeEvent();
            mcButton.isButtonModel = false;
            mcButton.dispose();
            mcButton = null;
         }
         super.dispose();
      }
   }
}

