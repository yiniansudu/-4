package modules.utils
{
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.UserVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.FashionSuitVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.PropVo;
   import models.vo.module.TitleVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   
   public class AttributeValue
   {
      
      public function AttributeValue()
      {
         super();
      }
      
      public static function getNameValuesNumber(param1:Object, param2:int = 0) : Array
      {
         var _loc3_:Array = [];
         setNameValues(_loc3_,param2,"魔抗",param1,"magRes",1,true);
         setNameValues(_loc3_,param2,"破魔",param1,"reduceMagDef",1,true);
         setNameValues(_loc3_,param2,"命中",param1,"hit",1,true);
         setNameValues(_loc3_,param2,"闪避",param1,"dodge",1,true);
         setNameValues(_loc3_,param2,"暴击",param1,"critical",1,true);
         setNameValues(_loc3_,param2,"韧性",param1,"toughness",1,true);
         setNameValues(_loc3_,param2,"生命",param1,"hpMax",1,false);
         setNameValues(_loc3_,param2,"魔法",param1,"mpMax",1,false);
         setNameValues(_loc3_,param2,"攻击",param1,"atk",1,false);
         setNameValues(_loc3_,param2,"防御",param1,"phyDef",1,false);
         setNameValues(_loc3_,param2,"幸运",param1,"lucky",1,false);
         setNameValues(_loc3_,param2,"守护",param1,"guardian",1,false);
         setNameValues(_loc3_,param2,"回血",param1,"reHP",1,false);
         setNameValues(_loc3_,param2,"回魔",param1,"reMP",1,false);
         setNameValues(_loc3_,param2,"吸血",param1,"suckBlood",1,false);
         setNameValues(_loc3_,param2,"反伤",param1,"backLash",1,false);
         setNameValues(_loc3_,param2,"移速",param1,"xMove",1,false);
         setNameValues(_loc3_,param2,"疲劳",param1,"fatigueMax",1,false);
         setNameValues(_loc3_,param2,"恢复",param1,"reFatigue",1,false);
         return _loc3_;
      }
      
      public static function getNameValues(param1:Object, param2:int = 0, param3:Boolean = true, param4:Number = 1) : Array
      {
         var _loc9_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Array = null;
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Array = [];
         if(param1 is PropVo == false)
         {
            if(param3 == true)
            {
               _loc9_ = param4;
               _loc7_ = param4;
               _loc8_ = param4;
               _loc5_ = param4;
               if(param1 is MagicweaponVo && param1["fiveElements"] != "")
               {
                  _loc6_ = String(param1["fiveElements"]).split(",");
                  _loc12_ = 0;
                  while(_loc12_ < _loc6_.length)
                  {
                     _loc10_ = int(_loc6_[_loc12_]);
                     if(_loc10_ == 1)
                     {
                        _loc9_ = param4 * 1.5;
                     }
                     else if(_loc10_ == 3)
                     {
                        _loc7_ = param4 * 1.5;
                     }
                     else if(_loc10_ == 4)
                     {
                        _loc8_ = param4 * 1.5;
                     }
                     else if(_loc10_ == 5)
                     {
                        _loc5_ = param4 * 1.5;
                     }
                     _loc12_++;
                  }
               }
               setNameValues(_loc11_,param2,"生命",param1,"hpMax",_loc8_);
               setNameValues(_loc11_,param2,"魔法",param1,"mpMax",_loc7_);
               setNameValues(_loc11_,param2,"攻击",param1,"atk",_loc9_);
               setNameValues(_loc11_,param2,"防御",param1,"phyDef",_loc5_);
            }
            setNameValues(_loc11_,param2,"魔抗",param1,"magRes",param4);
            setNameValues(_loc11_,param2,"破魔",param1,"reduceMagDef",param4);
            setNameValues(_loc11_,param2,"命中",param1,"hit",param4);
            setNameValues(_loc11_,param2,"闪避",param1,"dodge",param4);
            setNameValues(_loc11_,param2,"暴击",param1,"critical",param4);
            setNameValues(_loc11_,param2,"韧性",param1,"toughness",param4);
            setNameValues(_loc11_,param2,"幸运",param1,"lucky",param4);
            setNameValues(_loc11_,param2,"守护",param1,"guardian",param4);
            setNameValues(_loc11_,param2,"回血",param1,"reHP",param4);
            setNameValues(_loc11_,param2,"回魔",param1,"reMP",param4);
            setNameValues(_loc11_,param2,"吸血",param1,"suckBlood",param4);
            setNameValues(_loc11_,param2,"反伤",param1,"backLash",param4);
            setNameValues(_loc11_,param2,"移速",param1,"xMove",param4);
            setNameValues(_loc11_,param2,"疲劳",param1,"fatigueMax",param4);
            setNameValues(_loc11_,param2,"恢复",param1,"reFatigue",param4);
            if(param1.hasOwnProperty("soar") || param1.hasOwnProperty("sprint"))
            {
               setNameValues(_loc11_,param2,"腾空",param1,"soar",param4);
               setNameValues(_loc11_,param2,"疾行",param1,"sprint",param4);
            }
         }
         if(param1 is PropVo)
         {
            if(param1.attributV1 > 0)
            {
               _loc11_.push({
                  "name":attributeToName(param1.attributeT1),
                  "num":param1.attributV1,
                  "sign":": "
               });
            }
            if(param1.attributV2 > 0)
            {
               _loc11_.push({
                  "name":attributeToName(param1.attributeT2),
                  "num":param1.attributV2,
                  "sign":": "
               });
            }
            if(param1.attributV3 > 0)
            {
               _loc11_.push({
                  "name":attributeToName(param1.attributeT3),
                  "num":param1.attributV3,
                  "sign":": "
               });
            }
         }
         AttributeValue.ArraySortByAttribute(_loc11_);
         return _loc11_;
      }
      
      private static function setNameValues(param1:Array, param2:int, param3:String, param4:Object, param5:String, param6:Number = 1, param7:Boolean = false) : void
      {
         var _loc16_:Object = null;
         var _loc15_:Array = null;
         var _loc11_:int = 0;
         var _loc13_:Array = null;
         var _loc17_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc14_:Number = NaN;
         if(!param4.hasOwnProperty(param5))
         {
            return;
         }
         var _loc8_:String = String(param4[param5]);
         var _loc9_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param4.id);
         var _loc10_:String = param5 + "Add";
         if(_loc8_ != "0" && _loc8_ != "null")
         {
            if(param2 == 0)
            {
               if(isPercent(param5))
               {
                  _loc15_ = _loc8_.split(";");
                  _loc8_ = "";
                  _loc11_ = 0;
                  while(_loc11_ < _loc15_.length)
                  {
                     _loc8_ += getIsNumber(_loc15_[_loc11_] * 100,param7) + "%";
                     if(_loc11_ == 0 && _loc15_.length == 2)
                     {
                        _loc8_ += "~";
                     }
                     _loc11_++;
                  }
                  _loc16_ = {
                     "name":param3,
                     "num":_loc8_,
                     "sign":": "
                  };
               }
               else
               {
                  _loc13_ = _loc8_.split(";");
                  if(_loc13_.length >= 2)
                  {
                     _loc8_ = _loc13_.join("~");
                  }
                  else
                  {
                     _loc8_ = String(getIsNumber(Number(_loc8_),param7));
                  }
                  _loc16_ = {
                     "name":param3,
                     "num":_loc8_,
                     "sign":": "
                  };
               }
               param1.push(_loc16_);
            }
            else
            {
               if(param4.hasOwnProperty(_loc10_) && param4[_loc10_] != "0")
               {
                  _loc17_ = Number(param4[param5]);
                  if(isPercent(param5))
                  {
                     _loc12_ = Unify.roundFd(param2 * Number(param4[param5 + "Add"]) * param6);
                     _loc14_ = _loc17_ * 100 - _loc12_ * 100;
                     _loc14_ = getIsNumber(_loc14_,param7);
                     if(_loc12_ > 0)
                     {
                        _loc12_ = getIsNumber(_loc12_ * 100,param7);
                        _loc8_ = _loc14_ + "%(+" + _loc12_ + "%)";
                     }
                     else if(_loc12_ < 0)
                     {
                        _loc12_ = getIsNumber(-1 * _loc12_ * 100,param7);
                        _loc12_ = _loc12_ * -1;
                        _loc8_ = _loc14_ + "%(" + _loc12_ + "%)";
                     }
                     else
                     {
                        _loc8_ = _loc14_ + "%";
                     }
                  }
                  else
                  {
                     _loc12_ = getIsNumber(param2 * Number(param4[param5 + "Add"]) * param6,param7);
                     _loc14_ = _loc17_ - _loc12_;
                     if(_loc9_ && !isNaN(_loc9_[param5]))
                     {
                        _loc14_ = Number(_loc9_[param5]);
                        _loc12_ = _loc17_ - _loc14_;
                     }
                     if(_loc12_ > 0)
                     {
                        _loc8_ = _loc14_ + "(+" + _loc12_ + ")";
                     }
                     else if(_loc12_ < 0)
                     {
                        _loc8_ = _loc14_ + "(" + _loc12_ + ")";
                     }
                     else
                     {
                        _loc8_ = _loc14_ + "";
                     }
                  }
                  _loc16_ = {
                     "name":param3,
                     "num":_loc8_,
                     "sign":": "
                  };
               }
               else
               {
                  _loc16_ = {
                     "name":param3,
                     "num":_loc8_,
                     "sign":": "
                  };
               }
               param1.push(_loc16_);
            }
         }
         else if(param2 > 0)
         {
            if(param4.hasOwnProperty(_loc10_) && param4[_loc10_] != "0")
            {
               _loc17_ = Number(param4[param5]);
               if(isPercent(param5))
               {
                  _loc12_ = param2 * Number(param4[param5 + "Add"]) * param6;
                  _loc14_ = getIsNumber((_loc17_ - _loc12_) * 100,param7);
                  if(_loc14_ < 0)
                  {
                     _loc14_ = 0;
                  }
                  if(_loc12_ > 0)
                  {
                     _loc12_ = getIsNumber(_loc12_ * 100,param7);
                     _loc8_ = _loc14_ + "%(+" + _loc12_ + "%)";
                  }
                  else if(_loc12_ < 0)
                  {
                     _loc12_ = getIsNumber(-1 * _loc12_ * 100,param7);
                     _loc12_ = _loc12_ * -1;
                     _loc8_ = _loc14_ + "%(" + _loc12_ + "%)";
                  }
                  else
                  {
                     _loc8_ = _loc14_ + "%";
                  }
               }
               else
               {
                  _loc12_ = getIsNumber(param2 * Number(param4[param5 + "Add"]) * param6,param7);
                  _loc14_ = _loc17_ - _loc12_;
                  if(_loc14_ < 0)
                  {
                     _loc14_ = 0;
                  }
                  if(_loc12_ > 0)
                  {
                     _loc8_ = _loc14_ + "(+" + _loc12_ + ")";
                  }
                  else if(_loc12_ < 0)
                  {
                     _loc8_ = _loc14_ + "(" + _loc12_ + ")";
                  }
                  else
                  {
                     _loc8_ = _loc14_ + "";
                  }
                  if(_loc12_ == 0 && _loc14_ == 0)
                  {
                     return;
                  }
               }
               _loc16_ = {
                  "name":param3,
                  "num":_loc8_,
                  "sign":": "
               };
               param1.push(_loc16_);
            }
         }
         if(_loc16_ != null)
         {
            _loc16_.numName = param5;
         }
      }
      
      private static function getIsNumber(param1:Number, param2:Boolean) : Number
      {
         return param2 ? param1 : Math.round(param1);
      }
      
      public static function isPercent(param1:String) : Boolean
      {
         switch(param1)
         {
            case "magRes":
            case "reduceMagDef":
            case "hit":
            case "dodge":
            case "critical":
            case "toughness":
               break;
            default:
               return false;
         }
         return true;
      }
      
      public static function getFashionSuitValues(param1:int, param2:int = 0, param3:String = "", param4:int = 0, param5:uint = 0, param6:UserVO = null) : Array
      {
         var _loc27_:ItemVo = null;
         var _loc14_:ItemVo = null;
         var _loc10_:Boolean = false;
         var _loc7_:Equipment = null;
         var _loc18_:FashionVo = null;
         var _loc23_:FashionVo = null;
         var _loc15_:Array = null;
         var _loc17_:Array = null;
         var _loc19_:String = null;
         var _loc16_:String = null;
         var _loc8_:Number = NaN;
         var _loc20_:String = null;
         var _loc9_:FashionVo = null;
         var _loc28_:Object = null;
         var _loc24_:int = 0;
         var _loc22_:FashionSuitVo = ItemVoManager.getIns().getFashionSuitVoById(param1);
         var _loc13_:Object = {};
         _loc13_[_loc22_.attributeT1] = _loc22_.attributV1;
         _loc13_[_loc22_.attributeT2] = _loc22_.attributV2;
         _loc13_[_loc22_.attributeT3] = _loc22_.attributV3;
         var _loc11_:Array = [];
         _loc11_[0] = {
            "name":_loc22_.name + "(1/2)",
            "color":param5,
            "num":"",
            "sign":""
         };
         if(_loc13_["hpMax"])
         {
            setNameValues(_loc11_,param2,"生命",_loc13_,"hpMax",1);
         }
         if(_loc13_["mpMax"])
         {
            setNameValues(_loc11_,param2,"魔法",_loc13_,"mpMax",1);
         }
         if(_loc13_["atk"])
         {
            setNameValues(_loc11_,param2,"攻击",_loc13_,"atk",1);
         }
         if(_loc13_["phyDef"])
         {
            setNameValues(_loc11_,param2,"防御",_loc13_,"phyDef",1);
         }
         if(_loc13_["magRes"])
         {
            setNameValues(_loc11_,param2,"魔抗",_loc13_,"magRes",1);
         }
         if(_loc13_["reduceMagDef"])
         {
            setNameValues(_loc11_,param2,"破魔",_loc13_,"reduceMagDef",1);
         }
         if(_loc13_["hit"])
         {
            setNameValues(_loc11_,param2,"命中",_loc13_,"hit",1);
         }
         if(_loc13_["dodge"])
         {
            setNameValues(_loc11_,param2,"闪避",_loc13_,"dodge",1);
         }
         if(_loc13_["critical"])
         {
            setNameValues(_loc11_,param2,"暴击",_loc13_,"critical",1);
         }
         if(_loc13_["toughness"])
         {
            setNameValues(_loc11_,param2,"韧性",_loc13_,"toughness",1);
         }
         if(_loc13_["lucky"])
         {
            setNameValues(_loc11_,param2,"幸运",_loc13_,"lucky",1);
         }
         if(_loc13_["guardian"])
         {
            setNameValues(_loc11_,param2,"守护",_loc13_,"guardian",1);
         }
         if(_loc13_["reHP"])
         {
            setNameValues(_loc11_,param2,"回血",_loc13_,"reHP",1);
         }
         if(_loc13_["reMP"])
         {
            setNameValues(_loc11_,param2,"回魔",_loc13_,"reMP",1);
         }
         if(_loc13_["suckBlood"])
         {
            setNameValues(_loc11_,param2,"吸血",_loc13_,"suckBlood",1);
         }
         if(_loc13_["backLash"])
         {
            setNameValues(_loc11_,param2,"反伤",_loc13_,"backLash",1);
         }
         var _loc25_:Number = 9342606;
         var _loc26_:uint = param5;
         var _loc21_:uint = param5;
         if(param3 == "backpack" || param3 == "mall")
         {
            setColor(_loc11_,_loc25_);
         }
         else
         {
            if(param6 == null)
            {
               _loc7_ = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.equipments;
            }
            else
            {
               _loc7_ = param6.equipments;
            }
            _loc27_ = _loc7_.suit;
            _loc14_ = _loc7_.fashionWeapon;
            if(_loc27_ && _loc14_)
            {
               _loc18_ = ItemVoManager.getIns().getFashionVoById(_loc27_.id);
               _loc23_ = ItemVoManager.getIns().getFashionVoById(_loc14_.id);
               if(_loc18_.suitId == _loc23_.suitId)
               {
                  if(GameData.playerIsInTown == false)
                  {
                     _loc15_ = _loc22_.dungeonAttribute.split("|");
                     _loc24_ = 0;
                     while(_loc24_ < _loc15_.length)
                     {
                        _loc17_ = _loc15_[_loc24_].split(":");
                        _loc19_ = _loc17_[0];
                        _loc16_ = attributeToName(_loc19_);
                        _loc8_ = Number(_loc17_[1]);
                        if(_loc8_ > 0)
                        {
                           _loc20_ = _loc8_ > 1 ? String(_loc8_) : int(_loc8_ * 100) + "%";
                           _loc28_ = {
                              "name":_loc16_,
                              "num":_loc20_,
                              "sign":": "
                           };
                           _loc11_.push(_loc28_);
                        }
                        _loc24_++;
                     }
                  }
                  _loc10_ = true;
                  setColor(_loc11_,_loc26_);
                  _loc11_[0].name = _loc22_.name + "(2/2)";
               }
               else
               {
                  setColor(_loc11_,_loc25_);
               }
            }
            else
            {
               setColor(_loc11_,_loc25_);
            }
         }
         var _loc12_:Array = _loc22_.relateFashionID.split(";");
         _loc24_ = 0;
         while(_loc24_ < _loc12_.length)
         {
            _loc9_ = ItemVoManager.getIns().getFashionVoById(_loc12_[_loc24_]);
            _loc28_ = {
               "name":_loc9_.name,
               "num":"",
               "sign":"",
               "color":_loc25_
            };
            if(_loc10_)
            {
               _loc28_.color = _loc21_;
            }
            else
            {
               if(param4 == _loc9_.id)
               {
                  _loc28_.color = _loc21_;
               }
               if(param4 == _loc9_.id)
               {
                  _loc28_.color = _loc21_;
               }
            }
            _loc11_.splice(1,0,_loc28_);
            _loc24_++;
         }
         if(_loc22_.skillId > 0)
         {
            _loc28_ = {
               "name":"效果：" + _loc22_.describe,
               "num":"",
               "sign":"",
               "color":_loc25_
            };
            if(_loc10_)
            {
               _loc28_.color = _loc21_;
            }
            _loc11_.push(_loc28_);
         }
         return _loc11_;
      }
      
      private static function setColor(param1:Array, param2:uint) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 1;
         while(_loc3_ < param1.length)
         {
            param1[_loc3_].color = param2;
            _loc3_++;
         }
      }
      
      public static function getFashionTime(param1:Number, param2:Number) : Object
      {
         var _loc3_:String = null;
         var _loc4_:Object = {
            "name":"剩余时间:",
            "num":""
         };
         if(param2 == -1)
         {
            _loc4_.name = "永久";
            _loc4_.color = 16777215;
         }
         else
         {
            _loc3_ = Unify.getTimeString(param1 + param2);
            if(_loc3_ == "-1")
            {
               _loc4_.name = "已经过期";
               _loc4_.color = 16711680;
            }
            else
            {
               _loc4_.color = 16777215;
               _loc4_.num = _loc3_;
            }
         }
         return _loc4_;
      }
      
      public static function attributeToName(param1:String) : String
      {
         if(param1 == "hpMax")
         {
            return "生命";
         }
         if(param1 == "mpMax")
         {
            return "魔法";
         }
         if(param1 == "atk")
         {
            return "攻击";
         }
         if(param1 == "phyDef")
         {
            return "防御";
         }
         if(param1 == "magRes")
         {
            return "魔抗";
         }
         if(param1 == "reduceMagDef")
         {
            return "破魔";
         }
         if(param1 == "hit")
         {
            return "命中";
         }
         if(param1 == "dodge")
         {
            return "闪避";
         }
         if(param1 == "critical")
         {
            return "暴击";
         }
         if(param1 == "toughness")
         {
            return "韧性";
         }
         if(param1 == "lucky")
         {
            return "幸运";
         }
         if(param1 == "guardian")
         {
            return "守护";
         }
         if(param1 == "reHP")
         {
            return "回血";
         }
         if(param1 == "reMP")
         {
            return "回魔";
         }
         if(param1 == "suckBlood")
         {
            return "吸血";
         }
         if(param1 == "backLash")
         {
            return "反伤";
         }
         if(param1 == "soar")
         {
            return "腾空";
         }
         if(param1 == "sprint")
         {
            return "疾行";
         }
         if(param1 == "xMove")
         {
            return "移速";
         }
         if(param1 == "fatigueMax")
         {
            return "疲劳";
         }
         if(param1 == "reFatigue")
         {
            return "恢复";
         }
         return "";
      }
      
      public static function nameToAttribute(param1:String) : String
      {
         if(param1 == "生命")
         {
            return "hpMax";
         }
         if(param1 == "魔法")
         {
            return "mpMax";
         }
         if(param1 == "攻击")
         {
            return "atk";
         }
         if(param1 == "防御")
         {
            return "phyDef";
         }
         if(param1 == "魔抗")
         {
            return "magRes";
         }
         if(param1 == "破魔")
         {
            return "reduceMagDef";
         }
         if(param1 == "命中")
         {
            return "hit";
         }
         if(param1 == "闪避")
         {
            return "dodge";
         }
         if(param1 == "暴击")
         {
            return "critical";
         }
         if(param1 == "韧性")
         {
            return "toughness";
         }
         if(param1 == "幸运")
         {
            return "lucky";
         }
         if(param1 == "守护")
         {
            return "guardian";
         }
         if(param1 == "回血")
         {
            return "reHP";
         }
         if(param1 == "回魔")
         {
            return "reMP";
         }
         if(param1 == "吸血")
         {
            return "suckBlood";
         }
         if(param1 == "反伤")
         {
            return "backLash";
         }
         if(param1 == "腾空")
         {
            return "soar";
         }
         if(param1 == "疾行")
         {
            return "sprint";
         }
         if(param1 == "移速")
         {
            return "xMove";
         }
         if(param1 == "疲劳")
         {
            return "fatigueMax";
         }
         if(param1 == "恢复")
         {
            return "reFatigue";
         }
         return "";
      }
      
      public static function attributeToNumber(param1:String) : int
      {
         if(param1 == "生命" || param1 == "hpMax")
         {
            return 0;
         }
         if(param1 == "魔法" || param1 == "mpMax")
         {
            return 1;
         }
         if(param1 == "攻击" || param1 == "atk")
         {
            return 2;
         }
         if(param1 == "防御" || param1 == "phyDef")
         {
            return 3;
         }
         if(param1 == "魔抗" || param1 == "magRes")
         {
            return 4;
         }
         if(param1 == "破魔" || param1 == "reduceMagDef")
         {
            return 5;
         }
         if(param1 == "命中" || param1 == "hit")
         {
            return 6;
         }
         if(param1 == "闪避" || param1 == "dodge")
         {
            return 7;
         }
         if(param1 == "暴击" || param1 == "critical")
         {
            return 8;
         }
         if(param1 == "韧性" || param1 == "toughness")
         {
            return 9;
         }
         if(param1 == "幸运" || param1 == "lucky")
         {
            return 10;
         }
         if(param1 == "守护" || param1 == "guardian")
         {
            return 11;
         }
         if(param1 == "回血" || param1 == "reHP")
         {
            return 12;
         }
         if(param1 == "回魔" || param1 == "reMP")
         {
            return 13;
         }
         if(param1 == "吸血" || param1 == "suckBlood")
         {
            return 140;
         }
         if(param1 == "反伤" || param1 == "backLash")
         {
            return 150;
         }
         if(param1 == "腾空" || param1 == "soar")
         {
            return 16;
         }
         if(param1 == "疾行" || param1 == "sprint")
         {
            return 17;
         }
         if(param1 == "移速" || param1 == "xMove")
         {
            return 18;
         }
         if(param1 == "疲劳" || param1 == "fatigueMax")
         {
            return 19;
         }
         if(param1 == "恢复" || param1 == "reFatigue")
         {
            return 20;
         }
         return -1;
      }
      
      public static function ArraySortByAttribute(param1:Array) : void
      {
         var arr:Array = param1;
         arr.sort(function(param1:Object, param2:Object):int
         {
            var _loc4_:int = attributeToNumber(param1.name);
            var _loc3_:int = attributeToNumber(param2.name);
            return _loc4_ - _loc3_;
         });
      }
      
      public static function attributeToPercent(param1:String, param2:Number) : String
      {
         var _loc3_:String = null;
         if(param1 == "magRes")
         {
            _loc3_ = int(param2 * 100) + "%";
         }
         else if(param1 == "reduceMagDef")
         {
            _loc3_ = int(param2 * 100) + "%";
         }
         else if(param1 == "hit")
         {
            _loc3_ = int(param2 * 100) + "%";
         }
         else if(param1 == "dodge")
         {
            _loc3_ = int(param2 * 100) + "%";
         }
         else if(param1 == "critical")
         {
            _loc3_ = int(param2 * 100) + "%";
         }
         else if(param1 == "toughness")
         {
            _loc3_ = int(param2 * 100) + "%";
         }
         else
         {
            _loc3_ = param2.toString();
         }
         return _loc3_;
      }
      
      public static function vipTitleBuff(param1:TitleVo) : Array
      {
         var _loc2_:BuffSceneConfigVo = null;
         var _loc3_:Array = [];
         if(param1.isShowBuff)
         {
            _loc3_ = String(param1.vipForBuffIds[0]).split(",");
            _loc2_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc3_[0]);
            _loc3_ = String(_loc2_.describe.split("：")[1]).split(",");
         }
         return _loc3_;
      }
      
      public static function getConfigAttribute(param1:Object) : Array
      {
         var _loc3_:String = null;
         var _loc6_:Array = null;
         var _loc2_:* = undefined;
         var _loc4_:* = undefined;
         var _loc7_:Array = [];
         for(var _loc5_:String in param1)
         {
            _loc3_ = param1[_loc5_] || "";
            _loc6_ = _loc3_.split(";");
            if(_loc6_.length == 2)
            {
               _loc2_ = attributeToPercent(_loc5_,_loc6_[0]);
               _loc4_ = attributeToPercent(_loc5_,_loc6_[1]);
               if(_loc2_ == _loc4_)
               {
                  _loc3_ = "(" + _loc2_ + ")";
               }
               else
               {
                  _loc3_ = "(" + _loc2_ + "~" + _loc4_ + ")";
               }
               _loc7_.push({
                  "name":attributeToName(_loc5_),
                  "value":_loc3_
               });
            }
         }
         return _loc7_;
      }
      
      public static function getAttributeNames() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push("hpMax");
         _loc1_.push("mpMax");
         _loc1_.push("atk");
         _loc1_.push("phyDef");
         _loc1_.push("magRes");
         _loc1_.push("reduceMagDef");
         _loc1_.push("hit");
         _loc1_.push("dodge");
         _loc1_.push("critical");
         _loc1_.push("toughness");
         _loc1_.push("lucky");
         _loc1_.push("guardian");
         _loc1_.push("reHP");
         _loc1_.push("reMP");
         _loc1_.push("suckBlood");
         _loc1_.push("backLash");
         _loc1_.push("soar");
         _loc1_.push("sprint");
         _loc1_.push("xMove");
         _loc1_.push("fatigueMax");
         _loc1_.push("reFatigue");
         return _loc1_;
      }
      
      public static function reCountBasicValue(param1:Object, param2:int) : void
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:Array = getAttributeNames();
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc7_];
            if(param1.hasOwnProperty(_loc5_))
            {
               _loc4_ = Number(param1[_loc5_]);
               if(_loc4_ != 0)
               {
                  _loc3_ = Unify.round(param2 * Number(param1[_loc5_ + "Add"]));
                  param1[_loc5_] = _loc4_ - _loc3_;
               }
            }
            _loc7_++;
         }
      }
      
      public static function reCountValue(param1:Object, param2:int) : void
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:Array = getAttributeNames();
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc7_];
            if(param1.hasOwnProperty(_loc5_))
            {
               _loc4_ = Number(param1[_loc5_]);
               if(_loc4_ != 0)
               {
                  _loc3_ = Unify.round(param2 * Number(param1[_loc5_ + "Add"]));
                  param1[_loc5_] = _loc4_ + _loc3_;
               }
            }
            _loc7_++;
         }
      }
   }
}

