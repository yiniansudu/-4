package modules.levelBag
{
   import models.managers.ClickRoleHead;
   import models.proxys.RequestProxy;
   import modules.BasicMediator;
   import org.moon.event.MoonEvent;
   
   public class LevelBagMediator extends BasicMediator
   {
      
      private var devLocal_viewer:LevelBagModule;
      
      private var proxy:RequestProxy = new RequestProxy();
      
      public function LevelBagMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as LevelBagModule;
         devLocal_viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.playerThirdHandler.getLevelBag",callBack,param1.data);
      }
      
      private function callBack(param1:Object) : void
      {
         ClickRoleHead.playerInfo.setGiftList(param1.giftList);
         proxy.updateSaveData(param1);
         devLocal_viewer.updateView();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

