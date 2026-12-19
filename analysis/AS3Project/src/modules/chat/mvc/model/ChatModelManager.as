package modules.chat.mvc.model
{
   import flash.utils.Dictionary;
   
   public class ChatModelManager
   {
      
      private static var instance:ChatModelManager;
      
      public static const TOTAL:int = 50;
      
      public static const TEAM:String = "team";
      
      public static const ALL:String = "all";
      
      private var data:Dictionary = new Dictionary();
      
      public var addHeight:int = 80;
      
      public var isTeamChat:Boolean;
      
      public var roomId:String = "";
      
      public function ChatModelManager()
      {
         super();
      }
      
      public static function getIns() : ChatModelManager
      {
         if(instance == null)
         {
            instance = new ChatModelManager();
         }
         return instance;
      }
      
      public function push(param1:String, param2:Object) : void
      {
         if(data[param1] == null)
         {
            data[param1] = [];
         }
         if(data[param1].length <= 50)
         {
            data[param1].push(param2);
         }
      }
      
      public function shift(param1:String) : void
      {
         while(data[param1].length > 20)
         {
            data[param1].shift();
         }
      }
      
      public function getDataByType(param1:String) : Array
      {
         return data[param1];
      }
      
      public function clear() : void
      {
         data = null;
         data = new Dictionary();
      }
   }
}

