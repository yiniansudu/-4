package modules.collect.view
{
   import flash.text.TextField;
   import modules.basic.BasicChangeView;
   import modules.collect.model.CollectModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.Prop;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class CollectPowerView extends BasicChangeView
   {
      
      protected var mcBtn:McButton = new McButton();
      
      public function CollectPowerView()
      {
         super();
      }
      
      override protected function initNum() : void
      {
         initItemVos();
         var _loc1_:int = int(itemVos.length);
         initNumPageBar(_loc1_);
         setTitle("选择使用补充体力的道具");
         var _loc2_:TextField = CreateComponent.createTextField(300,360,211,25,"left",16);
         _loc2_.text = "道具不足时，可前往商城购买馒头";
         this.addChild(_loc2_);
         initNewBtn();
      }
      
      public function initItemVos() : void
      {
         itemVos = CollectModelManager.getIns().getPowerItemVos();
      }
      
      protected function setAssetName() : void
      {
         this.moduleName = "collect";
      }
      
      protected function initNewBtn() : void
      {
         setAssetName();
         mcBtn = createMcButton(null,null,"btn_shop");
         this.addChild(mcBtn.buttonmc);
         mcBtn.buttonmc.x = 560;
         mcBtn.buttonmc.y = 357;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("goshop");
      }
      
      override protected function sendEvent(param1:Prop) : void
      {
         this.newDispatchEvent("BUY_POWER",param1.ID);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         mcBtn.removeEvent();
         mcBtn.dispose();
         mcBtn = null;
      }
   }
}

