package modules.soul.view
{
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulInlayMediator extends SoulBasicMediator
   {
      
      public function SoulInlayMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new SoulInlayView();
         viewer.newAddEventListener("add",onAddRemove);
         viewer.newAddEventListener("remove",onAddRemove);
         super(param1,param2,param3);
      }
      
      protected function onAddRemove(param1:MoonEvent) : void
      {
         if(param1.type == "add")
         {
            proxy.soulBeadUp(param1.data);
         }
         else
         {
            proxy.soulBeadDown(param1.data);
         }
         facade.sendNotification("ADD_Cover");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(!viewer.isCanSend)
         {
            return;
         }
         proxy.fenJie({"entityId":viewer.entityId});
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_INLAY");
         listNames.push("UPDATE_VIEW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_INLAY":
               container.addChildAt(viewer,2);
               break;
            case "UPDATE_VIEW":
               if(viewer.parent)
               {
                  SoulInlayView(viewer).updateSoul(param1.getBody());
               }
         }
      }
   }
}

