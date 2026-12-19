package modules.utils
{
   import com.game.utils.Singleton;
   import models.vo.module.TitleVo;
   import models.vo.players.ItemVo;
   
   public class ArrayManager extends Singleton
   {
      
      public function ArrayManager()
      {
         super();
      }
      
      public static function getIns() : ArrayManager
      {
         return Singleton.getIns(ArrayManager);
      }
      
      public function getCurrentPageItemVos(param1:Vector.<ItemVo>, param2:int, param3:int) : Vector.<ItemVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<ItemVo> = new Vector.<ItemVo>();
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
      
      public function getCurrentPageArray(param1:Array, param2:int, param3:int) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Array = [];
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
      
      public function getCurrentPageTitleVos(param1:Vector.<TitleVo>, param2:int, param3:int) : Vector.<TitleVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<TitleVo> = new Vector.<TitleVo>();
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
   }
}

