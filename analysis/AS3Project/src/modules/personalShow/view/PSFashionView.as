package modules.personalShow.view
{
   import modules.utils.Unify;
   
   public class PSFashionView extends PSBasicView
   {
      
      public function PSFashionView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "时装";
         this.onePageNum = 8;
         this.createItem();
         Unify.displayRank(items,4,2,2,118,152);
      }
      
      override protected function getItem() : PSBasicItem
      {
         return new Item();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import modules.personalShow.view.PSBasicItem;
import modules.utils.prop.Prop;
import org.moon.TipsManager;

class Item extends PSBasicItem
{
   
   protected var txtQua:TextField;
   
   public function Item()
   {
      super();
      this.itemBg.width = 177;
      this.itemBg.height = 157;
      this.txtName.x = 80;
      this.txtName.y = 100;
      this.txtQua = this.createTextField(0,0,70,23);
      this.txtQua.x = this.txtName.x;
      this.txtQua.y = this.txtName.y + 22;
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      prop = new Prop(itemVo.id);
      this.addChild(prop);
      this.txtName.text = prop.fashionVo.name;
      this.txtQua.htmlText = TipsManager.selectColor(prop.Quality.text + "品质",prop.Quality.color);
      if(prop.hasIcon)
      {
         setPropPos();
      }
      else
      {
         prop.loadComCallBack = setPropPos;
      }
   }
   
   protected function setPropPos() : void
   {
      prop.x = 62;
      prop.y = 22;
   }
}
