package modules.personalShow.view
{
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   
   public class PSFaBaoView extends PSBasicView
   {
      
      public function PSFaBaoView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "法宝";
         this.onePageNum = 8;
         this.createItem();
         Unify.displayRank(items,4,2,2,118,152);
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:ItemVo = null;
         var _loc4_:int = 0;
         datas = [];
         bagVo = PSDataManager.getIns().getBag(int(param1)) as BagVO;
         bagVo.iterator.reset();
         while(bagVo.iterator.hasNext())
         {
            _loc3_ = bagVo.iterator.next() as ItemVo;
            if(String(_loc3_.id).substr(0,1) === "4")
            {
               datas.push(_loc3_);
            }
         }
         Unify.arraySortByParam(datas,"level",true);
         var _loc2_:Object = {};
         _loc4_ = 0;
         while(_loc4_ < datas.length)
         {
            _loc3_ = datas[_loc4_];
            if(_loc2_[_loc3_.id])
            {
               datas.splice(_loc4_,1);
               _loc4_--;
            }
            else
            {
               _loc2_[_loc3_.id] = _loc3_;
            }
            _loc4_++;
         }
         this.total = datas.length;
         this.createNumPage();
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
import models.vo.module.ItemVoManager;
import models.vo.module.MagicweaponVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.IconLoad;

class Item extends PSBasicItem
{
   
   private var txtFight:TextField;
   
   public function Item()
   {
      super();
      this.itemBg.width = 177;
      this.itemBg.height = 157;
      this.txtName.x = 40;
      this.txtName.y = 125;
      this.txtName.width = 102;
      this.txtFight = this.createTextField(42,130,115,23);
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      var _loc2_:MagicweaponVo = ItemVoManager.getIns().getMagicweaponVoById(itemVo.id);
      this.txtName.text = "Lv." + itemVo.level + " " + _loc2_.name;
      if(iconLoad)
      {
         this.removeChild(iconLoad);
         iconLoad = null;
      }
      iconLoad = new IconLoad();
      iconLoad.type = "person";
      this.addChild(iconLoad);
      iconLoad.load(itemVo.id + ".png",0,0,null,callBack);
   }
   
   private function callBack() : void
   {
      iconLoad.x = (itemBg.width - iconLoad.width) / 2;
      iconLoad.y = 20;
   }
}
