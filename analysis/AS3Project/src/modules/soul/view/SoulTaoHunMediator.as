package modules.soul.view
{
   import modules.utils.CancelButtonView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulTaoHunMediator extends SoulBasicMediator
   {
      
      private var cancelButton:CancelButtonView;
      
      private var hasMore:Boolean;
      
      public function SoulTaoHunMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new SoulTaoHunView();
         super(param1,param2,param3);
         cancelButton = new CancelButtonView();
         cancelButton.newAddEventListener("CANCEL_BATCH",onCancel);
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         cancelButton.removeFromParent();
         hasMore = false;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(!viewer.isCanSend)
         {
            return;
         }
         switch(param1)
         {
            case "btn_sure":
               proxy.toaHun(viewer.param);
               hasMore = false;
               break;
            case "btn_sure_more":
               hasMore = true;
               if(cancelButton.parent == null)
               {
                  cancelButton.addStage();
                  cancelButton.setPositionByObject(viewer.getBtn(param1));
               }
               this.checkIsMore();
         }
      }
      
      protected function checkIsMore() : void
      {
         if(!viewer.isCanSend)
         {
            this.onCancel();
            return;
         }
         if(hasMore)
         {
            proxy.toaHun(viewer.param);
         }
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_TAO_HUN");
         listNames.push("UPDATE_LUCK");
         listNames.push("CMD_CODE_ERROR");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_TAO_HUN":
               container.addChild(viewer);
               break;
            case "UPDATE_LUCK":
               viewer.playEffect(param1.getBody());
               this.checkIsMore();
               break;
            case "CMD_CODE_ERROR":
               this.onCancel();
         }
      }
      
      override public function onRemove() : void
      {
         if(cancelButton)
         {
            cancelButton.removeFromParent(true);
            cancelButton = null;
         }
         super.onRemove();
      }
   }
}

