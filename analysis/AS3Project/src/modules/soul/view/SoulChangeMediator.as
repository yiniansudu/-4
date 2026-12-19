package modules.soul.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulChangeMediator extends SoulBasicMediator
   {
      
      public function SoulChangeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new SoulChangeView();
         super(param1,param2,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_max")
         {
            SoulChangeView(viewer).updateMax();
         }
         else
         {
            if(!viewer.isCanSend)
            {
               return;
            }
            if(viewer.param)
            {
               proxy.soulBeadChange(viewer.param);
            }
         }
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_CHANGE");
         listNames.push("UPDATE_VIEW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_CHANGE":
               container.addChild(viewer);
               break;
            case "UPDATE_VIEW":
               if(viewer.parent)
               {
                  SoulChangeView(viewer).initView();
               }
         }
      }
   }
}

