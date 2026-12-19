package models.managers
{
   import com.game.utils.Singleton;
   import models.vo.module.VIPIconVo;
   import models.vo.module.VIPVo;
   import models.vo.module.VipInfoVo;
   import modules.utils.Unify;
   
   public class VipModelManager extends Singleton
   {
      
      public static const VIPMAX:int = 8;
      
      public var vipVos:Vector.<VIPVo>;
      
      public var vipIconVos:Vector.<VIPIconVo>;
      
      public var vipGiftList:Array;
      
      private var _vipVo:VIPVo;
      
      private var _vipExp:int;
      
      private var _vipInfoVo:VipInfoVo;
      
      public function VipModelManager()
      {
         super();
      }
      
      public static function getIns() : VipModelManager
      {
         return Singleton.getIns(VipModelManager);
      }
      
      public function getVIPVoById(param1:int) : VIPVo
      {
         var _loc3_:int = 0;
         var _loc2_:VIPVo = null;
         _loc3_ = 0;
         while(_loc3_ < vipVos.length)
         {
            _loc2_ = vipVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getVIPIconVoById(param1:int) : VIPIconVo
      {
         var _loc3_:int = 0;
         var _loc2_:VIPIconVo = null;
         _loc3_ = 0;
         while(_loc3_ < vipIconVos.length)
         {
            _loc2_ = vipIconVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function setVipData(param1:int, param2:int) : void
      {
         if(param1 >= vipVos.length)
         {
            param1 = vipVos.length - 1;
         }
         _vipVo = vipVos[param1];
         _vipExp = param2;
      }
      
      public function setVipInfoData(param1:Object) : void
      {
         vipGiftList = [];
         if(param1 == null)
         {
            return;
         }
      }
      
      public function setVipInfoDataByNew(param1:Object) : void
      {
         _vipInfoVo = new VipInfoVo();
         _vipInfoVo.buildFromObject(param1);
      }
      
      public function get vipVo() : VIPVo
      {
         return _vipVo;
      }
      
      public function get vipExp() : int
      {
         return _vipExp;
      }
      
      public function get vipInfoVo() : VipInfoVo
      {
         return _vipInfoVo;
      }
      
      public function get resurrectionNum() : int
      {
         return vipVo.resurrectionNum - RecordNewManager.getIns().resurgenceNum;
      }
      
      public function get canGetReward() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc1_:int = vipVo.id;
         Unify.arraySortByParam(vipGiftList,"vipLevel");
         _loc4_ = 0;
         while(_loc4_ < vipGiftList.length)
         {
            _loc3_ = vipGiftList[_loc4_];
            if(_loc3_ && _loc3_.vipLevel == _loc4_ + 1)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         if(_loc2_ < _loc1_)
         {
            return true;
         }
         if(_loc1_ >= 1)
         {
            return !EveryWeekManager.getIns().vipDailyReward;
         }
         return false;
      }
      
      public function vipRewardCanGet(param1:*) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         if(_vipVo.id >= param1)
         {
            _loc2_ = param1 == _vipVo.id && !EveryWeekManager.getIns().vipDailyReward;
            _loc4_ = 0;
            while(_loc4_ < vipGiftList.length)
            {
               _loc3_ = vipGiftList[_loc4_];
               if(_loc3_.vipLevel == param1)
               {
                  if(_loc2_)
                  {
                     return true;
                  }
                  return false;
               }
               _loc4_++;
            }
            return true;
         }
         return false;
      }
      
      public function get vipLevel() : int
      {
         return _vipVo == null ? 0 : _vipVo.id;
      }
      
      public function getNextRemainByLevel(param1:int) : int
      {
         var _loc2_:int = 0;
         if(vipLevel < 8)
         {
            _loc2_ = getVIPVoById(param1 - 1).vipExp - vipExp;
         }
         return _loc2_;
      }
      
      public function get nextRemain() : int
      {
         var _loc1_:int = 0;
         if(vipLevel < 8)
         {
            _loc1_ = getVIPVoById(vipLevel).vipExp - vipExp;
         }
         return _loc1_;
      }
   }
}

