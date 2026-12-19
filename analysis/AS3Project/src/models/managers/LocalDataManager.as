package models.managers
{
   import com.game.utils.Singleton;
   import devlocal.SessionStore;
   
   public class LocalDataManager extends Singleton
   {
      
      private var so:SessionStore;
      
      private var dataName:String;
      
      public function LocalDataManager()
      {
         super();
      }
      
      public static function getIns() : LocalDataManager
      {
         return Singleton.getIns(LocalDataManager);
      }
      
      public function initData(param1:String) : void
      {
         this.dataName = param1;
         so = SessionStore.getLocal(param1);
      }
      
      public function writeData(param1:String, param2:Object) : void
      {
         so.data[param1] = param2;
         so.flush();
      }
      
      public function get readData() : Object
      {
         return so.data;
      }
      
      public function removeData(param1:String) : void
      {
         delete so.data[param1];
         so.flush();
      }
      
      public function clear() : void
      {
         so.clear();
         so.flush();
      }
      
      public function getDataName() : String
      {
         return dataName;
      }
      
      public function saveData(param1:String, param2:String, param3:Object) : void
      {
         initData(param1);
         writeData(param2,param3);
      }
      
      public function getData(param1:String) : Object
      {
         initData(param1);
         return readData;
      }
      
      public function clearData(param1:String, param2:String) : void
      {
         initData(param1);
         removeData(param2);
      }
   }
}

