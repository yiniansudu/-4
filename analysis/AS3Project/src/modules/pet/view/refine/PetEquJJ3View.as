package modules.pet.view.refine
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetEquipmentEvolveVo;
   import models.vo.players.ItemVo;
   import modules.pet.model.PetModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class PetEquJJ3View extends PetEquQHView
   {
      
      protected var pVo:PetEquipmentEvolveVo;
      
      private var txt1:TextField;
      
      private var txt2:TextField;
      
      private var txt3:TextField;
      
      private var txt4:TextField;
      
      private var txts:Array = [];
      
      private var rectBgs:Array = [];
      
      private var btnTicket:McMoreButton;
      
      private var txtTop:TextField;
      
      private var txtMid:TextField;
      
      private var txtBot:TextField;
      
      private var tipEvent:TipEvent;
      
      private var currId:Number;
      
      public function PetEquJJ3View()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc2_:TextField = null;
         var _loc1_:MovieClip = null;
         this.moduleName = "pet";
         onePageNum = 3;
         createView("jj_panel_3");
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = this.createTextField(352,329 + 33 * _loc3_,228,23,"center",16,16777062);
            txts.push(_loc2_);
            _loc1_ = this.getMc("jjBg" + (_loc3_ + 1));
            rectBgs.push(_loc1_);
            _loc3_++;
         }
         txt1 = txts[0];
         txt2 = txts[1];
         txt2 = txts[2];
         txt4 = txts[3];
         btnTicket = this.createMcMoreButton("checkbox_sz");
         txtTop = this.createTextField(260,161,411,25,"center",18,16777062);
         txtMid = this.createTextField(318,282,295,25,"center",18,16777062);
         txtBot = this.createTextField(352,456,227,25,"center",16,6438942,false);
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btn_help",527);
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc12_:int = 0;
         var _loc10_:PetEquipmentEvolveVo = null;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc3_:PropBody = null;
         var _loc7_:ItemVo = null;
         var _loc11_:int = 0;
         var _loc4_:uint = 0;
         var _loc8_:Vector.<PetEquipmentEvolveVo> = PetModelManager.getIns().petEquipmentEvolveVos;
         pVo = null;
         _loc12_ = 0;
         while(_loc12_ < _loc8_.length)
         {
            _loc10_ = _loc8_[_loc12_];
            if(_loc10_.oldId == param1.id)
            {
               pVo = _loc10_;
               break;
            }
            _loc12_++;
         }
         mustProp = true;
         var _loc5_:Array = ["checkbox_sz","","btn_help","btn_go"];
         if(pVo == null)
         {
            clearPropBody();
            propMessage.propBodys[0].addPropByItemVo(param1,5,5);
            propMessage.propBodys[0].visible = true;
            Unify.hide(txts);
            txtTop.text = "";
            txtMid.text = "此装备不可进阶";
            txtBot.text = "";
            this.hides(_loc5_);
            return;
         }
         this.shows(_loc5_);
         Unify.show(txts);
         txtBot.text = Unify.tip(526,pVo.evolvePointTicket);
         if(param1.level < pVo.refineLevel)
         {
            txtTop.text = Unify.tip(524);
         }
         else
         {
            txtTop.text = Unify.tip(528);
         }
         _loc12_ = 0;
         while(_loc12_ < pVo.propIds.length)
         {
            _loc9_ = int(pVo.propIds[_loc12_]);
            _loc2_ = int(pVo.propNnums[_loc12_]);
            _loc6_ = new ItemVo();
            _loc6_.setItemIdNum(_loc9_,_loc2_);
            _loc3_ = propMessage.propBodys[_loc12_];
            _loc3_.visible = true;
            if(_loc12_ == 0)
            {
               _loc3_.addPropByItemVo(param1,5,5);
            }
            else
            {
               _loc3_.addPropByItemVo(_loc6_,5,5);
            }
            _loc7_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc9_);
            _loc11_ = 0;
            if(_loc7_)
            {
               _loc11_ = _loc7_.count;
            }
            _loc3_.visible = true;
            if(_loc12_ >= 2)
            {
               _loc4_ = uint(_loc11_ >= _loc2_ ? 16777215 : 16711680);
               _loc3_.addFenShu(_loc11_ + "/" + _loc2_,_loc4_);
               if(_loc4_ == 16711680)
               {
                  mustProp = false;
               }
               txtMid.text = Unify.tip(525,[_loc3_.prop.Name,_loc2_,_loc11_]);
            }
            _loc12_++;
         }
         btnTicket.currentPage = 0;
         currId = param1.id;
         setText(currId);
      }
      
      private function setText(param1:int) : void
      {
         var _loc14_:int = 0;
         var _loc17_:Object = null;
         var _loc13_:TextField = null;
         var _loc16_:Array = null;
         var _loc9_:Array = null;
         var _loc5_:* = undefined;
         var _loc2_:* = undefined;
         var _loc4_:Array = null;
         var _loc10_:int = 0;
         var _loc3_:Object = null;
         var _loc6_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:Object = null;
         var _loc15_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param1);
         var _loc12_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(pVo.newEquipmentId);
         var _loc8_:ItemVo = propMessage.propBodys[0].prop.itemVo;
         var _loc18_:Array = AttributeValue.getNameValues(propMessage.propBodys[0].prop.equipmentVo,_loc8_.level);
         rectBgs[3].visible = false;
         txt4.text = "";
         _loc14_ = 0;
         while(_loc14_ < _loc18_.length)
         {
            _loc17_ = _loc18_[_loc14_];
            _loc13_ = txts[_loc14_];
            _loc16_ = _loc15_[_loc17_.numName].split(";");
            _loc9_ = _loc12_[_loc17_.numName].split(";");
            _loc5_ = Number(_loc9_[1]) - Number(_loc16_[1]);
            _loc2_ = String(Unify.roundFd(Number(_loc5_) / 2));
            if(Number(_loc2_) < 1)
            {
               _loc5_ = Unify.roundFd(_loc5_);
               _loc2_ = int(_loc2_ * 100) + "%";
               _loc5_ = int(_loc5_ * 100) + "%";
            }
            else
            {
               _loc2_ = int(_loc2_);
            }
            if(btnTicket.currentPage == 0)
            {
               _loc13_.text = _loc17_.name + _loc17_.sign + _loc17_.num.split("(")[0] + "+(" + _loc2_ + "~" + _loc5_ + ")";
            }
            else
            {
               _loc13_.text = _loc17_.name + _loc17_.sign + _loc17_.num.split("(")[0] + "+(" + _loc5_ + ")";
            }
            _loc14_++;
         }
         tipEvent.updateTip("btn_help","",527);
         if(pVo.randomDoubleAtt == 1)
         {
            txt4.text = "";
            tipEvent.updateTip("btn_help","",461);
            _loc4_ = AttributeValue.getNameValues(_loc12_);
            _loc10_ = 0;
            while(_loc10_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc10_];
               _loc6_ = 0;
               _loc11_ = 0;
               while(_loc11_ < _loc18_.length)
               {
                  _loc7_ = _loc18_[_loc11_];
                  if(_loc3_.name == _loc7_.name)
                  {
                     _loc6_++;
                  }
                  _loc11_++;
               }
               if(_loc6_ == 0)
               {
                  _loc17_ = _loc3_;
                  txt4.text = _loc17_.name + _loc17_.sign + "(" + _loc17_.num + ")";
                  break;
               }
               _loc10_++;
            }
         }
         rectBgs[3].visible = txt4.text != "";
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.currentTarget == btnCompound)
         {
            if(pVo)
            {
               if(mustProp == false)
               {
                  CreateComponent.createAutoWarnBar("道具不足");
               }
               else if(comPropBody.prop)
               {
                  this.newDispatchEvent("event-click",devLocal_param());
               }
            }
         }
         else
         {
            btnTicket.currentPage = 1 - btnTicket.currentPage;
            setText(currId);
         }
      }
      
      private function devLocal_param() : Object
      {
         var _loc1_:Object = {"hEntityId":PetModelManager.getIns().currentPet.petItemVo.entityId};
         _loc1_.part = comPropBody.prop.equipmentVo.part;
         _loc1_.newEquipmentId = pVo.newEquipmentId;
         _loc1_.type = btnTicket.currentPage;
         return _loc1_;
      }
      
      public function clearPropBodyNoNew() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(propMessage)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = propMessage.propBodys[_loc2_];
               if(_loc1_.prop && _loc2_ != 1)
               {
                  removePropBody(_loc1_);
               }
               _loc2_++;
            }
         }
      }
      
      public function get againTip() : String
      {
         return Unify.tip(529,[pVo.evolvePointTicket,comPropBody.prop.equipmentVo.name]);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

