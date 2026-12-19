package modules.swordYi.utils
{
   import models.vo.module.SwordYiVo;
   import models.vo.module.SwordYiZhuanJingVo;
   import modules.utils.Unify;
   
   public class SwordYiConst
   {
      
      public static const SY_RESET:String = "SY_RESET";
      
      public static const OPEN_SY_RESET:String = "OPEN_SY_RESET";
      
      public static const UPDATE_SWORD:String = "UPDATE_SWORD";
      
      public function SwordYiConst()
      {
         super();
      }
      
      public static function getZhuanJingVo() : SwordYiZhuanJingVo
      {
         var _loc1_:SwordYiZhuanJingVo = Unify.vo(1,"SwordYiZhuanJing.xml");
         if(_loc1_ == null)
         {
            _loc1_ = new SwordYiZhuanJingVo();
            _loc1_.id = 1;
            _loc1_.hpMax = "4555;5694";
            _loc1_.phyDef = "133;190";
            _loc1_.mpMax = "804;1073";
            _loc1_.atk = "398;569";
            _loc1_.open = "hpMax,phyDef;mpMax;atk";
            _loc1_.luckyNum = 1300;
            _loc1_.swordYiZhuanJingReset = "185300003;5";
            _loc1_.swordYiZhuanJingSuperReset = "185300004;1,2,3,4";
         }
         return _loc1_;
      }
      
      public static function getSwordYiVo(param1:int) : SwordYiVo
      {
         var _loc2_:SwordYiVo = Unify.vo(param1,"SwordYi.xml");
         var _loc3_:Array = null;
         var _loc4_:Array = [[132,13,0.01,0.01,0.01,1,0.01,0.01],[236,23,0.01,0.01,0.01,1,0.01,0.01],[436,43,0.02,0.02,0.02,2,0.02,0.02],[696,69,0.02,0.02,0.02,2,0.02,0.02],[1016,101,0.03,0.03,0.03,3,0.03,0.03],[1396,139,0.03,0.03,0.03,3,0.03,0.03],[1836,183,0.04,0.04,0.04,4,0.04,0.04],[2336,233,0.04,0.04,0.04,4,0.04,0.04],[2896,289,0.05,0.05,0.05,5,0.05,0.05],[3796,379,0.05,0.05,0.05,5,0.05,0.05]];
         if(_loc2_ == null)
         {
            _loc3_ = _loc4_[param1 - 1];
            _loc2_ = new SwordYiVo();
            _loc2_.id = param1;
            _loc2_.hpMax = _loc3_[0];
            _loc2_.atk = _loc3_[1];
            _loc2_.hit = _loc3_[2];
            _loc2_.dodge = _loc3_[3];
            _loc2_.critical = _loc3_[4];
            _loc2_.lucky = _loc3_[5];
            _loc2_.magRes = _loc3_[6];
            _loc2_.toughness = _loc3_[7];
         }
         return _loc2_;
      }
   }
}

