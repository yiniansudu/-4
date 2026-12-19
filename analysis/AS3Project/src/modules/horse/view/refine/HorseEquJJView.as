package modules.horse.view.refine
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.pet.PetEquipmentEvolveVo;
   import models.vo.players.ItemVo;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class HorseEquJJView extends HorseEquQHView
   {
      
      protected var pVo:PetEquipmentEvolveVo;
      
      protected var equjj2:EquJJ2;
      
      private var txtTop:TextField;
      
      public function HorseEquJJView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "horse";
         onePageNum = 5;
         createView("jj_panel");
         txtTop = CreateComponent.createTextField(258,175,410,24,"center",18,16777011);
         this.addChild(txtTop);
         equjj2 = new EquJJ2(this.moduleName);
         equjj2.newAddEventListener("EQU_REFINE",onSend);
      }
      
      private function onSend(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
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
         pVo = null;
         equjj2.removeFromParent();
         var _loc8_:Vector.<PetEquipmentEvolveVo> = PetModelManager.getIns().petEquipmentEvolveVos;
         var _loc5_:Array = [];
         _loc12_ = 0;
         while(_loc12_ < _loc8_.length)
         {
            _loc10_ = _loc8_[_loc12_];
            if(_loc10_.oldId == param1.id)
            {
               _loc5_.push(_loc10_);
            }
            _loc12_++;
         }
         if(_loc5_.length == 2)
         {
            this.addChild(equjj2);
            equjj2.setData({
               "vo":param1,
               "vos":_loc5_
            });
         }
         else if(_loc5_.length == 1)
         {
            pVo = _loc5_[0];
         }
         else if(_loc5_.length == 0)
         {
            pVo = null;
         }
         this.show("btn_go");
         if(pVo == null)
         {
            clearPropBody();
            propMessage.propBodys[0].addPropByItemVo(param1,5,5);
            propMessage.propBodys[0].visible = true;
            text.text = "此装备不可进阶";
            this.hide("btn_go");
            return;
         }
         mustProp = true;
         if(param1.level >= pVo.refineLevel)
         {
            mustLevel = true;
            txtTop.text = Unify.tip(528);
         }
         else
         {
            mustLevel = false;
            txtTop.text = Unify.tip(524);
         }
         text.text = "进阶到新装备，需要消耗";
         _loc12_ = 0;
         while(_loc12_ < pVo.propIds.length)
         {
            _loc9_ = int(pVo.propIds[_loc12_]);
            _loc2_ = int(pVo.propNnums[_loc12_]);
            _loc6_ = new ItemVo();
            _loc6_.setItemIdNum(_loc9_,_loc2_);
            _loc3_ = propMessage.propBodys[_loc12_];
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
            }
            _loc12_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(pVo)
         {
            if(mustProp == false)
            {
               CreateComponent.createAutoWarnBar("道具不足");
            }
            else if(mustLevel == false)
            {
               CreateComponent.createAutoWarnBar("坐骑装备强化等级不足");
            }
            else
            {
               _loc2_ = {"hEntityId":HorseModelManager.getIns().currentHorse.horseItemVo.entityId};
               if(_loc2_ && comPropBody.prop)
               {
                  _loc2_.part = comPropBody.prop.equipmentVo.part;
                  _loc2_["newEquipmentId"] = pVo.newEquipmentId;
                  this.newDispatchEvent("EQU_REFINE",_loc2_);
               }
            }
         }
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
      
      public function get isJJ3() : Boolean
      {
         if(pVo)
         {
            return pVo.evolvePointTicket > 0;
         }
         return false;
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.pet.PetEquipmentEvolveVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.horse.model.HorseModelManager;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;

class EquJJ2 extends BasicView
{
   
   private var propMessage:PropMessage;
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   private var vos:Array;
   
   public function EquJJ2(param1:String)
   {
      var _loc6_:int = 0;
      var _loc5_:int = 0;
      var _loc4_:int = 0;
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("jj_panel_2");
      var _loc2_:int = 5;
      propMessage = new PropMessage(getClass("handbook_propbody"),_loc2_);
      this.addChild(propMessage);
      var _loc3_:Array = [431,216,313,327,560,327,313,388,559,388];
      _loc6_ = 0;
      while(_loc6_ < _loc2_)
      {
         _loc5_ = _loc6_ * 2;
         _loc4_ = _loc6_ * 2 + 1;
         _loc5_ = int(_loc3_[_loc5_]);
         _loc4_ = int(_loc3_[_loc4_]);
         propMessage.propBodys[_loc6_].x = _loc5_;
         propMessage.propBodys[_loc6_].y = _loc4_;
         _loc6_++;
      }
      txt1 = this.createTextField(373,409,68,25,"left",18,16775353);
      txt2 = this.createTextField(619,409,68,25,"left",18,16775353);
      this.addBtnEventByName("btn_go1");
      this.addBtnEventByName("btn_go2");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc10_:int = 0;
      var _loc4_:PropBody = null;
      var _loc9_:int = 0;
      var _loc6_:PetEquipmentEvolveVo = null;
      var _loc7_:ItemVo = null;
      var _loc8_:int = 0;
      var _loc2_:int = 0;
      var _loc5_:Object = null;
      this.removePropBodyAll(propMessage);
      var _loc3_:Array = [txt1,txt2];
      _loc10_ = 0;
      while(_loc10_ < 3)
      {
         _loc4_ = propMessage.propBodys[_loc10_];
         if(_loc10_ == 0)
         {
            _loc4_.addPropByItemVo(param1.vo,5,5);
         }
         else
         {
            vos = param1.vos;
            _loc9_ = _loc10_ - 1;
            _loc6_ = vos[_loc9_];
            _loc7_ = new ItemVo(_loc6_.newEquipmentId);
            _loc4_.addPropByItemVo(_loc7_,5,5);
            _loc8_ = int(_loc6_.propIds[2]);
            _loc2_ = int(_loc6_.propNnums[2]);
            _loc5_ = Unify.getShowFmFz(_loc8_,_loc2_);
            _loc3_[_loc9_].text = _loc5_.numFormat;
            _loc3_[_loc9_].textColor = _loc5_.color;
            _loc4_ = propMessage.propBodys[_loc10_ + 2];
            _loc4_.addPropByItemVo(new ItemVo(_loc8_,0),5,5);
            _loc4_.setPropBgVisible(false);
         }
         _loc10_++;
      }
      this.addPropBodyEvent(propMessage);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {"hEntityId":HorseModelManager.getIns().currentHorse.horseItemVo.entityId};
      _loc2_.part = propMessage.propBodys[0].prop.equipmentVo.part;
      if(param1.currentTarget.name == "btn_go1")
      {
         _loc2_["newEquipmentId"] = vos[0].newEquipmentId;
      }
      else
      {
         _loc2_["newEquipmentId"] = vos[1].newEquipmentId;
      }
      this.newDispatchEvent("EQU_REFINE",_loc2_);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_go1");
      this.removeBtnEventByName("btn_go2");
   }
}
