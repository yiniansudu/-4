package models.vo.module
{
   import com.game.utils.VoBasic;
   import models.configs.CommonConfig;
   import modules.magicweapon.model.MagicModelManager;
   import modules.utils.Unify;
   
   public class MagicweaponVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var itemType:String;
      
      public var isMagicweapon:int;
      
      public var quality:int;
      
      public var hpMax:String;
      
      public var mpMax:String;
      
      public var atk:String;
      
      public var phyDef:String;
      
      public var magRes:String;
      
      public var reduceMagDef:String;
      
      public var hit:String;
      
      public var dodge:String;
      
      public var critical:String;
      
      public var toughness:String;
      
      public var lucky:String;
      
      public var guardian:String;
      
      public var reHP:String;
      
      public var reMP:String;
      
      public var hpMaxAdd:String;
      
      public var mpMaxAdd:String;
      
      public var atkAdd:String;
      
      public var phyDefAdd:String;
      
      public var magResAdd:String;
      
      public var reduceMagDefAdd:String;
      
      public var hitAdd:String;
      
      public var dodgeAdd:String;
      
      public var criticalAdd:String;
      
      public var toughnessAdd:String;
      
      public var luckyAdd:String;
      
      public var guardianAdd:String;
      
      public var reHPAdd:String;
      
      public var reMPAdd:String;
      
      public var suckBlood:String;
      
      public var suckBloodAdd:String;
      
      public var backLash:String;
      
      public var backLashAdd:String;
      
      public var growthRate:String;
      
      public var fiveElements:String;
      
      public var effect1:int;
      
      public var effect2:int;
      
      public var effect3:int;
      
      public var effect4:int;
      
      public var effect5:int;
      
      public var describe:String;
      
      public var price:int;
      
      public var resourceId:int;
      
      public var part:String;
      
      public var classType:String;
      
      public var xMove:String;
      
      public var fatigueMax:String;
      
      public var reFatigue:String;
      
      public var param:String;
      
      public var param2:Object;
      
      public function MagicweaponVo()
      {
         super();
      }
      
      public function get clone() : MagicweaponVo
      {
         var _loc1_:MagicweaponVo = new MagicweaponVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
      
      public function getFenJieSpirit(param1:int) : int
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:MagicweaponLevVo = MagicModelManager.getIns().getMagicweaponLevVo(id);
         if(_loc6_.prevMagicweaponId != "-1")
         {
            _loc2_ = _loc6_.prevMagicweaponId.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc6_ = MagicModelManager.getIns().getMagicweaponLevVo(_loc2_[_loc5_]);
               _loc4_ = 0;
               while(_loc4_ < 10)
               {
                  _loc3_ += _loc6_.getConsumeSprite(_loc4_);
                  _loc4_++;
               }
               _loc5_++;
            }
         }
         _loc6_ = MagicModelManager.getIns().getMagicweaponLevVo(id);
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_ += _loc6_.getConsumeSprite(_loc4_);
            _loc4_++;
         }
         _loc3_ += price;
         return int(_loc3_ * CommonConfig.magicweaponDiscount);
      }
      
      public function get fiveElement() : int
      {
         var _loc2_:int = 0;
         var _loc1_:MagicweaponEmentsVo = Unify.vo(quality,"MagicweaponEments.xml");
         if(_loc1_.elements1 > 0)
         {
            _loc2_++;
         }
         if(_loc1_.elements2 > 0)
         {
            _loc2_++;
         }
         if(_loc1_.elements3 > 0)
         {
            _loc2_++;
         }
         if(_loc1_.elements4 > 0)
         {
            _loc2_++;
         }
         if(_loc1_.elements5 > 0)
         {
            _loc2_++;
         }
         return _loc2_;
      }
   }
}

