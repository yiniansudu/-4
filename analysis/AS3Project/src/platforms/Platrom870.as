package platforms
{
   import com.game.utils.Singleton;
   import flash.external.ExternalInterface;
   
   public class Platrom870 extends Singleton
   {
      
      private var info:Object;
      
      private var type:String = "870Game";
      
      public function Platrom870()
      {
         super();
      }
      
      public static function getIns() : Platrom870
      {
         return Singleton.getIns(Platrom870);
      }
      
      public function get is870() : Boolean
      {
         if(info)
         {
            return info.indexOf(type) >= 0;
         }
         if(ExternalInterface.available)
         {
            info = ExternalInterface.call("eval","navigator.userAgent");
            if(info)
            {
               return info.indexOf(type) >= 0;
            }
         }
         return false;
      }
      
      public function jsCall(param1:String, param2:Object) : void
      {
         try
         {
            ExternalInterface.call("console.log","方法名:",param1,"参数:",param2);
            ExternalInterface.call(param1,param2);
         }
         catch(errObject:Error)
         {
            trace("log=" + param2);
         }
      }
      
      public function openModule(param1:String) : void
      {
         jsCall("setGameStatus",1);
         if(is870)
         {
            jsCall("setGameStatus",1);
         }
      }
      
      public function closeModule(param1:String) : void
      {
         jsCall("setGameStatus",0);
         if(is870)
         {
            jsCall("setGameStatus",0);
         }
      }
      
      public function changeSceneStatus(param1:Object) : void
      {
         jsCall("changeSceneStatus",param1);
         if(is870)
         {
            jsCall("changeSceneStatus",param1);
         }
      }
   }
}

