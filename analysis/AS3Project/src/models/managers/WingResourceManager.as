package models.managers
{
   import com.game.net.AssetsURL;
   import com.game.utils.Singleton;
   import models.vo.ResourceVO;
   import viewers.entitys.man.parts.WingEntity;
   
   public class WingResourceManager extends Singleton
   {
      
      public function WingResourceManager()
      {
         super();
      }
      
      public static function getIns() : WingResourceManager
      {
         return Singleton.getIns(WingResourceManager);
      }
      
      public function getWing(param1:int, param2:int) : WingEntity
      {
         var _loc4_:ResourceVO = ResourceManager.getIns().getResourcesByID(param1);
         var _loc3_:WingEntity = new WingEntity();
         _loc3_.setResUrl(AssetsURL.getAssetsUrl("wing/" + _loc4_.battle),param2,_loc4_.wingChangeByRole);
         return _loc3_;
      }
   }
}

