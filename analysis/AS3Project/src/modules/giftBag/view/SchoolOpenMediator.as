package modules.giftBag.view
{
   import flash.display.Sprite;
   import models.constants.Const;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.giftBag.model.GiftBagProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SchoolOpenMediator extends EventMediator
   {
      
      private var viewer:SchoolOpenView = new SchoolOpenView();
      
      private var proxy:GiftBagProxy;
      
      public function SchoolOpenMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GiftBagProxy") as GiftBagProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var activeId:int;
         var vo:ActivityVo;
         var str:String;
         var e:MoonEvent = param1;
         if(e.data.index == 0)
         {
            if(GiftBagProxy.isShare)
            {
               proxy.getRewardFree(e.data);
            }
            else
            {
               viewer.alert(169);
            }
         }
         else
         {
            activeId = int(e.data.activeId);
            vo = ItemVoManager.getIns().getActivityById(activeId);
            str = ItemVoManager.getIns().getTipReplaces(167,[vo.ticket]);
            proxy.againSure(0,str).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  proxy.getRewardTicket({"activeId":activeId});
               };
            })();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               facade.sendNotification(Const.CLOSE_MODULE);
               break;
            case "btn_qq":
               Unify.openWebByUrl(viewer.qq);
               break;
            case "btn_qzone":
               Unify.openWebByUrl(viewer.qzone);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["openSchool","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "openSchool":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

