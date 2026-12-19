package modules.soul.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulChaiJieMediator extends SoulBasicMediator
   {
      
      public function SoulChaiJieMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new SoulChaiJieView();
         super(param1,param2,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(!viewer.isCanSend)
         {
            return;
         }
         var _loc2_:int = SoulChaiJieView(viewer).isKeep ? 1 : 0;
         proxy.chaiJie({
            "entityId":viewer.entityId,
            "keep":_loc2_
         });
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_CHAI_JIE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_CHAI_JIE" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
   }
}

