package modules.personalShow.view
{
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetListVo;
   import modules.personalShow.model.PSDataManager;
   import modules.pet.model.PetModelManager;
   import modules.utils.Unify;
   
   public class PSPetView extends PSBasicView
   {
      
      public function PSPetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "宠物";
         this.onePageNum = 6;
         this.createItem();
         Unify.displayRank(items,3,2,2,118,152);
      }
      
      override protected function getItem() : PSBasicItem
      {
         return new Item();
      }
      
      override public function setData(param1:Object) : void
      {
         var petListVo:PetListVo;
         var i:int;
         var infoVo:PetInfoVo;
         var data:Object = param1;
         this.datas = [];
         petListVo = PSDataManager.getIns().getBag(int(data)) as PetListVo;
         i = 0;
         while(i < petListVo.petInfoVos.length)
         {
            infoVo = petListVo.petInfoVos[i];
            infoVo.data = infoVo.petItemVo.atkpoint || PetModelManager.getIns().petTotalFight(infoVo);
            this.datas.push(infoVo);
            i = i + 1;
         }
         this.datas.sort(function(param1:*, param2:*):int
         {
            var _loc3_:int = param2.petItemVo.level - param1.petItemVo.level;
            if(_loc3_ == 0)
            {
               return param2.data - param1.data;
            }
            return _loc3_;
         });
         this.total = this.datas.length;
         this.createNumPage();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import models.vo.pet.PetInfoVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.IconLoad;

class Item extends PSBasicItem
{
   
   private var infoVo:PetInfoVo;
   
   private var txtFight:TextField;
   
   public function Item()
   {
      super();
      this.itemBg.width = 234;
      this.itemBg.height = 157;
      this.txtName.x = 66;
      this.txtName.y = 110;
      this.txtName.width = 102;
      txtFight = this.createTextField(0,0,70,23);
      txtFight.width = 102;
      txtFight.x = this.txtName.x;
      txtFight.y = this.txtName.y + 20;
   }
   
   private function callBack() : void
   {
      iconLoad.x = (itemBg.width - iconLoad.width) / 2;
      iconLoad.y = 10;
   }
   
   override public function setData(param1:Object) : void
   {
      infoVo = param1 as PetInfoVo;
      this.txtName.text = "Lv." + infoVo.petItemVo.level + " " + infoVo.name;
      if(infoVo.petConfigVo.type)
      {
         this.txtName.text += "（宝宝）";
      }
      if(iconLoad)
      {
         this.removeChild(iconLoad);
         iconLoad = null;
      }
      iconLoad = new IconLoad();
      iconLoad.type = "person";
      this.addChild(iconLoad);
      iconLoad.load(infoVo.petItemVo.id + ".png",0,0,null,callBack);
      txtFight.text = "战力：" + infoVo.data;
   }
}
