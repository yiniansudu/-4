package modules.pet.view.refine
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetEquipmentResetVo;
   import models.vo.players.ItemVo;
   import modules.pet.model.PetModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class PetEquXLView extends PetEquQHView
   {
      
      protected var pVo:PetEquipmentResetVo;
      
      private var txt1:TextField;
      
      private var txt2:TextField;
      
      private var txt3:TextField;
      
      private var txt4:TextField;
      
      private var txtTip:TextField;
      
      private var txts:Array = [];
      
      private var btnWs:Array = [];
      
      private var sign:String;
      
      private var btns:Array = [];
      
      private var rectBgs:Array = [];
      
      private var tip:TipEvent;
      
      private var attrData:Object = {};
      
      public function PetEquXLView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc3_:TextField = null;
         var _loc1_:SimpleButton = null;
         var _loc2_:MovieClip = null;
         this.moduleName = "pet";
         onePageNum = 4;
         createView("xl_panel");
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc3_ = this.createTextField(352,246 + 31 * _loc4_,228,23,"center",16,16777062);
            txts.push(_loc3_);
            _loc4_++;
         }
         txt1 = txts[0];
         txt2 = txts[1];
         txt2 = txts[2];
         txt4 = txts[3];
         txtTip = this.createTextField(236,519,360,23,"center",16,0,false);
         createMcButton("btn_go_ticket");
         this.addBtnEventByName("btn_qyxl");
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            _loc1_ = this.getBtn("btn" + _loc4_);
            _loc1_.addEventListener("click",onWashOne);
            _loc1_.addEventListener("mouseOver",onWashOverOne);
            btnWs.push(_loc1_);
            btns.push(_loc1_.name);
            _loc2_ = this.getMc("xlBg" + _loc4_);
            rectBgs.push(_loc2_);
            _loc4_++;
         }
         this.getMc("btn_go_ticket").addEventListener("mouseOver",onWashOver);
         btns.push("btn_go_ticket","btn_go","btn_qyxl");
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc3_:PropBody = null;
         var _loc6_:ItemVo = null;
         var _loc8_:int = 0;
         var _loc4_:uint = 0;
         pVo = PetModelManager.getIns().getPetEquResetById(param1.id);
         mustProp = true;
         this.shows(btns);
         if(pVo == null)
         {
            clearPropBody();
            propMessage.propBodys[0].addPropByItemVo(param1,5,5);
            propMessage.propBodys[0].visible = true;
            Unify.hide(txts);
            Unify.hide(rectBgs);
            text.text = "此装备不可洗炼";
            this.hides(btns);
            txtTip.text = "";
            return;
         }
         Unify.show(txts);
         Unify.show(rectBgs);
         Unify.textClear(txts);
         text.text = "洗炼需消耗";
         _loc9_ = 0;
         while(_loc9_ < pVo.propIds.length)
         {
            _loc7_ = int(pVo.propIds[_loc9_]);
            _loc2_ = int(pVo.propNnums[_loc9_]);
            _loc5_ = new ItemVo();
            _loc5_.setItemIdNum(_loc7_,_loc2_);
            _loc3_ = propMessage.propBodys[_loc9_];
            if(_loc9_ == 0)
            {
               _loc3_.addPropByItemVo(param1,5,5);
            }
            else
            {
               _loc3_.addPropByItemVo(_loc5_,5,5);
            }
            _loc6_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc7_);
            _loc8_ = 0;
            if(_loc6_)
            {
               _loc8_ = _loc6_.count;
            }
            _loc3_.visible = true;
            _loc4_ = uint(_loc8_ >= _loc2_ ? 16777215 : 16711680);
            if(_loc9_ >= 1)
            {
               _loc3_.addFenShu(_loc8_ + "/" + _loc2_,_loc4_);
               if(_loc4_ == 16711680)
               {
                  mustProp = false;
               }
            }
            _loc9_++;
         }
         setText(param1.id);
         updateTextTip();
      }
      
      public function updateTextTip() : void
      {
         txtTip.text = Unify.tip(533,UserModelManager.getIns().getCurretPlayerInfo().petLuckyReset);
         if(pVo.luckyReset == 0)
         {
            txtTip.text = "";
            this.hide("btn_qyxl");
         }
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
         Unify.hide(btnWs);
         Unify.hide(rectBgs);
         _loc9_ = 0;
         while(_loc9_ < _loc10_.length)
         {
            _loc7_ = _loc10_[_loc9_];
            _loc8_ = txts[_loc9_];
            btnWs[_loc9_].visible = true;
            rectBgs[_loc9_].visible = true;
            _loc5_ = _loc3_[_loc7_.numName].split(";");
            _loc2_ = _loc5_[0];
            _loc4_ = _loc5_[1];
            if(_loc2_.split(".").length >= 2)
            {
               _loc2_ = int(_loc2_ * 100) + "%";
               _loc4_ = int(_loc4_ * 100) + "%";
            }
            attrData[_loc7_.numName] = _loc4_;
            _loc8_.text = _loc7_.name + _loc7_.sign + _loc7_.num.split("(")[0] + "(" + _loc2_ + "-" + _loc4_ + ")";
            sign = _loc7_.sign;
            _loc9_++;
         }
      }
      
      protected function onWashOverOne(param1:MouseEvent) : void
      {
         var _loc2_:Object = pVo.washItemOne;
         TipsManager.getIns().showSimpleHtml(Unify.tip(223,[_loc2_.num,_loc2_.name]),DisplayObject(param1.currentTarget));
      }
      
      protected function onWashOver(param1:MouseEvent) : void
      {
         var _loc2_:Object = pVo.washItemAll;
         TipsManager.getIns().showSimpleHtml(Unify.tip(224,[_loc2_.num,_loc2_.name]),DisplayObject(param1.currentTarget));
      }
      
      protected function onWashOne(param1:MouseEvent) : void
      {
         var _loc4_:String = param1.currentTarget.name;
         var _loc2_:int = int(_loc4_.substr(3,1)) - 1;
         var _loc8_:TextField = txts[_loc2_];
         var _loc7_:String = AttributeValue.nameToAttribute(_loc8_.text.split(sign)[0]);
         var _loc3_:String = attrData[_loc7_];
         var _loc6_:String = String(_loc8_.text.split("(")[0]).split(sign)[1];
         if(_loc6_ == _loc3_)
         {
            this.alert(0,"此项属性已满，无需再洗。");
            return;
         }
         var _loc5_:Object = devLocal_param();
         _loc5_["ticket"] = 1;
         _loc5_["isOne"] = true;
         _loc5_["attr"] = _loc7_;
         newDispatchEvent("EQU_REFINE",_loc5_);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc8_:int = 0;
         var _loc7_:TextField = null;
         var _loc6_:String = null;
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc4_:Object = null;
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
         if(param1.currentTarget == btnCompound)
         {
            if(pVo)
            {
               if(mustProp == false)
               {
                  CreateComponent.createAutoWarnBar("道具不足");
               }
               else
               {
                  this.newDispatchEvent("EQU_REFINE",devLocal_param());
               }
            }
         }
         else
         {
            _loc4_ = devLocal_param();
            _loc4_["ticket"] = 1;
            newDispatchEvent("EQU_REFINE",_loc4_);
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         newDispatchEvent("PET_EQU_QYXL_OPEN",comPropBody.prop.itemVo);
      }
      
      private function devLocal_param() : Object
      {
         var _loc1_:Object = {"hEntityId":PetModelManager.getIns().currentPet.petItemVo.entityId};
         _loc1_.part = comPropBody.prop.equipmentVo.part;
         _loc1_.voOne = pVo.washItemOne;
         _loc1_.voAll = pVo.washItemAll;
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         if(btns)
         {
            _loc1_ = 0;
            while(_loc1_ < btns.length)
            {
               if(this.getBtn(btns[_loc1_]))
               {
                  this.getBtn(btns[_loc1_]).removeEventListener("click",onWashOne);
               }
               _loc1_++;
            }
            btns = null;
            this.removeBtnEventByName("btn_qyxl");
         }
         super.dispose();
      }
   }
}

