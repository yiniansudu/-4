package modules.cloudLadder
{
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.cloudLadder.model.CLDataVo;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.cloudLadder.view.CLRewardMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CloudLadderMediator extends BasicMediator
   {
      
      private var devLocal_viewer:CloudLadderModule;
      
      private var proxy:CloudLadderProxy;
      
      public function CloudLadderMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as CloudLadderModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
         devLocal_viewer.newAddEventListener("update",onSendMessage);
         devLocal_viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:CLDataVo = null;
         var _loc2_:Object = null;
         if(param1.type == "change")
         {
            proxy.startTicket({
               "type":1,
               "point":param1.data
            });
         }
         else
         {
            devLocal_viewer.removeCover();
            _loc3_ = param1.data as CLDataVo;
            if(_loc3_.give.length > 0)
            {
               _loc2_ = {"items":_loc3_.give};
               facade.sendNotification("CMD_GET_REWARD",_loc2_);
            }
            else if(_loc3_.event == 1)
            {
               devLocal_viewer.alert(440);
               devLocal_viewer.updateFree();
            }
            else if(_loc3_.event == 2)
            {
               devLocal_viewer.addCover();
               devLocal_viewer.initNextData();
               devLocal_viewer.alert(0,ItemVoManager.getIns().getTipReplace(441,devLocal_viewer.vo.point));
            }
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CloudLadderProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new CLRewardMediator("CLREWARD_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CLSTART");
         nameList.push("CLOSE_SHOW_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLSTART":
               devLocal_viewer.startHandler(param1.getBody());
               devLocal_viewer.addCover();
               break;
            case "CLOSE_SHOW_ITEM":
               devLocal_viewer.initNextData();
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:String = String(param1.data);
         switch(_loc2_)
         {
            case "btn1":
               if(devLocal_viewer.remain > 0 || devLocal_viewer.isFree)
               {
                  proxy.start({});
               }
               else
               {
                  proxy.startTicket({"type":0});
               }
               break;
            case "btn2":
               devLocal_viewer.openDiceView();
               break;
            case "btn_close":
               this.removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CloudLadderProxy");
         facade.removeMediator("CLREWARD_MEDIATOR");
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","cloudLadder");
         super.onRemove();
      }
   }
}

