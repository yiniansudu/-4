package modules.bodyStrong.model
{
   import com.game.utils.Singleton;
   import models.vo.module.BodyLevVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class BodyStrongModelManager extends Singleton
   {
      
      private var _body:Object;
      
      private var _curr:Object;
      
      public function BodyStrongModelManager()
      {
         super();
      }
      
      public static function getIns() : BodyStrongModelManager
      {
         return Singleton.getIns(BodyStrongModelManager);
      }
      
      public function initData(param1:Object) : void
      {
         _body = param1;
         _curr = _body.p1;
      }
      
      public function setP1P2(param1:int) : void
      {
         if(_body)
         {
            if(param1 == 1)
            {
               _curr = _body.p1;
            }
            else
            {
               _curr = _body.p2;
            }
         }
      }
      
      public function get curr() : Object
      {
         return _curr;
      }
      
      public function updateBody(param1:Object, param2:int = 1) : void
      {
         _curr = param1;
         _body["p" + param2] = param1;
      }
      
      public function get body() : Object
      {
         return _body;
      }
      
      public function clear() : void
      {
         _body = null;
         _curr = null;
      }
      
      public function get hasRed() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = ItemVoManager.getIns().bodyLevVos;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(getRedPoint(_loc1_[_loc2_].id))
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function getRedPoint(param1:int) : Boolean
      {
         var _loc4_:BodyLevVo = ItemVoManager.getIns().getBodyLevId(param1);
         var _loc5_:Object = _body.p1;
         var _loc3_:int = 0;
         if(_loc5_[_loc4_.id])
         {
            _loc3_ = int(_loc5_[_loc4_.id].level);
         }
         var _loc2_:Array = _loc4_.attributV.split(";");
         if(_loc3_ < _loc2_.length)
         {
            return Unify.getItemNumById(_loc4_.propId) >= _loc4_.propNum;
         }
         return false;
      }
   }
}

