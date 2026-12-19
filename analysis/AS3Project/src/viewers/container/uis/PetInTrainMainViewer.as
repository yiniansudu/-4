package viewers.container.uis
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.ApplicationFacade;
   import viewers.component.ViewerBasic;
   
   public class PetInTrainMainViewer extends ViewerBasic
   {
      
      private var _petIcons:Array = [];
      
      private var buz:SimpleButton;
      
      private var btn_shop:SimpleButton;
      
      public function PetInTrainMainViewer()
      {
         super();
      }
      
      override protected function init() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         super.init();
         var _loc1_:Class = _ass.getClass("mission","petTrain_petIcon");
         var _loc5_:int = 10;
         var _loc3_:int = 111;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = new _loc1_();
            addChild(_loc2_);
            _loc2_.x = _loc5_;
            _loc2_.y = _loc3_;
            _loc2_.head.gotoAndStop(1);
            _loc2_.head.visible = false;
            _loc2_.txt_lev.text = "";
            _loc5_ += 80;
            _petIcons.push(_loc2_);
            _loc4_++;
         }
         _loc1_ = _ass.getClass("mission","petTrain_buz");
         buz = new _loc1_();
         addChild(buz);
         buz.x = 270;
         buz.y = 4;
         buz.addEventListener("click",onBuzClick);
         _loc1_ = _ass.getClass("mission","petTrain_shop");
         btn_shop = new _loc1_();
         addChild(btn_shop);
         btn_shop.x = buz.x + 80 + 10;
         btn_shop.y = 4;
         btn_shop.addEventListener("click",onShopClick);
      }
      
      override public function destroy() : void
      {
         if(buz)
         {
            buz.removeEventListener("click",onBuzClick);
         }
         if(btn_shop)
         {
            btn_shop.removeEventListener("click",onShopClick);
         }
         super.destroy();
      }
      
      protected function onBuzClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_PET_NPC_TRAIN",0);
      }
      
      protected function onShopClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_SHOP",6);
      }
      
      public function updatePetIcon(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _petIcons.length)
         {
            _petIcons[_loc3_].head.visible = false;
            _petIcons[_loc3_].txt_lev.text = "";
            _loc3_++;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _petIcons[_loc2_].head.visible = true;
            _petIcons[_loc2_].head.gotoAndStop(param1[_loc2_].frame);
            _petIcons[_loc2_].txt_lev.text = param1[_loc2_].lev;
            _loc2_++;
         }
      }
   }
}

