package modules.themeFight
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.proxys.RequestProxy;
   import modules.MediatorBasic;
   import modules.activity.controller.AgainFightCmd;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ThemeFightMediator extends MediatorBasic
   {
      
      private var _viewer:ThemeFightModule;
      
      private var proxy:RequestProxy = new RequestProxy();
      
      public function ThemeFightMediator(param1:String = null, param2:Object = null)
      {
         NAME = "ThemeFightMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as ThemeFightModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_shop").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lt").addEventListener("click",onSendMessage);
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
         _viewer.backFunction = backFunction;
         _viewer.visible = false;
         requestData();
      }
      
      private function requestData() : void
      {
         var gateway:Object = facade.retrieveProxy("LoginSocketProxy");
         if(gateway && gateway.connected)
         {
            proxy.sendMessage("scene.copyHandler.getDungeonThemeList",callBack);
            return;
         }
         // Offline random entry already starts a battle; no second list request.
         var ramzttz:Array = [2068,2069,2070,2071,2072,2073,2074,2075,2076,2077,2078,2079];
         var randomIndex:int = Math.floor(Math.random() * ramzttz.length);
         var randomYear:int = int(ramzttz[randomIndex]);
         LocalServerMethod.CreateBattle(randomYear);
         CreateComponent.createAutoWarnBar("欢迎来到随机主题挑战玩法，已进入随机一个副本...");
      }
      
      private function callBack(param1:Object) : void
      {
         var _loc2_:Object = Unify.vo(param1.id,"DungeonThemeList.xml");
         if(_loc2_)
         {
            _viewer.visible = true;
            _viewer.setData(_loc2_);
         }
         else
         {
            proxy.alert(0,"功能暂未开启");
            removeMySelf();
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:int = int(param1.copyId);
         var _loc3_:int = int(param1.YB);
         if(_loc3_ == 0)
         {
            facade.sendNotification("cmdCreateBattle",_loc2_);
            removeMySelf();
         }
         else
         {
            facade.sendNotification("AGAIN_FIGHT",{
               "copyId":_loc2_,
               "YB":_loc3_
            });
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_TIME_REPEAT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:* = param1.getName();
         if("UPDATE_TIME_REPEAT" === _loc2_)
         {
            _viewer.updateNum();
         }
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_shop":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_SHOP",13);
               break;
            case "btn_lt":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_BODYSTRONG");
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_shop").removeEventListener("click",onSendMessage);
         facade.removeCommand("AGAIN_FIGHT");
         _viewer.destroy();
         proxy = null;
         super.onRemove();
      }
   }
}

