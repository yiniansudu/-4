package modules.batch
{
   import models.vo.module.PropVo;
   import modules.MediatorBasic;
   import modules.batch.model.BatchProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BatchMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:BatchModule;
      
      private var proxy:BatchProxy;
      
      private var usePending:Boolean;
      
      public function BatchMediator(param1:String = null, param2:Object = null)
      {
         NAME = "batch";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         devLocal_viewer = viewComponent as BatchModule;
         devLocal_viewer.newAddEventListener("event-click",onSendMessage);
         devLocal_viewer.newAddEventListener("start",onStart);
         this.addSimpleteButtonEvent();
         super.onRegister();
         canStartGame = false;
      }
      
      protected function onStart(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:PropVo = param1.data.propVo as PropVo;
         if(devLocal_viewer.useOne != null)
         {
            if(usePending || !devLocal_viewer.stage)
            {
               return;
            }
            usePending = true;
            devLocal_viewer.useOne(_loc2_,param1.data.pNum,function(result:String):void
            {
               usePending = false;
               if(devLocal_viewer.stage && devLocal_viewer.useOne != null)
               {
                  devLocal_viewer.batchShow({"success":result != null,"reward":result});
               }
            });
         }
         else
         {
            _loc3_ = {
               "itemIds":param1.data.itemIds,
               "itemId":param1.data.itemId,
               "pNum":1
            };
            proxy.doMake(_loc3_);
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.dataType == "btn_close")
         {
            removeMySelf();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new BatchProxy();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
         else if(param1 == "btn_handbook")
         {
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("BATCH_SHOW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("BATCH_SHOW" === _loc2_)
         {
            devLocal_viewer.batchShow(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("BatchProxy");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

