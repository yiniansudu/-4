package models.vo.players
{
   import com.game.utils.VoBasic;
   import models.vo.UserVO;
   import models.vo.module.FashionSuitVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SoulBeadVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   
   public class Equipment extends VoBasic
   {
      
      public var amulet:ItemVo;
      
      public var armor:ItemVo;
      
      public var title:ItemVo;
      
      public var weapon:ItemVo;
      
      public var weaponTwo:ItemVo;
      
      public var ornament:ItemVo;
      
      public var suit:ItemVo;
      
      public var wing:ItemVo;
      
      public var fashionWeapon:ItemVo;
      
      public var soulArmour:ItemVo;
      
      public var soulWeapon:ItemVo;
      
      public var soulHelmet:ItemVo;
      
      public var soulOrnamen:ItemVo;
      
      public var zhouYin:ItemVo;
      
      private var _itemVos:Vector.<ItemVo>;
      
      private var userVo:UserVO;
      
      public var yfFrame:int;
      
      public var wqFrame:int;
      
      public var suitSkillId:int = -1;
      
      public var dungeonAttribute:Object;
      
      public var fullFashion:Object;
      
      public var wardRobeWeapon:int = -1;
      
      public var wardRobeWeaponTwo:int = -1;
      
      public var wardRobeArmor:int = -1;
      
      public var wardRobeArmorTwo:int = -1;
      
      public var wardRobeWing:int = -1;
      
      public var wardRobeWingTwo:int = -1;
      
      public var wardRobeTitle:int = -1;
      
      public var wardRobeTitleTwo:int = -1;
      
      public function Equipment()
      {
         super();
      }
      
      public function setUserVo(param1:UserVO) : void
      {
         this.userVo = param1;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc5_:Boolean = false;
         var _loc2_:ItemVo = null;
         super.buildFromObject(param1);
         _itemVos = new Vector.<ItemVo>();
         for(var _loc4_ in param1)
         {
            _loc3_ = param1[_loc4_];
            if(!(_loc3_ is Number))
            {
               if(_loc3_)
               {
                  _loc5_ = true;
                  _loc2_ = new ItemVo();
                  _loc2_.count = 1;
                  _loc2_.buildFromObject(_loc3_);
                  if(_loc4_ == "amulet")
                  {
                     amulet = _loc2_;
                  }
                  else if(_loc4_ == "armor")
                  {
                     armor = _loc2_;
                  }
                  else if(_loc4_ == "title")
                  {
                     title = _loc2_;
                  }
                  else if(_loc4_ == "ornament")
                  {
                     ornament = _loc2_;
                  }
                  else if(_loc4_ == "suit")
                  {
                     suit = _loc2_;
                  }
                  else if(_loc4_ == "wing")
                  {
                     wing = _loc2_;
                  }
                  else if(_loc4_ == "fashionWeapon")
                  {
                     fashionWeapon = _loc2_;
                  }
                  else if(_loc4_ == "soulArmour")
                  {
                     soulArmour = _loc2_;
                  }
                  else if(_loc4_ == "soulWeapon")
                  {
                     soulWeapon = _loc2_;
                  }
                  else if(_loc4_ == "soulHelmet")
                  {
                     soulHelmet = _loc2_;
                  }
                  else if(_loc4_ == "soulOrnamen")
                  {
                     soulOrnamen = _loc2_;
                  }
                  else if(_loc4_ == "zhouYin")
                  {
                     zhouYin = _loc2_;
                  }
                  else if(_loc4_ == "weapon")
                  {
                     _loc5_ = false;
                     if(userVo.children != null)
                     {
                        weapon = _loc2_;
                        _loc5_ = true;
                     }
                  }
                  else if(_loc4_ == "weaponTwo")
                  {
                     _loc5_ = false;
                     if(userVo.children == null)
                     {
                        weaponTwo = _loc2_;
                        _loc5_ = true;
                     }
                  }
                  if(_loc5_ == true)
                  {
                     _itemVos.push(_loc2_);
                     updateRoleProperty(_loc2_,1);
                  }
               }
            }
         }
      }
      
      public function get itemVos() : Vector.<ItemVo>
      {
         return _itemVos;
      }
      
      public function addItem(param1:ItemVo) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getPropPart(param1.id);
         removeItem(param1,false);
         var _loc3_:Boolean = true;
         if(_loc2_ == "amulet")
         {
            amulet = param1;
         }
         else if(_loc2_ == "armor")
         {
            armor = param1;
         }
         else if(_loc2_ == "title")
         {
            title = param1;
         }
         else if(_loc2_ == "ornament")
         {
            ornament = param1;
         }
         else if(_loc2_ == "suit")
         {
            suit = param1;
         }
         else if(_loc2_ == "wing")
         {
            wing = param1;
         }
         else if(_loc2_ == "fashionWeapon")
         {
            fashionWeapon = param1;
         }
         else if(_loc2_ == "soulArmour")
         {
            soulArmour = param1;
         }
         else if(_loc2_ == "soulWeapon")
         {
            soulWeapon = param1;
         }
         else if(_loc2_ == "soulHelmet")
         {
            soulHelmet = param1;
         }
         else if(_loc2_ == "soulOrnamen")
         {
            soulOrnamen = param1;
         }
         else if(_loc2_ == "zhouYin")
         {
            zhouYin = param1;
         }
         else if(_loc2_ == "weapon")
         {
            _loc3_ = false;
            if(userVo.children != null)
            {
               weapon = param1;
               _loc3_ = true;
            }
         }
         else if(_loc2_ == "weaponTwo")
         {
            _loc3_ = false;
            if(userVo.children == null)
            {
               weaponTwo = param1;
               _loc3_ = true;
            }
         }
         if(_loc3_ == true)
         {
            _itemVos.push(param1);
            updateRoleProperty(param1,1);
         }
      }
      
      public function removeItem(param1:ItemVo, param2:Boolean = true) : ItemVo
      {
         var _loc4_:* = null;
         var _loc7_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc5_:String = null;
         var _loc3_:Boolean = false;
         _loc7_ = 0;
         while(_loc7_ < _itemVos.length)
         {
            _loc6_ = _itemVos[_loc7_];
            if(_loc6_.id == param1.id)
            {
               _loc4_ = _loc6_;
               _loc5_ = ItemVoManager.getIns().getPropPart(param1.id);
               _loc3_ = true;
               if(_loc5_ == "amulet")
               {
                  amulet = null;
               }
               else if(_loc5_ == "armor")
               {
                  armor = null;
               }
               else if(_loc5_ == "title")
               {
                  title = null;
               }
               else if(_loc5_ == "ornament")
               {
                  ornament = null;
               }
               else if(_loc5_ == "suit")
               {
                  suit = null;
               }
               else if(_loc5_ == "wing")
               {
                  wing = null;
               }
               else if(_loc5_ == "fashionWeapon")
               {
                  fashionWeapon = null;
               }
               else if(_loc5_ == "weapon")
               {
                  weapon = null;
               }
               else if(_loc5_ == "weaponTwo")
               {
                  weaponTwo = null;
               }
               else if(_loc5_ == "soulArmour")
               {
                  soulArmour = null;
               }
               else if(_loc5_ == "soulWeapon")
               {
                  soulWeapon = null;
               }
               else if(_loc5_ == "soulHelmet")
               {
                  soulHelmet = null;
               }
               else if(_loc5_ == "soulOrnamen")
               {
                  soulOrnamen = null;
               }
               else if(_loc5_ == "zhouYin")
               {
                  zhouYin = null;
               }
               _itemVos.splice(_loc7_,1);
               break;
            }
            _loc7_++;
         }
         if(param2 && _loc4_)
         {
            updateRoleProperty(_loc4_,-1);
         }
         return _loc4_;
      }
      
      public function reUpdateRoleProperty() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         _loc2_ = 0;
         while(_loc2_ < _itemVos.length)
         {
            _loc1_ = _itemVos[_loc2_];
            updateRoleProperty(_loc1_,1);
            _loc2_++;
         }
      }
      
      private function updateRoleProperty(param1:ItemVo, param2:int) : void
      {
         var _loc4_:FashionSuitVo = null;
         var _loc7_:int = 0;
         var _loc13_:FashionVo = null;
         var _loc12_:FashionVo = null;
         var _loc9_:Array = null;
         var _loc5_:int = 0;
         var _loc10_:Array = null;
         var _loc6_:int = 0;
         var _loc11_:Object = null;
         if(param1.itemType == "fashion")
         {
            if(!param1.fashionHasTime)
            {
               return;
            }
         }
         userVo.updateByPname("hpMax",param1["hpMax"] * param2);
         userVo.updateByPname("mpMax",param1["mpMax"] * param2);
         userVo.updateByPname("atk",param1["atk"] * param2);
         userVo.updateByPname("phyDef",param1["phyDef"] * param2);
         userVo.updateByPname("magRes",param1["magRes"] * param2);
         userVo.updateByPname("reduceMagDef",param1["reduceMagDef"] * param2);
         userVo.updateByPname("hit",param1["hit"] * param2);
         userVo.updateByPname("dodge",param1["dodge"] * param2);
         userVo.updateByPname("critical",param1["critical"] * param2);
         userVo.updateByPname("toughness",param1["toughness"] * param2);
         userVo.updateByPname("lucky",param1["lucky"] * param2);
         userVo.updateByPname("guardian",param1["guardian"] * param2);
         userVo.updateByPname("reHP",param1["reHP"] * param2);
         userVo.updateByPname("reMP",param1["reMP"] * param2);
         userVo.updateByPname("suckBlood",param1["suckBlood"] * param2);
         userVo.updateByPname("backLash",param1["backLash"] * param2);
         userVo.updateByPname("soar",param1["soar"] * param2);
         userVo.updateByPname("sprint",param1["sprint"] * param2);
         if(suit && fashionWeapon)
         {
            _loc7_ = 0;
            _loc13_ = ItemVoManager.getIns().getFashionVoById(suit.id);
            _loc12_ = ItemVoManager.getIns().getFashionVoById(fashionWeapon.id);
            if(_loc13_.suitId != -1 && _loc13_.suitId == _loc12_.suitId)
            {
               _loc4_ = ItemVoManager.getIns().getFashionSuitVoById(_loc13_.suitId);
               if(fullFashion == null)
               {
                  fullFashion = {};
                  fullFashion[_loc4_.attributeT1] = _loc4_.attributV1;
                  fullFashion[_loc4_.attributeT2] = _loc4_.attributV2;
                  fullFashion[_loc4_.attributeT3] = _loc4_.attributV3;
                  for(var _loc3_ in fullFashion)
                  {
                     if(_loc3_ != "-1")
                     {
                        userVo.updateByPname(_loc3_,fullFashion[_loc3_] * param2);
                     }
                  }
                  if(_loc4_.skillId > 0)
                  {
                     suitSkillId = _loc4_.skillId;
                  }
                  if(_loc4_.dungeonAttribute)
                  {
                     dungeonAttribute = {};
                     if(_loc4_.dungeonAttribute != "" && _loc4_.dungeonAttribute != "-1")
                     {
                        _loc9_ = _loc4_.dungeonAttribute.split("|");
                        _loc5_ = 0;
                        while(_loc5_ < _loc9_.length)
                        {
                           _loc10_ = _loc9_[_loc5_].split(":");
                           dungeonAttribute[_loc10_[0]] = _loc10_[1];
                           _loc5_++;
                        }
                     }
                  }
               }
            }
         }
         else if(fullFashion)
         {
            for(_loc3_ in fullFashion)
            {
               if(_loc3_ != "-1")
               {
                  userVo.updateByPname(_loc3_,fullFashion[_loc3_] * param2);
               }
            }
            fullFashion = null;
            suitSkillId = -1;
            this.dungeonAttribute = null;
         }
         _loc6_ = 0;
         while(_loc6_ < param1.inlayInfo.length)
         {
            _loc11_ = param1.inlayInfo[_loc6_];
            for(var _loc8_ in _loc11_)
            {
               if(AttributeValue.attributeToNumber(_loc8_) >= 0)
               {
                  userVo.updateByPname(_loc8_,_loc11_[_loc8_] * param2);
               }
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < param1.featherInfo.length)
         {
            _loc11_ = param1.featherInfo[_loc6_];
            for(_loc8_ in _loc11_)
            {
               if(AttributeValue.attributeToNumber(_loc8_) >= 0)
               {
                  userVo.updateByPname(_loc8_,_loc11_[_loc8_] * param2);
               }
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < param1.yiPanInfo.length)
         {
            _loc11_ = param1.yiPanInfo[_loc6_];
            for(_loc8_ in _loc11_)
            {
               if(AttributeValue.attributeToNumber(_loc8_) >= 0)
               {
                  userVo.updateByPname(_loc8_,_loc11_[_loc8_] * param2);
               }
            }
            _loc6_++;
         }
      }
      
      public function removeItemById(param1:int) : ItemVo
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.id = param1;
         return removeItem(_loc2_);
      }
      
      public function removeItemByPart(param1:String) : ItemVo
      {
         var _loc2_:* = null;
         var _loc4_:String = null;
         for each(var _loc3_ in _itemVos)
         {
            _loc4_ = ItemVoManager.getIns().getPropPart(_loc3_.id);
            if(_loc4_ == param1)
            {
               _loc2_ = _loc3_;
               break;
            }
         }
         if(_loc2_)
         {
            return removeItem(_loc2_);
         }
         return null;
      }
      
      public function hasItemByPart(param1:String) : Boolean
      {
         var _loc3_:String = null;
         for each(var _loc2_ in _itemVos)
         {
            _loc3_ = ItemVoManager.getIns().getPropPart(_loc2_.id);
            if(_loc3_ == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getItemByEntityId(param1:String) : ItemVo
      {
         for each(var _loc2_ in _itemVos)
         {
            if(_loc2_.entityId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get currentEquip() : Object
      {
         var _loc1_:Object = {};
         if(amulet)
         {
            if(itemVos.indexOf(amulet) != -1)
            {
               _loc1_["amulet"] = amulet.entityId;
            }
            else
            {
               _loc1_["amulet"] = null;
            }
         }
         else
         {
            _loc1_["amulet"] = null;
         }
         if(armor)
         {
            if(itemVos.indexOf(armor) != -1)
            {
               _loc1_["armor"] = armor.entityId;
            }
            else
            {
               _loc1_["armor"] = null;
            }
         }
         else
         {
            _loc1_["armor"] = null;
         }
         if(title)
         {
            if(itemVos.indexOf(title) != -1)
            {
               _loc1_["title"] = title.entityId;
            }
            else
            {
               _loc1_["title"] = null;
            }
         }
         else
         {
            _loc1_["title"] = null;
         }
         if(weapon)
         {
            if(itemVos.indexOf(weapon) != -1)
            {
               _loc1_["weapon"] = weapon.entityId;
            }
            else
            {
               _loc1_["weapon"] = null;
            }
         }
         else
         {
            _loc1_["weapon"] = null;
         }
         if(ornament)
         {
            if(itemVos.indexOf(ornament) != -1)
            {
               _loc1_["ornament"] = ornament.entityId;
            }
            else
            {
               _loc1_["ornament"] = null;
            }
         }
         else
         {
            _loc1_["ornament"] = null;
         }
         if(suit)
         {
            if(itemVos.indexOf(suit) != -1)
            {
               _loc1_["suit"] = suit.entityId;
            }
            else
            {
               _loc1_["suit"] = null;
            }
         }
         else
         {
            _loc1_["suit"] = null;
         }
         if(wing)
         {
            if(itemVos.indexOf(wing) != -1)
            {
               _loc1_["wing"] = wing.entityId;
            }
            else
            {
               _loc1_["wing"] = null;
            }
         }
         else
         {
            _loc1_["wing"] = null;
         }
         if(fashionWeapon)
         {
            if(itemVos.indexOf(fashionWeapon) != -1)
            {
               _loc1_["fashionWeapon"] = fashionWeapon.entityId;
            }
            else
            {
               _loc1_["fashionWeapon"] = null;
            }
         }
         else
         {
            _loc1_["fashionWeapon"] = null;
         }
         return _loc1_;
      }
      
      public function hasItem(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _itemVos.length)
         {
            if(_itemVos[_loc2_].id == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function get realEquip() : Vector.<ItemVo>
      {
         var _loc1_:Vector.<ItemVo> = new Vector.<ItemVo>();
         if(armor)
         {
            _loc1_.push(armor);
         }
         if(weapon)
         {
            _loc1_.push(weapon);
         }
         if(weaponTwo)
         {
            _loc1_.push(weaponTwo);
         }
         if(ornament)
         {
            _loc1_.push(ornament);
         }
         return _loc1_;
      }
      
      public function get fashions() : Vector.<ItemVo>
      {
         var _loc1_:Vector.<ItemVo> = new Vector.<ItemVo>();
         if(suit)
         {
            _loc1_.push(suit);
         }
         if(fashionWeapon)
         {
            _loc1_.push(fashionWeapon);
         }
         return _loc1_;
      }
      
      public function get wardRobe() : Array
      {
         return [wardRobeWeapon,wardRobeArmor,wardRobeWing,wardRobeTitle];
      }
      
      public function get wardRobeTwo() : Array
      {
         return [wardRobeWeaponTwo,wardRobeArmorTwo,wardRobeWingTwo,wardRobeTitleTwo];
      }
      
      public function setWardRobe(param1:Array) : void
      {
         wardRobeWeapon = param1[0];
         wardRobeArmor = param1[1];
         wardRobeWing = param1[2];
         wardRobeTitle = param1[3];
      }
      
      public function setWardRobeTwo(param1:Array) : void
      {
         wardRobeWeaponTwo = param1[0];
         wardRobeArmorTwo = param1[1];
         wardRobeWingTwo = param1[2];
         wardRobeTitleTwo = param1[3];
      }
      
      public function setItemVos(param1:Vector.<ItemVo>) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _itemVos = new Vector.<ItemVo>();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(_loc2_)
            {
               addItem(_loc2_);
            }
            _loc3_++;
         }
      }
      
      public function get souls() : Array
      {
         return [soulArmour,soulWeapon,soulHelmet,soulOrnamen];
      }
      
      public function get soulStones() : Array
      {
         var _loc7_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:Number = NaN;
         var _loc6_:SoulBeadVo = null;
         var _loc3_:Array = souls;
         var _loc4_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc7_];
            if(_loc2_)
            {
               for(var _loc5_ in _loc2_.soulBeads)
               {
                  _loc1_ = Number(_loc2_.soulBeads[_loc5_]);
                  _loc6_ = Unify.vo(_loc1_,"SoulBead.xml");
                  if(_loc6_.soulStoneId > 0)
                  {
                     _loc4_.push(_loc6_);
                  }
               }
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      public function get allSoulStones() : Array
      {
         var _loc7_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:Number = NaN;
         var _loc6_:SoulBeadVo = null;
         var _loc3_:Array = souls;
         var _loc4_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc7_];
            if(_loc2_)
            {
               for(var _loc5_ in _loc2_.soulBeads)
               {
                  _loc1_ = Number(_loc2_.soulBeads[_loc5_]);
                  _loc6_ = Unify.vo(_loc1_,"SoulBead.xml");
                  if(_loc6_.soulStoneId > 0 || _loc6_.buffScene > 0)
                  {
                     _loc4_.push(_loc6_);
                  }
               }
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      public function buildFromWardRobe(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc7_:int = 0;
         var _loc2_:ItemVo = null;
         wardRobeWeapon = int(param1.wardRobeWeapon) || -1;
         wardRobeArmor = int(param1.wardRobeArmor) || -1;
         wardRobeWing = int(param1.wardRobeWing) || -1;
         wardRobeWeaponTwo = int(param1.wardRobeWeaponTwo) || -1;
         wardRobeArmorTwo = int(param1.wardRobeArmorTwo) || -1;
         wardRobeWingTwo = int(param1.wardRobeWingTwo) || -1;
         wardRobeTitle = int(param1.wardRobeTitle) || -1;
         wardRobeTitleTwo = int(param1.wardRobeTitleTwo) || -1;
         var _loc4_:Array = ["soulArmour","soulWeapon","soulHelmet","soulOrnamen"];
         var _loc6_:Object = {};
         for(var _loc5_ in param1)
         {
            _loc3_ = param1[_loc5_];
            if(!(_loc3_ is Number))
            {
               if(_loc3_)
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc4_.length)
                  {
                     if(_loc5_ == _loc4_[_loc7_])
                     {
                        _loc2_ = new ItemVo();
                        _loc2_.count = 1;
                        _loc2_.buildFromObject(_loc3_);
                        if(_loc5_ == "soulArmour")
                        {
                           soulArmour = _loc2_;
                        }
                        else if(_loc5_ == "soulWeapon")
                        {
                           soulWeapon = _loc2_;
                        }
                        else if(_loc5_ == "soulHelmet")
                        {
                           soulHelmet = _loc2_;
                        }
                        else if(_loc5_ == "soulOrnamen")
                        {
                           soulOrnamen = _loc2_;
                        }
                        _itemVos.push(_loc2_);
                        updateRoleProperty(_loc2_,1);
                     }
                     _loc7_++;
                  }
               }
            }
         }
      }
   }
}

