package modules.bless.model
{
   import com.game.utils.Singleton;
   import models.vo.module.BlessVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   
   public class BlessModelManager extends Singleton
   {
      
      public var propId:int;
      
      public var propVo:PropVo;
      
      private var names:Array = ["","玄武","白虎","青龙","朱雀"];
      
      public function BlessModelManager()
      {
         super();
      }
      
      public static function getIns() : BlessModelManager
      {
         return Singleton.getIns(BlessModelManager);
      }
      
      public function getBlessVoById(param1:int) : BlessVo
      {
         var _loc4_:int = 0;
         var _loc3_:BlessVo = null;
         var _loc2_:Vector.<BlessVo> = ItemVoManager.getIns().blessVos;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function get blessVo() : BlessVo
      {
         return getBlessVoById(propId);
      }
      
      public function updatePropId() : void
      {
         propId += 100000;
      }
      
      public function getName() : String
      {
         return names[propVo.rewardId];
      }
   }
}

