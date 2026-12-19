package modules.soul.view
{
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulHandbookMediator extends SoulBasicMediator
   {
      
      public function SoulHandbookMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new SoulHandbookView();
         super(param1,param2,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_HANDBOOK");
      }
      
      override protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("BOOK_TO_COMPOSE",param1.data);
         var jsonString:String = JSON.stringify(param1);
         LocalHold.showMsg("【*】魂器操作合成法宝：" + jsonString);
         viewer.removeFromParent();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:* = param1.getName();
         if("OPEN_HANDBOOK" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
   }
}

