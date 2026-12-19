package
{
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import platforms.PlatformModelManager;
   
   public class ZmOnlineBtnBack extends Sprite
   {
      
      private var airasset:Class = airasset_swf;
      
      public function ZmOnlineBtnBack()
      {
         super();
         var _loc1_:Loader = new Loader();
         _loc1_.loadBytes(new airasset());
         _loc1_.contentLoaderInfo.addEventListener("complete",onc1);
      }
      
      protected function onc1(param1:Event) : void
      {
         var _loc3_:LoaderInfo = param1.currentTarget as LoaderInfo;
         var _loc2_:Class = _loc3_.applicationDomain.getDefinition("btn_goback") as Class;
         var _loc4_:SimpleButton = new _loc2_();
         _loc4_.x = 760;
         _loc4_.y = 30;
         this.addChild(_loc4_);
         _loc4_.addEventListener("click",this.onBtnBackClick);
      }
      
      protected function onBtnBackClick(param1:MouseEvent) : void
      {
         PlatformModelManager.goBack();
      }
   }
}

