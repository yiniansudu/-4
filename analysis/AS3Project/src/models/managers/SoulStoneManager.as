package models.managers
{
   import com.game.utils.Singleton;
   import flash.utils.getDefinitionByName;
   import models.vo.UserVO;
   import models.vo.module.SoulBeadVo;
   import models.vo.module.SoulStoneVo;
   import models.vo.souls.S10010001;
   import models.vo.souls.S10030001;
   import models.vo.souls.S10040001;
   import models.vo.souls.S10050001;
   import models.vo.souls.S10060001;
   import models.vo.souls.TakeSoulStone;
   import modules.utils.Unify;
   import viewers.entitys.man.RoleEntity;
   
   public class SoulStoneManager extends Singleton
   {
      
      S10010001;
      S10030001;
      S10040001;
      S10050001;
      S10060001;
      
      private var _s:Vector.<TakeSoulStone> = new Vector.<TakeSoulStone>();
      
      public function SoulStoneManager()
      {
         super();
      }
      
      public static function getIns() : SoulStoneManager
      {
         return Singleton.getIns(SoulStoneManager);
      }
      
      public function clear() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this._s.length)
         {
            this._s[_loc1_].destroy();
            _loc1_++;
         }
         this._s.length = 0;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._s.length)
         {
            this._s[_loc2_].advanceTime(param1);
            _loc2_++;
         }
      }
      
      public function Start(param1:RoleEntity, param2:UserVO) : void
      {
         var _loc9_:int = 0;
         var _loc6_:SoulBeadVo = null;
         var _loc8_:SoulStoneVo = null;
         var _loc3_:Class = null;
         var _loc5_:Object = null;
         var _loc4_:TakeSoulStone = null;
         var _loc7_:Array = [];
         if(param2.equipments && param2.equipments.soulStones)
         {
            _loc7_ = param2.equipments.soulStones;
         }
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc6_ = _loc7_[_loc9_];
            _loc8_ = Unify.vo(_loc6_.soulStoneId,"SoulStone.xml");
            _loc3_ = Class(TakeSoulStone);
            if(_loc8_.param)
            {
               try
               {
                  _loc5_ = JSON.parse(_loc8_.param);
               }
               catch(error:Error)
               {
                  throw new Error(_loc8_.param);
               }
               if(_loc5_["class"])
               {
                  _loc3_ = getDefinitionByName("models.vo.souls." + _loc5_["class"]) as Class;
               }
            }
            else
            {
               _loc5_ = {};
            }
            _loc4_ = new _loc3_(param1,_loc8_,_loc5_);
            this.add(_loc4_);
            _loc9_++;
         }
      }
      
      public function remove(param1:Number) : void
      {
         var _loc2_:int = 0;
         _loc2_ = this._s.length - 1;
         while(_loc2_ >= 0)
         {
            if(this._s[_loc2_].playerId == param1)
            {
               this._s.splice(_loc2_,1);
            }
            _loc2_--;
         }
      }
      
      public function add(param1:TakeSoulStone) : void
      {
         this._s.push(param1);
      }
      
      public function getByPlayerId(param1:Number) : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < this._s.length)
         {
            if(this._s[_loc3_].playerId == param1)
            {
               _loc2_.push(this._s[_loc3_]);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getHurtByPlayerId(param1:Number) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:Array = this.getByPlayerId(param1);
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_].param.type == "hurtAddBuff")
            {
               _loc3_.push(_loc2_[_loc4_]);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function gethuDunByPlayerId(param1:Number) : Number
      {
         var _loc4_:int = 0;
         var _loc2_:Array = this.getByPlayerId(param1);
         var _loc3_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_].param.type == "huDun")
            {
               _loc3_ += _loc2_[_loc4_].value;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function calhuDunByPlayerId(param1:Number, param2:Number) : Number
      {
         var _loc6_:int = 0;
         var _loc4_:TakeSoulStone = null;
         var _loc3_:Array = this.getByPlayerId(param1);
         var _loc5_:Number = param2;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc6_];
            if(_loc4_.param.type == "huDun")
            {
               _loc4_.value -= param2;
               _loc5_ -= param2;
               if(_loc4_.value >= 0)
               {
                  _loc5_ = 0;
                  break;
               }
               _loc5_ += Math.abs(_loc4_.value);
               _loc4_.value = 0;
               _loc4_.onValue0();
            }
            _loc6_++;
         }
         return _loc5_;
      }
   }
}

