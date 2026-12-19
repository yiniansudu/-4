package modules.everyDayActive
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.ModuleBasic;
   import modules.basic.IData;
   import modules.everyDayActive.model.EveryDayVo;
   import modules.utils.Unify;
   
   public class EveryDayActiveModule extends ModuleBasic implements IData
   {
      
      private var dayTxt:TextField;
      
      private var weekTxt:TextField;
      
      public function EveryDayActiveModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "everyDayActive";
         mainContent = getMovieClip("main_panel");
         Unify.imageGray(mainContent.getChildAt(0));
         this.addChild(mainContent);
         createText();
      }
      
      private function createText() : void
      {
         dayTxt = createTextField(233,131,56,39,"center",30,16776960);
         weekTxt = createTextField(216,505,80,32,"center",24,16776960);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:EveryDayVo = param1 as EveryDayVo;
         dayTxt.text = "" + _loc2_.dayActivePoint;
         weekTxt.text = "" + _loc2_.activePoint;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

