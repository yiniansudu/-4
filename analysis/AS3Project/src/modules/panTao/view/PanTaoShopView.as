package modules.panTao.view
{
   import models.vo.module.ItemVoManager;
   import modules.shop.model.ShopModelManager;
   import modules.shop.view.ShopBasicView;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   
   public class PanTaoShopView extends ShopBasicView
   {
      
      private var item1:int = 143400004;
      
      private var item2:int = 143300021;
      
      private var help:TipEvent;
      
      public function PanTaoShopView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         ShopModelManager.getIns().shopType = 24;
         px = 154;
         py = 124;
         numPagY = 520;
         gx = 8;
         gy = 12;
      }
      
      override protected function render() : void
      {
         super.render();
         help = new TipEvent(this.mainPanel);
         help.addDisplayEvent("item1",0,ItemVoManager.getIns().getPropName(item1));
         help.addDisplayEvent("item2",0,ItemVoManager.getIns().getPropName(item2));
         txtTime = this.createTextField(617,522,291,25,"center",18,15071998,true,731714);
         txtTime.text = Unify.tip(415);
      }
      
      override protected function createTextMoney() : void
      {
         moneyTxt = createText(644,78,16777215);
         moneyTxt2 = createText(773,78,16777215);
      }
      
      override public function updateMoney() : void
      {
         moneyTxt.text = "" + Unify.getItemNumById(item1);
         moneyTxt2.text = "" + Unify.getItemNumById(item2);
      }
   }
}

