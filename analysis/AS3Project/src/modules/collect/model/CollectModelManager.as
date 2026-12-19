package modules.collect.model
{
   import com.game.utils.Singleton;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.CollectVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   
   public class CollectModelManager extends Singleton
   {
      
      public function CollectModelManager()
      {
         super();
      }
      
      public static function getIns() : CollectModelManager
      {
         return Singleton.getIns(CollectModelManager);
      }
      
      public function get collectVos() : Vector.<CollectVo>
      {
         var _loc5_:int = 0;
         var _loc4_:CollectVo = null;
         var _loc2_:LevelConfigVO = null;
         var _loc1_:Vector.<CollectVo> = new Vector.<CollectVo>();
         var _loc3_:Vector.<CollectVo> = ItemVoManager.getIns().collectVos;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            _loc2_ = LevelModelManager.getIns().getLevelByID(_loc4_.prevId);
            if(_loc2_.passNum > 0)
            {
               _loc1_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function getCurrentPageVector(param1:Vector.<CollectVo>, param2:int, param3:int) : Vector.<CollectVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<CollectVo> = new Vector.<CollectVo>();
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_ = _loc5_ + param3 * param2;
            if(_loc4_ < param1.length)
            {
               _loc6_.push(param1[_loc4_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function getPowerItemVos() : Vector.<ItemVo>
      {
         var _loc4_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos;
         var _loc3_:Vector.<ItemVo> = new Vector.<ItemVo>();
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc4_];
            if(ItemVoManager.getIns().getPropPropType(_loc2_.id) == 65)
            {
               _loc3_.push(_loc2_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getColorByLabel(param1:String) : uint
      {
         var _loc2_:uint = 0;
         if(param1 == "风")
         {
            _loc2_ = 16763904;
         }
         else if(param1 == "雨")
         {
            _loc2_ = 13434624;
         }
         else if(param1 == "雷")
         {
            _loc2_ = 52479;
         }
         else if(param1 == "电")
         {
            _loc2_ = 16737996;
         }
         else if(param1 == "天气")
         {
            _loc2_ = 16777215;
         }
         else if(param1 == "空间")
         {
            _loc2_ = 52275;
         }
         else if(param1 == "时间")
         {
            _loc2_ = 16728064;
         }
         else if(param1 == "菩提")
         {
            _loc2_ = 6711039;
         }
         else if(param1 == "七叶")
         {
            _loc2_ = 13382604;
         }
         else if(param1 == "祇园")
         {
            _loc2_ = 16750848;
         }
         else if(param1 == "雷音")
         {
            _loc2_ = 16776960;
         }
         else if(param1 == "孤魂")
         {
            _loc2_ = 12105912;
         }
         else if(param1 == "罗浮")
         {
            _loc2_ = 2983192;
         }
         return _loc2_;
      }
   }
}

