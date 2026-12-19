package platforms
{
   import devlocal.OnlyLocal;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Singleton;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.net.navigateToURL;
   import modules.utils.CreateComponent;
   
   public class PlatformModelManager extends Singleton
   {
      
      public static const GameID:String = "100036512";
      
      public static var IsInstance:Boolean;
      
      public static var LOGIN_SUCCESS:String = "LOGIN_SUCCESS";
      
      public static var LOGOUT_SUCCESS:String = "LOGOUT_SUCCESS";
      
      public static var air:Boolean;
      
      private var _useobj:Object;
      
      private var _token:String;
      
      private var _stage:Stage;
      
      private var _authed:Boolean;
      
      public function PlatformModelManager()
      {
         PlatformModelManager.IsInstance = true;
         super();
      }
      
      public static function getIns() : PlatformModelManager
      {
         return Singleton.getIns(PlatformModelManager);
      }
      
      public static function openUrl(param1:String) : void
      {
         ExternalInterface.call("openUrl",param1);
      }
      
      public static function openPay(param1:String) : void
      {
         ExternalInterface.call("openPay",param1);
      }
      
      public static function goBack() : void
      {
         ExternalInterface.call("goBack");
      }
      
      public function setStage(param1:Stage) : void
      {
         _stage = param1;
      }
      
      public function Login() : void
      {
         ExternalInterface.call("UniLogin.showPopupLogin","","",true);
      }
      
      public function Logout() : void
      {
         ExternalInterface.call("UniLogin.logout");
      }
      
      public function GetUseObj() : Object
      {
         if(!_useobj)
         {
            _useobj = {
               "uid":GetUId(),
               "name":GetUname(),
               "nickName":this.GetNickName()
            };
         }
         return _useobj;
      }
      
      public function OnLogin() : void
      {
         SimpleTextLog.getIns().log("OnLogin()","this._authed=" + this._authed);
         this.GetUseObj();
         if(this._authed)
         {
            SimpleTextLog.getIns().log("11111已登录");
            _stage.dispatchEvent(new Event(PlatformModelManager.LOGIN_SUCCESS));
         }
         else
         {
            this.Auth();
         }
      }
      
      public function OnLogout() : void
      {
         _useobj = null;
         this._authed = false;
         _stage.dispatchEvent(new Event(PlatformModelManager.LOGOUT_SUCCESS));
      }
      
      public function HasLogin() : Boolean
      {
         var _loc1_:Number = GetUId();
         return isNaN(_loc1_) == false;
      }
      
      public function HasAuth() : Boolean
      {
         return this._authed;
      }
      
      public function Auth() : void
      {
         SimpleTextLog.getIns().log("Auth");
         var _loc4_:String = "https://save.api.4399.com/?ac=user_auth";
         var _loc3_:URLRequest = OnlyLocal.request(_loc4_);
         var _loc2_:URLVariables = new URLVariables();
         _loc2_.gameId = "100036512";
         _loc2_.userId = this.GetUseObj().uid;
         _loc2_.userName = this.GetUseObj().name;
         _loc3_.method = "POST";
         _loc3_.data = _loc2_;
         var _loc1_:URLLoader = new URLLoader();
         _loc1_.load(_loc3_);
         _loc1_.addEventListener("complete",completeHandler);
         _loc1_.addEventListener("ioError",onError);
      }
      
      private function onError(param1:Event) : void
      {
         SimpleTextLog.getIns().log("Auth ioerror");
      }
      
      protected function completeHandler(param1:Event) : void
      {
         var _loc2_:String = String((param1.currentTarget as URLLoader).data);
         if(_loc2_.indexOf("Error: ") == 0)
         {
            this.createErrUI();
            return;
         }
         SimpleTextLog.getIns().log("completeHandler 平台的token:" + _loc2_);
         this._token = _loc2_;
         if(this.GetUseObj())
         {
            this._useobj.token = _loc2_;
            _stage.dispatchEvent(new Event(PlatformModelManager.LOGIN_SUCCESS));
            this._authed = true;
         }
      }
      
      private function createErrUI() : void
      {
         CreateComponent.createErrAuthUI(PlatformModelManager.getIns().Logout);
      }
      
      public function GetUId() : Number
      {
         if(!ExternalInterface.available)
         {
            return NaN;
         }
         return Number(ExternalInterface.call("UniLogin.getUid"));
      }
      
      public function GetUname() : String
      {
         return ExternalInterface.call("UniLogin.getUname");
      }
      
      public function GetNickName() : String
      {
         return ExternalInterface.call("UniLogin.getDisplayNameText");
      }
      
      public function PayMoney() : void
      {
         var _loc1_:Object = null;
         if(PlatformModelManager.air)
         {
            _loc1_ = {
               "index":4,
               "username":GetUname(),
               "role":GetNickName()
            };
            PlatformModelManager.openPay(JSON.stringify(_loc1_));
            return;
         }
         var _loc2_:String = "http://save.api.4399.com/exchange/v2/flash/Pay?";
         _loc2_ += "gameid=100036512";
         _loc2_ += "&userid=" + GetUseObj().uid;
         _loc2_ += "&username=" + GetUseObj().name;
         _loc2_ += "&money=10";
         OnlyLocal.offline(OnlyLocal.request(_loc2_),"_blank");
      }
   }
}

