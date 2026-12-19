package modules.refine.model
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.ComposeVo;
   import models.vo.module.EquipmentPromote2Vo;
   import models.vo.module.EquipmentPromoteTypeVo;
   import models.vo.module.EquipmentPromoteVo;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RefineVo;
   import models.vo.module.YiPanVo;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   
   public class RefineModelManager extends Singleton
   {
      
      private var _composeVos:Vector.<ComposeVo>;
      
      private var _refineVos:Vector.<RefineVo>;
      
      private var _equipmentPromoteVos:Vector.<EquipmentPromoteVo>;
      
      private var _equipmentPromote2Vos:Vector.<EquipmentPromote2Vo>;
      
      private var _composeDic:Dictionary;
      
      private var _refineDic:Dictionary;
      
      private var _equipmentPromoteDic:Dictionary;
      
      private var _equipmentPromoteDic2:Dictionary;
      
      private var _equProTypes:Array;
      
      public function RefineModelManager()
      {
         super();
      }
      
      public static function getIns() : RefineModelManager
      {
         return Singleton.getIns(RefineModelManager);
      }
      
      public function get composeVos() : Vector.<ComposeVo>
      {
         return _composeVos;
      }
      
      public function set composeVos(param1:Vector.<ComposeVo>) : void
      {
         _composeVos = param1;
         _composeDic = new Dictionary();
         for each(var _loc2_:ComposeVo in param1)
         {
            if(_composeDic[_loc2_.id] == null)
            {
               _composeDic[_loc2_.id] = _loc2_;
            }
         }
      }
      
      public function get refineVos() : Vector.<RefineVo>
      {
         return _refineVos;
      }
      
      public function set refineVos(param1:Vector.<RefineVo>) : void
      {
         _refineVos = param1;
         _refineDic = new Dictionary();
         for each(var _loc2_:RefineVo in param1)
         {
            if(_refineDic[_loc2_.id] == null)
            {
               _refineDic[_loc2_.id] = _loc2_;
            }
         }
      }
      
      public function getComposeVoById(param1:int) : ComposeVo
      {
         return _composeDic[param1];
      }
      
      public function getRefineVoByLevel(param1:int) : RefineVo
      {
         return _refineDic[param1];
      }
      
      public function getRoleConditions() : Array
      {
         var _loc1_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var _loc2_:Array = [Unify.getRoleType(_loc1_.p1.charID)];
         if(_loc1_.p2)
         {
            _loc2_.push(Unify.getRoleType(_loc1_.p2.charID));
         }
         return _loc2_;
      }
      
      public function getRoleTypes() : Array
      {
         return Unify.getRoleIndexs();
      }
      
      public function handBookDataEquipt(param1:int = 0) : Array
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:Object = null;
         if(!_equProTypes)
         {
            _equProTypes = Unify.vos("EquipmentPromoteType.xml");
            Unify.arraySortByParam(_equProTypes,"id");
         }
         var _loc10_:Array = [];
         var _loc4_:Array = getRoleConditions();
         var _loc7_:Object = {};
         for each(var _loc9_:EquipmentPromoteTypeVo in _equProTypes)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc3_ = int(_loc4_[_loc8_]);
               _loc2_ = [_loc9_.originalEqu,_loc9_.propId];
               if(_loc9_.oldEqu > 0)
               {
                  _loc2_.push(_loc9_.oldEqu);
               }
               _loc2_.push(_loc9_.targetId);
               _loc5_ = [0,_loc9_.num,0,0];
               _loc6_ = {
                  "id":_loc9_.id,
                  "label":_loc9_.type,
                  "itemIds":_loc2_,
                  "nums":_loc5_
               };
               if(param1 + 1 == _loc9_.type)
               {
                  if(_loc9_.roleConditions == 0 || _loc9_.roleConditions == _loc3_)
                  {
                     if(!_loc7_[_loc9_.targetId])
                     {
                        _loc7_[_loc9_.targetId] = 1;
                        _loc10_.push(_loc6_);
                     }
                  }
               }
               _loc8_++;
            }
         }
         return _loc10_;
      }
      
      public function handBookData(param1:int = 0) : Array
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:Object = null;
         var _loc7_:String = null;
         var _loc10_:Array = [];
         var _loc4_:Array = getRoleTypes();
         for each(var _loc9_:ComposeVo in _composeVos)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc3_ = int(_loc4_[_loc8_]);
               if(_loc9_.conditions == 0)
               {
                  _loc3_ = 0;
               }
               if(_loc3_ < _loc9_.itemIds.length)
               {
                  _loc2_ = String(_loc9_.itemIds[_loc3_]).split(",");
                  _loc5_ = String(_loc9_.nums[_loc3_]).split(",");
                  _loc6_ = {
                     "id":_loc9_.id,
                     "label":_loc9_.label,
                     "itemIds":_loc2_,
                     "nums":_loc5_
                  };
                  if(param1 == 0 || param1 == _loc9_.label)
                  {
                     if(_loc9_.roleConditions == -1)
                     {
                        _loc10_.push(_loc6_);
                     }
                     else if(_loc9_.roleConditions == _loc4_[_loc8_] + 1)
                     {
                        _loc10_.push(_loc6_);
                     }
                  }
                  _loc7_ = _loc9_.id.toString().substr(0,1);
                  if(_loc7_ == "1" || _loc7_ == "2" || _loc7_ == "6")
                  {
                     break;
                  }
               }
               _loc8_++;
            }
         }
         return _loc10_;
      }
      
      public function getComposeVoByIds(param1:String) : ComposeVo
      {
         var _loc4_:ComposeVo = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         for each(_loc4_ in _composeVos)
         {
            _loc2_ = _loc4_.itemIds;
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(_loc2_[_loc3_] == param1)
               {
                  return _loc4_;
               }
               _loc3_++;
            }
         }
         return null;
      }
      
      public function bagHasItemById(param1:int) : ItemVo
      {
         return UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(param1);
      }
      
      public function get equipmentPromoteVos() : Vector.<EquipmentPromoteVo>
      {
         return _equipmentPromoteVos;
      }
      
      public function set equipmentPromoteVos(param1:Vector.<EquipmentPromoteVo>) : void
      {
         _equipmentPromoteVos = param1;
         _equipmentPromoteDic = new Dictionary();
         for each(var _loc2_:EquipmentPromoteVo in param1)
         {
            if(_equipmentPromoteDic[_loc2_.id] == null)
            {
               _equipmentPromoteDic[_loc2_.id] = _loc2_;
            }
         }
      }
      
      public function getEquipmentPromteVoById(param1:int) : EquipmentPromoteVo
      {
         return _equipmentPromoteDic[param1];
      }
      
      public function get equipmentPromote2Vos() : Vector.<EquipmentPromote2Vo>
      {
         return _equipmentPromote2Vos;
      }
      
      public function set equipmentPromote2Vos(param1:Vector.<EquipmentPromote2Vo>) : void
      {
         _equipmentPromote2Vos = param1;
         _equipmentPromoteDic2 = new Dictionary();
         for each(var _loc2_:EquipmentPromote2Vo in param1)
         {
            if(_equipmentPromoteDic2[_loc2_.id] == null)
            {
               _equipmentPromoteDic2[_loc2_.id] = _loc2_;
            }
         }
      }
      
      public function getEquipmentPromte2VoById(param1:int) : EquipmentPromote2Vo
      {
         return _equipmentPromoteDic2[param1];
      }
      
      public function getPromteProperts(param1:Object, param2:EquipmentVo, param3:int) : Array
      {
         var _loc8_:int = 0;
         var _loc5_:Object = null;
         var _loc9_:String = null;
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:Boolean = false;
         var _loc13_:Array = null;
         var _loc12_:Array = AttributeValue.getConfigAttribute(param1);
         var _loc11_:Array = AttributeValue.getNameValues(param2,param3);
         var _loc10_:Array = [];
         AttributeValue.ArraySortByAttribute(_loc12_);
         _loc8_ = 0;
         while(_loc8_ < _loc12_.length)
         {
            _loc5_ = _loc12_[_loc8_];
            _loc9_ = _loc5_.name + "：";
            _loc7_ = 0;
            while(_loc7_ < _loc11_.length)
            {
               _loc4_ = _loc11_[_loc7_];
               _loc6_ = false;
               if(_loc5_.name == _loc4_.name)
               {
                  _loc13_ = _loc4_.num.split("(+");
                  _loc9_ += _loc13_[0] + "+";
                  _loc6_ = true;
                  break;
               }
               _loc7_++;
            }
            if(_loc6_ == false)
            {
               _loc9_ += "0+";
            }
            _loc9_ += _loc5_.value;
            _loc10_.push(_loc9_);
            _loc8_++;
         }
         return _loc10_;
      }
      
      public function getPromte2Properts(param1:Prop, param2:Prop, param3:Prop) : Array
      {
         var _loc9_:int = 0;
         var _loc11_:Array = null;
         var _loc14_:Array = null;
         var _loc17_:int = 0;
         var _loc16_:String = null;
         var _loc18_:Array = null;
         var _loc15_:Array = null;
         var _loc23_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc13_:Object = null;
         var _loc19_:String = null;
         var _loc21_:String = null;
         var _loc26_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param1.ID);
         var _loc6_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param2.ID);
         var _loc12_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param3.ID);
         var _loc7_:Object = param1.itemVo.orgData;
         var _loc8_:Array = AttributeValue.getAttributeNames();
         var _loc22_:EquipmentPromote2Vo = getEquipmentPromte2VoById(param3.ID);
         var _loc10_:Object = {};
         if(_loc22_.randomDoubleAtt == 1)
         {
            _loc8_.splice(_loc8_.indexOf("suckBlood"),1);
            _loc8_.splice(_loc8_.indexOf("backLash"),1);
            _loc9_ = param3.itemVo.level;
            _loc10_.suckBlood = Unify.roundFdInt(param3.itemVo.orgData["suckBlood"] - (_loc12_["suckBloodAdd"] || 0) * _loc9_);
            _loc10_.backLash = Unify.roundFdInt(param3.itemVo.orgData["backLash"] - (_loc12_["backLashAdd"] || 0) * _loc9_);
            _loc11_ = AttributeValue.getConfigAttribute({"suckBlood":_loc22_.suckBlood});
            _loc14_ = AttributeValue.getConfigAttribute({"backLash":_loc22_.backLash});
            _loc10_.suckBlood = (_loc10_.suckBlood || 0) + "+" + (_loc11_.length == 1 ? _loc11_[0].value : "");
            _loc10_.backLash = (_loc10_.backLash || 0) + "+" + (_loc14_.length == 1 ? _loc14_[0].value : "");
         }
         _loc17_ = 0;
         while(_loc17_ < _loc8_.length)
         {
            _loc16_ = _loc8_[_loc17_];
            if(_loc26_.hasOwnProperty(_loc16_) && (_loc26_[_loc16_] + "").indexOf(";") !== -1)
            {
               _loc18_ = Unify.strToNumByArray(_loc26_[_loc16_].split(";"));
               _loc15_ = Unify.strToNumByArray(_loc6_[_loc16_].split(";"));
               if(_loc18_[1] - _loc18_[0] != 0)
               {
                  _loc23_ = _loc7_[_loc16_] - (_loc26_[_loc16_ + "Add"] || 0) * (_loc7_.level || 0);
                  if(_loc23_ < 1)
                  {
                     _loc23_ = Math.round(_loc23_ * 100) / 100;
                  }
                  else
                  {
                     _loc23_ = Unify.roundFdInt(_loc23_);
                  }
                  _loc5_ = (_loc23_ - _loc18_[0]) / (_loc18_[1] - _loc18_[0]);
                  _loc4_ = Number(_loc5_ * (_loc15_[1] - _loc15_[0]) + _loc15_[0] || 0);
                  if(!AttributeValue.isPercent(_loc16_))
                  {
                     _loc10_[_loc16_] = Math.ceil(_loc4_);
                  }
                  else
                  {
                     _loc10_[_loc16_] = _loc4_;
                  }
                  if(_loc10_[_loc16_] > _loc15_[1])
                  {
                     _loc10_[_loc16_] = _loc15_[1];
                  }
                  if(_loc10_[_loc16_] < _loc15_[0])
                  {
                     _loc10_[_loc16_] = _loc15_[0];
                  }
                  var _loc28_:String = _loc16_;
                  var _loc29_:Number = _loc10_[_loc28_] + (_loc6_[_loc16_ + "Add"] || 0) * (_loc10_.level || 0);
                  _loc10_[_loc28_] = _loc29_;
               }
            }
            _loc17_++;
         }
         for(_loc16_ in _loc10_)
         {
            if(AttributeValue.isPercent(_loc16_))
            {
               _loc20_ = Number(_loc10_[_loc16_]);
               _loc10_[_loc16_] = Unify.roundFdInt(_loc20_ * 100) + "%";
            }
         }
         var _loc27_:Array = AttributeValue.getConfigAttribute(_loc6_.cloneToObject());
         var _loc25_:Array = AttributeValue.getNameValues(_loc7_,_loc7_.level);
         var _loc24_:Array = [];
         AttributeValue.ArraySortByAttribute(_loc27_);
         _loc17_ = 0;
         while(_loc17_ < _loc27_.length)
         {
            _loc13_ = _loc27_[_loc17_];
            _loc19_ = _loc13_.name + "：";
            _loc21_ = AttributeValue.nameToAttribute(_loc13_.name);
            if(_loc21_ == "suckBlood" || _loc21_ == "backLash")
            {
               if(_loc22_.randomDoubleAtt == 1)
               {
                  _loc19_ += _loc10_[_loc21_];
               }
               else
               {
                  _loc19_ += _loc10_[_loc21_] + " " + _loc13_.value;
               }
            }
            else
            {
               _loc19_ += _loc10_[_loc21_] + " " + _loc13_.value;
            }
            _loc24_.push(_loc19_);
            _loc17_++;
         }
         return _loc24_;
      }
      
      public function getYiPanBasicValue(param1:ItemVo) : Object
      {
         var _loc4_:String = null;
         var _loc7_:YiPanVo = null;
         var _loc8_:int = 0;
         var _loc3_:Object = null;
         var _loc6_:Number = NaN;
         var _loc5_:Object = Unify.cloneToObject(param1.orgData);
         var _loc9_:Array = AttributeValue.getNameValues(_loc5_,0);
         var _loc2_:YiPanVo = Unify.vo(param1.id,"YiPan.xml");
         if(param1.attrs.length > 0)
         {
            _loc4_ = param1.attrs[0];
            _loc7_ = Unify.vo(_loc2_.id - _loc2_.level,"YiPan.xml");
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc3_ = _loc9_[_loc8_];
               if(_loc3_.numName == _loc4_)
               {
                  _loc6_ = Number(_loc7_[_loc4_]);
                  _loc3_ = {};
                  _loc3_[_loc4_] = _loc6_;
                  _loc9_ = AttributeValue.getNameValues(_loc3_,0);
                  _loc3_ = _loc9_[0];
                  _loc3_["oldNum"] = _loc6_;
                  return _loc3_;
               }
               _loc8_++;
            }
         }
         return null;
      }
   }
}

