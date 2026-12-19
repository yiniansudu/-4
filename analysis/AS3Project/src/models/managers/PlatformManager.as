package models.managers
{
   import devlocal.OnlyLocal;
   import com.adobe.crypto.MD5;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Singleton;
   import flash.display.Stage;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import models.GameData;
   import models.TestUserManager;
   import models.net.SelServerSocketProxy;
   import models.vo.RequestVO;
   import modules.ApplicationFacade;
   import modules.union.model.UnionDataVo;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import platforms.PlatformModelManager;
   import unit4399.events.SaveEvent;
   
   public class PlatformManager extends Singleton
   {
      
      public static var serviceHold:* = null;
      
      private var _stage:Stage;
      
      private var _gameObj:Object;
      
      private var url:String = "https://save.api.4399.com/?ac=user_auth";
      
      private var request:URLRequest;
      
      private var urlLoader:URLLoader;
      
      public var response:Object;
      
      public function PlatformManager()
      {
         super();
      }
      
      public static function getIns() : PlatformManager
      {
         return Singleton.getIns(PlatformManager);
      }
      
      public function setStage(param1:Stage) : void
      {
         SimpleTextLog.getIns().log("setStage",param1);
         _stage = param1;
         _stage.addEventListener("saveuserdata",onHandler);
         _stage.addEventListener("logreturn",onHandler);
         _stage.addEventListener("userLoginOut",onUserLogOutHandler);
         _stage.addEventListener(PlatformModelManager.LOGIN_SUCCESS,this.loginSuccess);
         _stage.addEventListener(PlatformModelManager.LOGOUT_SUCCESS,this.logoutSuccess);
      }
      
      private function onHandler(param1:SaveEvent) : void
      {
         switch(param1.type)
         {
            case "logreturn":
               GameData.isLogin = true;
               setGameData(param1.ret);
               break;
            case "saveuserdata":
               if(param1.data)
               {
                  SimpleTextLog.getIns().log("存档成功");
               }
         }
      }
      
      private function onUserLogOutHandler(param1:Event) : void
      {
         _gameObj = null;
         GameData.isLogin = false;
         GameData.isActivate = -1;
         ApplicationFacade.getInstance().sendNotification("cmdCloseServer");
         CreateComponent.closeAutoWarnBar();
         ModuleManager.getIns().removeAll();
      }
      
      private function setGameData(param1:Object) : void
      {
         if(_gameObj == null)
         {
            _gameObj = param1;
            _gameObj.gameId = 100036512;
            SimpleTextLog.getIns().log("gameId=" + _gameObj.gameId);
            SimpleTextLog.getIns().log("uid=" + _gameObj.uid);
            SimpleTextLog.getIns().log("name=" + _gameObj.name);
            SimpleTextLog.getIns().log("nickName2=" + _gameObj.nickName);
            GameData.uid = param1.uid;
            if(TestUserManager.IsAPI)
            {
               if(TestUserManager.getIns().isTestUser(GameData.uid))
               {
                  ApplicationFacade.getInstance().registerProxy(new SelServerSocketProxy());
               }
               else
               {
                  CreateComponent.createAutoWarnBar("非测试人员，谢绝入内！");
               }
            }
            else
            {
               ApplicationFacade.getInstance().registerProxy(new SelServerSocketProxy());
            }
         }
      }
      
      public function resetToke() : void
      {
         if(PlatformModelManager.IsInstance)
         {
            if(GameData.isReconnection == false)
            {
               ApplicationFacade.getInstance().sendNotification("cmdLoginServer",response);
            }
            return;
         }
         request = OnlyLocal.request(url);
         request.method = "POST";
         var _loc1_:URLVariables = new URLVariables();
         _loc1_.gameId = _gameObj.gameId;
         _loc1_.userId = _gameObj.uid;
         _loc1_.userName = _gameObj.name;
         request.data = _loc1_;
         urlLoader = new URLLoader();
         urlLoader.load(request);
         urlLoader.addEventListener("complete",completeHandler);
         urlLoader.addEventListener("ioError",onError);
      }
      
      private function onError(param1:Event) : void
      {
         SimpleTextLog.getIns().log("取平台的token出错了");
      }
      
      protected function completeHandler(param1:Event) : void
      {
         var _loc2_:String = String((param1.currentTarget as URLLoader).data);
         SimpleTextLog.getIns().log("接受数据来自平台的token:" + _loc2_);
         GameData.token = _loc2_;
         if(GameData.isReconnection == false)
         {
            ApplicationFacade.getInstance().sendNotification("cmdLoginServer",response);
         }
      }
      
      public function login() : void
      {
         var _loc1_:Boolean = false;
         if(PlatformModelManager.IsInstance)
         {
            _loc1_ = PlatformModelManager.getIns().HasLogin();
            SimpleTextLog.getIns().log("login:",_loc1_);
            if(!_loc1_)
            {
               PlatformModelManager.getIns().Login();
            }
            else
            {
               PlatformModelManager.getIns().OnLogin();
            }
            return;
         }
         if(serviceHold)
         {
            if(serviceHold.isLog == null)
            {
               serviceHold.showLogPanel();
            }
            else
            {
               setGameData(serviceHold.isLog);
            }
         }
         else
         {
            ApplicationFacade.getInstance().registerProxy(new SelServerSocketProxy());
         }
      }
      
      private function loginSuccess(param1:Object) : void
      {
         trace(this,"loginSuccess");
         _gameObj = null;
         this.setGameData(PlatformModelManager.getIns().GetUseObj());
         GameData.token = PlatformModelManager.getIns().GetUseObj().token;
         GameData.isLogin = true;
      }
      
      private function logoutSuccess(param1:Object) : void
      {
         trace(this,"logoutSuccess");
         _gameObj = null;
         GameData.token = null;
         this.onUserLogOutHandler(null);
      }
      
      public function logout() : void
      {
         if(PlatformModelManager.IsInstance)
         {
            PlatformModelManager.getIns().Logout();
         }
         if(serviceHold)
         {
            serviceHold.userLogOut();
         }
      }
      
      public function goTopUp() : void
      {
         var _loc1_:PayMoneyVar = null;
         if(PlatformModelManager.IsInstance)
         {
            PlatformModelManager.getIns().PayMoney();
            return;
         }
         if(PlatformManager.serviceHold)
         {
            _loc1_ = PayMoneyVar.getInstance();
            _loc1_.money = 10;
            PlatformManager.serviceHold.payMoney_As3(_loc1_);
            return;
         }
      }
      
      public function get data() : Object
      {
         return _gameObj;
      }
      
      public function requestMedal(param1:Boolean) : void
      {
         var isAdd:Boolean = param1;
         var vo:RequestVO = new RequestVO("scene.playerSecondHandler.getCurDateTime",{},(function():*
         {
            var backServerTime:Function;
            return backServerTime = function(param1:Object):void
            {
               var uid:String;
               var time:int;
               var app_id:int;
               var action:String;
               var honor_id:int;
               var uri:String;
               var key:String;
               var encryptString:String;
               var token:String;
               var urlV:URLVariables;
               var data:Object = param1;
               GameData.time = data.time;
               uid = GameData.uid + "";
               time = data.time / 1000;
               app_id = 31;
               action = isAdd == true ? "add" : "delete";
               if(action == "add")
               {
                  honor_id = UnionModelManager.getIns().unionData.getAddMedalId();
               }
               else
               {
                  honor_id = UnionDataVo.getRemoveMedalId();
               }
               if(honor_id == 0)
               {
                  return;
               }
               uri = "/fapi/honor-set";
               key = "b37c4bfe30f1cdcac007054ed63b88dc";
               encryptString = action + "||" + app_id + "||" + honor_id + "||" + time + "||" + uid + "||" + uri + "||" + key;
               token = MD5.hash(encryptString);
               request = OnlyLocal.request("https://my.4399.com/fapi/honor-set");
               request.method = "POST";
               urlV = new URLVariables();
               urlV.uid = uid;
               urlV.honor_id = honor_id;
               urlV.action = action;
               urlV.time = time;
               urlV.app_id = app_id;
               urlV.token = token;
               request.data = urlV;
               urlLoader = new URLLoader();
               urlLoader.load(request);
               urlLoader.addEventListener("securityError",(function():*
               {
                  var onError:Function;
                  return onError = function(param1:SecurityErrorEvent):void
                  {
                  };
               })());
               urlLoader.addEventListener("error",(function():*
               {
                  var onError:Function;
                  return onError = function(param1:ErrorEvent):void
                  {
                  };
               })());
            };
         })());
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",vo);
      }
   }
}

