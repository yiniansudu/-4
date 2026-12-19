package modules.magicweapon.model
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.managers.UserModelManager;
   import models.vo.module.MagicweaponLevVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class MagicModelManager extends Singleton
   {
      
      public var magicweaponLevVos:Vector.<MagicweaponLevVo> = new Vector.<MagicweaponLevVo>();
      
      private var magicweaponLevDic:Dictionary;
      
      public function MagicModelManager()
      {
         super();
      }
      
      public static function getIns() : MagicModelManager
      {
         return Singleton.getIns(MagicModelManager);
      }
      
      public function getMagicweaponLevVo(param1:int) : MagicweaponLevVo
      {
         var _loc3_:MagicweaponLevVo = null;
         var _loc2_:int = 0;
         if(magicweaponLevDic == null)
         {
            magicweaponLevDic = new Dictionary();
            _loc2_ = 0;
            while(_loc2_ < magicweaponLevVos.length)
            {
               _loc3_ = magicweaponLevVos[_loc2_];
               if(magicweaponLevDic[_loc3_.id] == null)
               {
                  magicweaponLevDic[_loc3_.id] = _loc3_;
               }
               _loc2_++;
            }
            magicweaponLevVos.length = 0;
            magicweaponLevVos = null;
         }
         return magicweaponLevDic[param1];
      }
      
      public function evolveItemNumById(param1:int) : Boolean
      {
         var _loc3_:MagicweaponLevVo = getMagicweaponLevVo(param1);
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc3_.evolvePropId);
         if(_loc2_)
         {
            if(_loc2_.count >= _loc3_.evolvePropNum)
            {
               return true;
            }
         }
         return false;
      }
      
      public function updateLucky(param1:int) : void
      {
         var _loc2_:int = param1 - Unify.currPlayer.amuletLuckyReset;
         if(_loc2_ > 0)
         {
            Unify.alert(0,"法宝强运值+" + _loc2_);
         }
         Unify.currPlayer.amuletLuckyReset = param1;
      }
   }
}

