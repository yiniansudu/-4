package modules.horse.view.refine
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetEquipmentResetVo;
   import models.vo.players.ItemVo;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class HorseEquQYXLView extends HorseEquQHView
   {
      
      protected var pVo:PetEquipmentResetVo;
      
      private var txt1:TextField;
      
      private var txt2:TextField;
      
      private var txt3:TextField;
      
      private var txt4:TextField;
      
      private var txts:Array = [];
      
      private var rectBgs:Array = [];
      
      private var attrData:Object = {};
      
      private var sign:String;
      
      public function HorseEquQYXLView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc2_:TextField = null;
         var _loc1_:MovieClip = null;
         this.moduleName = "horse";
         onePageNum = 2;
         createView("qyxl_panel");
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = this.createTextField(352,246 + 31 * _loc3_,228,23,"center",16,16777062);
            txts.push(_loc2_);
            _loc1_ = this.getMc("xlBg" + (int(_loc3_ + 1)));
            rectBgs.push(_loc1_);
            _loc3_++;
         }
         txt1 = txts[0];
         txt2 = txts[1];
         txt2 = txts[2];
         txt4 = txts[3];
         this.addBtnEventByName("btn_xl");
         this.createTitleText(236,519,360,"",530,"center",16,0,false);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         newDispatchEvent("PET_EQU_XL_OPEN",comPropBody.prop.itemVo);
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc3_:PropBody = null;
         var _loc5_:ItemVo = null;
         var _loc7_:int = 0;
         pVo = PetModelManager.getIns().getPetEquResetById(param1.id);
         mustProp = true;
         if(pVo == null)
         {
            clearPropBody();
            propMessage.propBodys[0].addPropByItemVo(param1,5,5);
            propMessage.propBodys[0].visible = true;
            Unify.hide(txts);
            Unify.hide(rectBgs);
            text.text = "此装备不可洗炼";
            return;
         }
         Unify.show(txts);
         Unify.show(rectBgs);
         Unify.textClear(txts);
         text.text = "洗炼需消耗强运值：" + pVo.luckyReset;
         _loc8_ = 0;
         while(_loc8_ < pVo.propIds.length)
         {
            _loc6_ = int(_loc8_ == 0 ? pVo.propIds[_loc8_] : 900000020);
            _loc2_ = 1;
            _loc4_ = new ItemVo();
            _loc4_.setItemIdNum(_loc6_,_loc2_);
            _loc3_ = propMessage.propBodys[_loc8_];
            if(_loc8_ == 0)
            {
               _loc3_.addPropByItemVo(param1,5,5);
            }
            else
            {
               _loc3_.addPropByItemVo(_loc4_,5,5);
            }
            _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc6_);
            _loc7_ = UserModelManager.getIns().getCurretPlayerInfo().horseLuckyReset;
            _loc3_.visible = true;
            if(_loc8_ >= 1)
            {
               _loc3_.addFenShu(String(_loc7_));
               _loc3_.setNumTxtXY({"y":40});
            }
            _loc8_++;
         }
         setText(param1.id);
      }
      
      private function setText(param1:int) : void
      {
         var _loc9_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:TextField = null;
         var _loc5_:Array = null;
         var _loc2_:* = undefined;
         var _loc4_:* = undefined;
         var _loc3_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param1);
         var _loc6_:ItemVo = propMessage.propBodys[0].prop.itemVo;
         var _loc10_:Array = AttributeValue.getNameValues(propMessage.propBodys[0].prop.equipmentVo,_loc6_.level);
         trace(_loc10_);
         Unify.hide(rectBgs);
         _loc9_ = 0;
         while(_loc9_ < _loc10_.length)
         {
            _loc7_ = _loc10_[_loc9_];
            _loc8_ = txts[_loc9_];
            rectBgs[_loc9_].visible = true;
            _loc5_ = _loc3_[_loc7_.numName].split(";");
            _loc2_ = _loc5_[0];
            _loc4_ = _loc5_[1];
            if(_loc2_.split(".").length >= 2)
            {
               _loc2_ = int(_loc2_ * 100) + "%";
               _loc4_ = int(_loc4_ * 100) + "%";
            }
            _loc8_.text = _loc7_.name + _loc7_.sign + _loc4_;
            sign = _loc7_.sign;
            attrData[_loc7_.numName] = _loc7_.num;
            _loc9_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc8_:int = 0;
         var _loc7_:TextField = null;
         var _loc6_:String = null;
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc2_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < txts.length)
         {
            _loc7_ = txts[_loc8_];
            _loc6_ = AttributeValue.nameToAttribute(_loc7_.text.split(sign)[0]);
            _loc3_ = attrData[_loc6_];
            _loc5_ = String(_loc7_.text.split("(")[0]).split(sign)[1];
            if(_loc5_ == _loc3_)
            {
               _loc2_++;
            }
            _loc8_++;
         }
         if(_loc2_ == txts.length)
         {
            this.alert(0,"属性已满，无需再洗。");
            return;
         }
         var _loc4_:Object = devLocal_param();
         _loc4_["typt"] = 1;
         newDispatchEvent("event-click",_loc4_);
      }
      
      private function devLocal_param() : Object
      {
         var _loc1_:Object = {"hEntityId":HorseModelManager.getIns().currentHorse.horseItemVo.entityId};
         _loc1_.part = comPropBody.prop.equipmentVo.part;
         return _loc1_;
      }
      
      override protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_ == propMessage.propBodys[1])
         {
            TipsManager.getIns().showSimpleById(523,_loc2_);
            return;
         }
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      public function updateTextTip() : void
      {
      }
      
      public function get againTip() : String
      {
         return Unify.tip(522,[pVo.luckyReset,comPropBody.prop.equipmentVo.name]);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeBtnEventByName("btn_xl");
      }
   }
}

