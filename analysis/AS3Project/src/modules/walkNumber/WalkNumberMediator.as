package modules.walkNumber
{
   import com.bit101.components.InputText;
   import com.bit101.components.PushButton;
   import flash.utils.setTimeout;
   import modules.BasicMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.walkNumber.model.WalkNumberProxy;
   import modules.walkNumber.view.WNMapMediator;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WalkNumberMediator extends BasicMediator
   {
      
      private var devLocal_viewer:WalkNumberModule;
      
      private var proxy:WalkNumberProxy;
      
      private var param:Object;
      
      public function WalkNumberMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as WalkNumberModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
         devLocal_viewer.visible = false;
         if(false)
         {
            setTimeout(addGm,2000);
         }
      }
      
      private function addGm() : void
      {
         var send:* = function(param1:*):void
         {
            var _loc2_:int = Number(txt.text);
            proxy.start({
               "gridKey":devLocal_viewer.gridKey,
               "gridValue":_loc2_
            });
         };
         var btn:PushButton = new PushButton(devLocal_viewer,300,5,"发送",send);
         var txt:InputText = new InputText(devLocal_viewer,400,5);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getInfo({"gridKey":devLocal_viewer.gridKey});
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new WalkNumberProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new WNMapMediator("WN_MAP_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         facade.sendNotification("OPEN_WN_MAP",devLocal_viewer.mapContainer);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var warnBar:WarnBar;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
         else if(btnName == "btn_start")
         {
            if(!Unify.checkItemBagNum(1))
            {
               return;
            }
            if(!Unify.itemIsEnough(143200006))
            {
               return;
            }
            devLocal_viewer.addCover(5);
            proxy.start({"gridKey":devLocal_viewer.gridKey});
         }
         else if(btnName == "btn_get")
         {
            proxy.getItem({});
         }
         else if(btnName == "btn_removeCd")
         {
            warnBar = CreateComponent.createWarnBar("你确定花费10点券消除等待时间？");
            warnBar.newAddEventListener("sure",(function():*
            {
               var onWarn:Function;
               return onWarn = function(param1:MoonEvent):void
               {
                  proxy.removeCd({});
               };
            })());
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_WALK_DATA");
         nameList.push("UPDATE_GET_SAIZI");
         nameList.push("START_GO");
         nameList.push("SHOW_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "UPDATE_WALK_DATA":
               devLocal_viewer.setData();
               devLocal_viewer.visible = true;
               break;
            case "UPDATE_GET_SAIZI":
               devLocal_viewer.setTimeData(_loc2_);
               break;
            case "START_GO":
               devLocal_viewer.startGo(_loc2_);
               break;
            case "SHOW_REWARD":
               devLocal_viewer.removeCover();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("WalkNumberProxy");
         facade.removeMediator("WN_MAP_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

