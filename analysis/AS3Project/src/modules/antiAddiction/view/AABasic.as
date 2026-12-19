package modules.antiAddiction.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   import modules.utils.prop.PropMessage;
   
   public class AABasic extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      public function AABasic()
      {
         this.moduleName = "antiAddiction";
         super();
      }
      
      public function initView(param1:String) : void
      {
         this.mainPanel = this.addMovieClip(param1);
         this.initButton();
      }
      
      protected function initButton() : void
      {
         this.simpleteButtons;
         for each(var _loc1_:SimpleButton in simpleBtns)
         {
            this.addBtnEventByName(_loc1_.name);
         }
      }
      
      override public function addBtnEventByName(param1:String) : SimpleButton
      {
         var _loc2_:SimpleButton = mainPanel[param1] as SimpleButton;
         _loc2_.addEventListener("click",onBtnClick);
         return _loc2_;
      }
      
      override public function removeBtnEventByName(param1:String) : void
      {
         var _loc2_:SimpleButton = mainPanel[param1] as SimpleButton;
         _loc2_.removeEventListener("click",onBtnClick);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         this.newDispatchEvent("event-click",_loc2_.name);
      }
      
      public function update() : void
      {
      }
      
      public function setChange() : void
      {
      }
      
      public function get param() : Object
      {
         return {};
      }
      
      override public function dispose() : void
      {
         for each(var _loc1_:SimpleButton in simpleBtns)
         {
            this.removeBtnEventByName(_loc1_.name);
         }
         super.dispose();
      }
   }
}

