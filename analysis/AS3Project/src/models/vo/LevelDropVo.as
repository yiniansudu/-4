package models.vo
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.VoBasic;
   import models.managers.BattleModelManager;
   import utils.LogicRandom;
   
   public class LevelDropVo extends VoBasic
   {
      
      public var data:Object;
      
      public var id:Number;
      
      public var copyId:Number;
      
      public var type:int;
      
      public var mode:int;
      
      public var role1:int;
      
      public var role2:int;
      
      private var seeds:Object;
      
      private var randoms:Object;
      
      public var config:Object;
      
      private var killCount:Object;
      
      public var drops:Object;
      
      private var mobCount:Number;
      
      private var dropConfigCache:Object = {};
      
      public var pickItems:Object;
      
      private var _dropProbability:Number = 0;
      
      private var _dropExpbability:Number = 0;
      
      private var _dropSpiritbability:Number = 0;
      
      public function LevelDropVo(param1:Object)
      {
         super();
         this.id = param1.id;
         this.copyId = param1.copyId;
         this.type = param1.type;
         this.mode = param1.mode;
         this.role1 = param1.role1;
         this.role2 = param1.role2;
         this.seeds = param1.seeds;
         this.randoms = {};
         this.config = param1.config;
         this.killCount = {};
         this.drops = {};
         this.mobCount = param1.mobCount;
         this.pickItems = {};
      }
      
      public function get dropSpiritbability() : Number
      {
         return _dropSpiritbability;
      }
      
      public function set dropSpiritbability(param1:Number) : void
      {
         _dropSpiritbability = param1;
      }
      
      public function get dropExpbability() : Number
      {
         return _dropExpbability;
      }
      
      public function set dropExpbability(param1:Number) : void
      {
         _dropExpbability = param1;
      }
      
      public function get dropProbability() : Number
      {
         return _dropProbability;
      }
      
      public function set dropProbability(param1:Number) : void
      {
         _dropProbability = param1;
      }
      
      public function dropByMobId(param1:int, param2:Object, param3:int) : Boolean
      {
         var _loc12_:int = 0;
         var _loc17_:int = 0;
         var _loc14_:Number = NaN;
         var _loc7_:int = 0;
         var _loc10_:Object = null;
         var _loc4_:Boolean = false;
         var _loc13_:String = null;
         var _loc9_:String = null;
         var _loc6_:String = null;
         if(!this.config)
         {
            return false;
         }
         var _loc15_:Object = this.config[param1];
         if(!_loc15_)
         {
            SimpleTextLog.getIns().log("在关卡:" + this.id + " 配置中没有找到怪物: " + param1 + " 的掉落信息");
            return false;
         }
         this.killCount[param1] ||= 0;
         if(++this.killCount[param1] > _loc15_.count)
         {
            SimpleTextLog.getIns().log("检测到异常，怪物数量超过最大配置的怪物数！",param1,_loc15_.count);
            return false;
         }
         if(!this.randoms[param1])
         {
            this.randoms[param1] = new LogicRandom(this.seeds[param1]);
         }
         var _loc8_:LogicRandom = this.randoms[param1];
         _loc12_ = 0;
         while(_loc12_ < _loc15_.dropIds.length)
         {
            _loc7_ = int(_loc15_.dropIds[_loc12_]);
            _loc10_ = getDropConfig(_loc7_,this.role1);
            if(_loc10_)
            {
               if(!(param3 != 0 && _loc10_.pickByMan != param3))
               {
                  _loc4_ = this.dropByDropIdAndRole(param2,_loc8_,this.role1,_loc7_);
                  if(!_loc4_)
                  {
                     SimpleTextLog.getIns().log("计算掉落失败, 掉落ID: " + _loc7_ + "mid=" + param1);
                     return false;
                  }
                  _loc13_ = "";
                  for(var _loc11_ in param2.itemID)
                  {
                     _loc13_ += _loc11_ + ",";
                  }
                  _loc9_ = "";
                  for(var _loc5_ in param2.equipID)
                  {
                     _loc9_ += _loc5_ + ",";
                  }
                  _loc6_ = "";
                  for(var _loc16_ in param2.soulID)
                  {
                     _loc6_ += _loc16_ + ",";
                  }
               }
            }
            if(this.role2 > 0 && this.role2 != this.role1)
            {
               this.dropByDropIdAndRole(param2,_loc8_,this.role2,_loc7_);
            }
            _loc12_++;
         }
         return true;
      }
      
      private function dropByDropIdAndRole(param1:Object, param2:LogicRandom, param3:int, param4:int) : Boolean
      {
         var config:Object;
         var dropItems:Array;
         var dropItemProbs:Array;
         var dropEquips:Array;
         var dropEquipProbs:Array;
         var dropfeathers:Array;
         var dropfeatherProbs:Array;
         var dropsoul:Array;
         var dropsoulProbs:Array;
         var dropItemId:int;
         var d1:Number;
         var adddropProbability:Number;
         var num:int;
         var i:int;
         var dropEqId:int;
         var eqNum:int;
         var eqRand:int;
         var j:int;
         var feaNum:int;
         var feaRand:int;
         var dropFeatherId:int;
         var self:LevelDropVo;
         var dropValue:Function;
         var drops:Object = param1;
         var random:LogicRandom = param2;
         var roleId:int = param3;
         var dropId:int = param4;
         if(dropId < 1)
         {
            return false;
         }
         config = getDropConfig(dropId,roleId);
         if(!config)
         {
            return false;
         }
         dropItems = config.dropItems;
         dropItemProbs = config.dropItemProbs;
         dropEquips = config["dropEquips:" + roleId] || [];
         dropEquipProbs = config["dropEquipProbs:" + roleId] || [];
         dropfeathers = config.dropfeathers;
         dropfeatherProbs = config.dropfeatherProbs;
         dropsoul = config.dropSouls;
         dropsoulProbs = config.dropSoulProbs;
         drops.itemID = drops.itemID || {};
         drops.equipID = drops.equipID || {};
         drops.soulID = drops.soulID || {};
         this.drops.itemID = this.drops.itemID || {};
         this.drops.equipID = this.drops.equipID || {};
         this.drops.soulID = this.drops.soulID || {};
         drops.featherID = drops.featherID || {};
         adddropProbability = 1 + this.dropProbability;
         num = 0;
         while(num < config.itemMaxNum)
         {
            if(config.type == 0)
            {
               dropItemId = int(dropItems[random.getArrayRand(dropItemProbs)]);
               if(dropItemId > 0)
               {
                  drops.itemID[dropItemId] ||= 0;
                  drops.itemID[dropItemId]++;
                  this.drops.itemID[dropItemId] ||= 0;
                  this.drops.itemID[dropItemId]++;
               }
            }
            else
            {
               i = 0;
               while(i < dropItems.length)
               {
                  d1 = dropItemProbs[i] * adddropProbability;
                  d1 = Math.round(d1 * 100) / 100;
                  if(random.randomOcced(d1))
                  {
                     dropItemId = int(dropItems[i]);
                     if(dropItemId > 0)
                     {
                        drops.itemID[dropItemId] ||= 0;
                        drops.itemID[dropItemId]++;
                        this.drops.itemID[dropItemId] ||= 0;
                        this.drops.itemID[dropItemId]++;
                     }
                  }
                  i++;
               }
            }
            num++;
         }
         eqNum = 0;
         while(eqNum < config.equMaxNum)
         {
            if(config.type == 0)
            {
               eqRand = random.getArrayRand(dropEquipProbs);
               dropEqId = int(dropEquips[eqRand]);
               if(dropEqId > 0)
               {
                  drops.equipID[dropEqId] ||= 0;
                  drops.equipID[dropEqId]++;
                  this.drops.equipID[dropEqId] ||= 0;
                  this.drops.equipID[dropEqId]++;
               }
            }
            else
            {
               j = 0;
               while(j < dropEquips.length)
               {
                  d1 = dropEquipProbs[j] * adddropProbability;
                  d1 = Math.round(d1 * 100) / 100;
                  if(random.randomOcced(d1))
                  {
                     dropEqId = int(dropEquips[j]);
                     if(dropEqId > 0)
                     {
                        drops.equipID[dropEqId] ||= 0;
                        drops.equipID[dropEqId]++;
                        this.drops.equipID[dropEqId] ||= 0;
                        this.drops.equipID[dropEqId]++;
                     }
                  }
                  j++;
               }
            }
            eqNum++;
         }
         feaNum = 0;
         while(feaNum < config.feaMaxNum)
         {
            if(config.type == 0)
            {
               feaRand = random.getArrayRand(dropfeatherProbs);
               dropFeatherId = int(dropfeathers[feaRand]);
               if(dropFeatherId > 0)
               {
                  drops.featherID[dropFeatherId] ||= 0;
                  drops.featherID[dropFeatherId]++;
                  this.drops.featherID[dropFeatherId] ||= 0;
                  this.drops.featherID[dropFeatherId]++;
               }
            }
            else
            {
               j = 0;
               while(j < dropfeathers.length)
               {
                  d1 = dropfeatherProbs[j] * adddropProbability;
                  d1 = Math.round(d1 * 100) / 100;
                  if(random.randomOcced(d1))
                  {
                     dropFeatherId = int(dropfeathers[j]);
                     if(dropFeatherId > 0)
                     {
                        drops.featherID[dropFeatherId] ||= 0;
                        drops.featherID[dropFeatherId]++;
                        this.drops.featherID[dropFeatherId] ||= 0;
                        this.drops.featherID[dropFeatherId]++;
                     }
                  }
                  j++;
               }
            }
            feaNum++;
         }
         feaNum = 0;
         while(feaNum < config.soulMaxNum)
         {
            if(config.type == 0)
            {
               feaRand = random.getArrayRand(dropsoulProbs);
               dropFeatherId = int(dropsoulProbs[feaRand]);
               if(dropFeatherId > 0)
               {
                  drops.soulID[dropFeatherId] ||= 0;
                  drops.soulID[dropFeatherId]++;
                  this.drops.soulID[dropFeatherId] ||= 0;
                  this.drops.soulID[dropFeatherId]++;
               }
            }
            else
            {
               j = 0;
               while(j < dropsoul.length)
               {
                  d1 = dropsoulProbs[j] * adddropProbability;
                  d1 = Math.round(d1 * 100) / 100;
                  if(random.randomOcced(d1))
                  {
                     dropFeatherId = int(dropsoul[j]);
                     if(dropFeatherId > 0)
                     {
                        drops.soulID[dropFeatherId] ||= 0;
                        drops.soulID[dropFeatherId]++;
                        this.drops.soulID[dropFeatherId] ||= 0;
                        this.drops.soulID[dropFeatherId]++;
                     }
                  }
                  j++;
               }
            }
            feaNum++;
         }
         self = this;
         dropValue = function(param1:*, param2:Number):void
         {
            drops[param1] ||= 0;
            if(config[param1])
            {
               var _loc3_:* = param1;
               var _loc4_:* = drops[_loc3_] + parseInt(config[param1]);
               drops[_loc3_] = _loc4_;
               drops[param1] += int(config[param1] * param2);
            }
            self.drops[param1] ||= 0;
            if(config[param1])
            {
               _loc3_ = param1;
               _loc4_ = self.drops[_loc3_] + parseInt(config[param1]);
               self.drops[_loc3_] = _loc4_;
               self.drops[param1] += int(config[param1] * param2);
            }
         };
         dropValue("exp",this._dropExpbability);
         dropValue("spirit",this._dropSpiritbability);
         dropValue("fuIntegral",0);
         return true;
      }
      
      private function getDropConfig(param1:int, param2:int) : Object
      {
         var _loc12_:Object = null;
         var _loc4_:Array = null;
         var _loc10_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:String = null;
         var _loc6_:Array = null;
         var _loc3_:Array = null;
         var _loc13_:Array = null;
         var _loc11_:Array = null;
         var _loc9_:Array = null;
         var _loc5_:Array = null;
         dropConfigCache[param1] ||= {};
         if(!dropConfigCache[param1][param2])
         {
            _loc12_ = data[param1.toString()];
            if(!_loc12_)
            {
               trace("没有找到该掉落配置, id: " + param1,"roleId=" + param2);
               return null;
            }
            _loc4_ = _loc12_.itemId.split(";");
            _loc10_ = _loc12_.itemProbability.split(";");
            if(_loc4_.length != _loc10_.length)
            {
               trace("掉落编码: " + param1 + " 的物品类型和概率数量不一致");
               return null;
            }
            _loc12_.dropItems = _loc4_;
            _loc12_.dropItemProbs = _loc10_;
            _loc8_ = 1;
            while(_loc8_ <= 7)
            {
               _loc7_ = "equ" + _loc8_;
               if(!_loc12_[_loc7_])
               {
                  SimpleTextLog.getIns().log2("掉落编码: " + param1 + " 没有配置职业: " + param2 + " 的掉落");
                  return null;
               }
               _loc6_ = _loc12_[_loc7_].split(";");
               _loc3_ = _loc12_.equProbability.split(";");
               if(_loc6_.length != _loc3_.length)
               {
                  SimpleTextLog.getIns().log2("掉落编码: " + param1 + " 的装备类型和概率数量不一致");
                  return null;
               }
               _loc12_["dropEquips:" + _loc8_] = _loc6_;
               _loc12_["dropEquipProbs:" + _loc8_] = _loc3_;
               _loc8_++;
            }
            if(_loc12_.hasOwnProperty("featherID"))
            {
               _loc13_ = _loc12_.featherID.split(";");
               _loc11_ = _loc12_.feaProbability.split(";");
               if(_loc13_.length != _loc11_.length)
               {
                  trace("掉落编码: " + param1 + " 的羽毛类型和概率数量不一致");
                  return null;
               }
               _loc12_.dropfeathers = _loc13_;
               _loc12_.dropfeatherProbs = _loc11_;
            }
            _loc9_ = _loc12_.soulId.split(";");
            _loc5_ = _loc12_.soulProbability.split(";");
            if(_loc9_.length != _loc5_.length)
            {
               trace("掉落编码: " + param1 + " 的物品类型和概率数量不一致");
               return null;
            }
            _loc12_.dropSouls = _loc9_;
            _loc12_.dropSoulProbs = _loc5_;
            dropConfigCache[param1][param2] = _loc12_;
         }
         return dropConfigCache[param1][param2];
      }
      
      public function hasDropByMonsterId(param1:Number) : int
      {
         if(!this.config)
         {
            return 0;
         }
         var _loc3_:Object = this.config[param1];
         SimpleTextLog.getIns().log(JSON.stringify(_loc3_));
         if(!_loc3_)
         {
            SimpleTextLog.getIns().log("在关卡:" + this.id + " 配置中没有找到怪物: " + param1 + " 的掉落信息");
            return 0;
         }
         var _loc2_:int = int(_loc3_.count);
         if(_loc3_.count_hasGet)
         {
            _loc2_ = 0;
         }
         _loc3_.count_hasGet = true;
         return _loc2_;
      }
      
      public function test() : void
      {
         var _loc1_:* = undefined;
         var _loc5_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         for(var _loc2_ in this.config)
         {
            _loc1_ = this.config[_loc2_].count;
            _loc5_ = 0;
            while(_loc5_ < _loc1_)
            {
               _loc3_ = BattleModelManager.getIns().getDrop(_loc2_);
               if(_loc3_)
               {
                  _loc4_ = 0;
                  while(_loc4_ < _loc3_.length)
                  {
                     if(_loc3_[_loc4_].getIsItem())
                     {
                        trace("getIsItem=",_loc3_[_loc4_].id);
                     }
                     else if(_loc3_[_loc4_].getIsFeather())
                     {
                        trace("getIsFeather=",_loc3_[_loc4_].id);
                     }
                     _loc4_++;
                  }
               }
               _loc5_++;
            }
         }
      }
   }
}

