package modules.personalShow.view
{
   import models.vo.wing.WingItemVo;
   import models.vo.wing.WingListVo;
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   
   public class PSWingView extends PSBasicView
   {
      
      public function PSWingView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "翅膀";
         this.onePageNum = 12;
         this.createItem();
         Unify.displayRank(items,4,4,16,118,152);
      }
      
      override public function setData(param1:Object) : void
      {
         var vo:WingItemVo;
         var dic:Object;
         var da:*;
         var id:int;
         var data:Object = param1;
         datas = [];
         var wingListVo:WingListVo = PSDataManager.getIns().getBag(int(data)) as WingListVo;
         var i:int = 0;
         while(i < wingListVo.currentList.length)
         {
            vo = wingListVo.currentList[i];
            datas.push(vo);
            datas = datas.concat(vo.faceList);
            i = i + 1;
         }
         datas.sort(function(param1:*, param2:*):int
         {
            if(isNaN(param1) && !isNaN(param2))
            {
               return -1;
            }
            if(isNaN(param2) && !isNaN(param1))
            {
               return 1;
            }
            return 0;
         });
         dic = {};
         i = 0;
         while(i < datas.length)
         {
            da = datas[i];
            if(isNaN(da))
            {
               id = int(da.id);
            }
            else
            {
               id = da;
            }
            if(dic[id])
            {
               datas.splice(i,1);
               i = i - 1;
            }
            else
            {
               dic[id] = true;
            }
            i = i + 1;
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

import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.prop.Prop;

class Item extends PSBasicItem
{
   
   public function Item()
   {
      super();
      this.itemBg.width = 175;
      this.itemBg.height = 98;
      this.txtName.x = 45;
      this.txtName.y = 66;
      this.txtName.width = 87;
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc4_:Object = null;
      var _loc3_:String = null;
      if(prop)
      {
         prop.removeFromParent(true);
         prop = null;
      }
      var _loc2_:Number = Number(param1);
      if(isNaN(_loc2_))
      {
         itemVo = param1 as ItemVo;
         _loc2_ = Number(itemVo.id);
         _loc4_ = ItemVoManager.getIns().getWingVoById(_loc2_);
         if(!_loc4_)
         {
            return;
         }
         _loc3_ = _loc4_.name;
      }
      else
      {
         _loc4_ = ItemVoManager.getIns().getWingFacadeVoById(_loc2_);
         _loc3_ = "外观 " + _loc4_.name;
      }
      prop = new Prop(_loc2_);
      prop.x = 65;
      prop.y = 8;
      this.addChild(prop);
      this.txtName.text = _loc3_;
   }
}
