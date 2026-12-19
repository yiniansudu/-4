package modules.pet.view.refine
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.pet.PetEquipmentEvolveVo;
   import models.vo.players.ItemVo;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class PetEquJJView extends PetEquQHView
   {
      
      protected var pVo:PetEquipmentEvolveVo;
      
      private var txtTop:TextField;
      
      public function PetEquJJView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "pet";
         onePageNum = 5;
         createView("jj_panel");
         txtTop = CreateComponent.createTextField(258,175,410,24,"center",18,16777011);
         this.addChild(txtTop);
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
         if(_loc5_.length == 1)
         {
            pVo = _loc5_[0];
         }
         if(pVo == null)
         {
            clearPropBody();
            propMessage.propBodys[0].addPropByItemVo(param1,5,5);
            propMessage.propBodys[0].visible = true;
            text.text = "此装备不可进阶";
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
               CreateComponent.createAutoWarnBar("宠物装备强化等级不足");
            }
            else
            {
               _loc2_ = {"hEntityId":PetModelManager.getIns().currentPet.petItemVo.entityId};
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

