package modules.chatPrivate.mvc.view
{
   import flash.utils.Dictionary;
   
   public class ChatPrivateBuilder
   {
      
      private static var _instance:ChatPrivateBuilder;
      
      private var content:Dictionary;
      
      public function ChatPrivateBuilder(param1:SingletonEnforcer)
      {
         super();
         content = new Dictionary();
      }
      
      public static function getIns() : ChatPrivateBuilder
      {
         if(_instance == null)
         {
            _instance = new ChatPrivateBuilder(new SingletonEnforcer());
         }
         return _instance;
      }
      
      public function createProduct(param1:String) : ChatPrivateProduct
      {
         var _loc2_:ChatPrivateProduct = null;
         if(content[param1] == null)
         {
            _loc2_ = new ChatPrivateProduct();
            content[param1] = _loc2_;
         }
         return content[param1];
      }
      
      public function getProduct(param1:String) : ChatPrivateProduct
      {
         var _loc2_:ChatPrivateProduct = content[param1] as ChatPrivateProduct;
         if(_loc2_)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function removeProduct(param1:String) : void
      {
         var _loc2_:ChatPrivateProduct = getProduct(param1);
         if(_loc2_)
         {
            _loc2_.dispose();
            delete content[param1];
         }
      }
      
      public function removeAll() : void
      {
         for(var _loc1_:String in ChatPrivateBuilder.getIns().list)
         {
            ChatPrivateBuilder.getIns().removeProduct(_loc1_);
         }
      }
      
      public function get list() : Dictionary
      {
         return content;
      }
   }
}

class SingletonEnforcer
{
   
   public function SingletonEnforcer()
   {
      super();
   }
}
