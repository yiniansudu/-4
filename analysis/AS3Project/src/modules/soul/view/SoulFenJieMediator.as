package modules.soul.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulFenJieMediator extends SoulBasicMediator
   {
      
      public function SoulFenJieMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new SoulFenJieView();
         super(param1,param2,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(!viewer.isCanSend)
         {
            return;
         }
         if(SoulFenJieView(viewer).isSoulBead)
         {
            proxy.soulBeadResolve(viewer.param);
         }
         else
         {
            proxy.fenJie(viewer.param);
         }
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_FEN_JIE");
         listNames.push("UPDATE_VIEW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_FEN_JIE":
               container.addChild(viewer);
               break;
            case "UPDATE_VIEW":
               viewer.clear();
         }
      }
   }
}

