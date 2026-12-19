package models
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Singleton;
   
   public class TestUserManager extends Singleton
   {
      
      public static var IsAPI:Boolean;
      
      private var _uids:Vector.<Number> = new Vector.<Number>();
      
      public function TestUserManager()
      {
         super();
      }
      
      public static function getIns() : TestUserManager
      {
         return Singleton.getIns(TestUserManager);
      }
      
      public function add(param1:Number) : void
      {
         SimpleTextLog.getIns().log("add=" + param1);
         _uids.push(param1);
      }
      
      public function isTestUser(param1:Number) : Boolean
      {
         SimpleTextLog.getIns().log("isTestUser=" + (_uids.indexOf(param1) > -1));
         return _uids.indexOf(param1) > -1;
      }
   }
}

