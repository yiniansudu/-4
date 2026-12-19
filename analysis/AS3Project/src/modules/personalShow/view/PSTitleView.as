package modules.personalShow.view
{
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class PSTitleView extends PSBasicView
   {
      
      public function PSTitleView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "称号";
         this.onePageNum = 12;
         this.createItem();
         Unify.displayRank(items,3,10,10,118,152);
      }
      
      override protected function sortDatas() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemVo = null;
         var _loc2_:TitleVo = null;
         _loc3_ = 0;
         while(_loc3_ < datas.length)
         {
            _loc1_ = datas[_loc3_];
            _loc2_ = ItemVoManager.getIns().getTitleVoById(_loc1_.id);
            _loc1_.level = _loc2_.lv;
            _loc3_++;
         }
         Unify.arraySortByParam(datas,"level",true);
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

import modules.personalShow.view.PSBasicItem;
import modules.utils.Unify;
import modules.utils.prop.Prop;

class Item extends PSBasicItem
{
   
   public function Item()
   {
      super();
      this.itemBg.width = 230;
      this.itemBg.height = 74;
      this.txtName.x = 110;
      this.txtName.y = 46;
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      prop = new Prop(itemVo.id);
      this.addChild(prop);
      this.txtName.text = "等级：" + Unify.getLevelFormat(itemVo.level);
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
      prop.x = (itemBg.width - prop.width) / 2;
      prop.y = 6;
   }
}
