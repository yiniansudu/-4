package modules.lockCloud
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.RecordNewManager;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.lockCloud.view.LockCloudItem;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   
   public class LockCloudModule extends ModuleBasic
   {
      
      private var items:Vector.<LockCloudItem>;
      
      public function LockCloudModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
      }
      
      private function createText() : void
      {
         var _loc1_:TextField = CreateComponent.createTextMultiline(42,481,520,50,"none",18);
         _loc1_.text = "副本说明：每个挑战者的属性将被锁定\n" + ItemVoManager.getIns().getTipsContentById(128) + "（每个礼包只能领取1次）";
         this.addChild(_loc1_);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:LockCloudItem = null;
         items = new Vector.<LockCloudItem>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new LockCloudItem();
            this.addChild(_loc1_);
            _loc1_.setData(ItemVoManager.getIns().dungeonRewardVos[_loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.y = 115;
            _loc1_.x = 137 + _loc2_ * 230;
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.backFunction(param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:LockCloudItem = null;
         RecordNewManager.getIns().activeList;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:* = null;
         super.destroy();
      }
   }
}

