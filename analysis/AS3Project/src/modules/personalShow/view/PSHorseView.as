package modules.personalShow.view
{
   import models.vo.horse.HorseInfoVo;
   import models.vo.horse.HorseListVo;
   import modules.horse.model.HorseModelManager;
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   
   public class PSHorseView extends PSBasicView
   {
      
      public function PSHorseView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "坐骑";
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
         var horseListVo:HorseListVo;
         var i:int;
         var infoVo:HorseInfoVo;
         var data:Object = param1;
         this.datas = [];
         horseListVo = PSDataManager.getIns().getBag(int(data)) as HorseListVo;
         i = 0;
         while(i < horseListVo.horseInfoVos.length)
         {
            infoVo = horseListVo.horseInfoVos[i];
            HorseModelManager.getIns().currentHorse = infoVo;
            infoVo.data = infoVo.horseItemVo.horseAtkPoint || HorseModelManager.getIns().getNewTotalFight();
            this.datas.push(infoVo);
            i = i + 1;
         }
         this.datas.sort(function(param1:*, param2:*):int
         {
            var _loc3_:int = param2.horseItemVo.level - param1.horseItemVo.level;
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
import models.vo.horse.HorseInfoVo;
import modules.horse.model.HorseModelManager;
import modules.personalShow.view.PSBasicItem;
import modules.utils.IconLoad;

class Item extends PSBasicItem
{
   
   private var infoVo:HorseInfoVo;
   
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
      infoVo = param1 as HorseInfoVo;
      this.txtName.text = "Lv." + infoVo.horseItemVo.level + " " + infoVo.name;
      if(iconLoad)
      {
         this.removeChild(iconLoad);
         iconLoad = null;
      }
      iconLoad = new IconLoad();
      iconLoad.type = "person";
      this.addChild(iconLoad);
      iconLoad.load(infoVo.horseItemVo.id + ".png",0,0,null,callBack);
      HorseModelManager.getIns().currentHorse = infoVo;
      txtFight.text = "战力：" + infoVo.data;
   }
}
