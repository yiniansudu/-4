package modules.backPack.view
{
   import flash.display.Sprite;
   import models.managers.BuffSceneManager;
   import models.managers.ClickRoleHead;
   import models.vo.RequestVO;
   import modules.EventMediator;
   import modules.backPack.model.BackpackModelManager;
   import modules.soul.model.SoulProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulBodyMediator extends EventMediator
   {
      
      protected var viewer:SoulBodyView = new SoulBodyView();
      
      protected var proxy:SoulProxy;
      
      public function SoulBodyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("soul") as SoulProxy;
         viewer.newAddEventListener("event-click",sendMessage);
      }
      
      protected function sendMessage(param1:MoonEvent = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         if(!BackpackModelManager.getIns().checkSoulUpDown(param1.data.part))
         {
            return;
         }
         if(param1.type == "event-click")
         {
            _loc2_ = ClickRoleHead.pNum;
            _loc3_ = {
               "part":param1.data.part,
               "itemId":param1.data.itemId,
               "putInBag":"yes",
               "pNum":_loc2_
            };
            _loc4_ = new RequestVO("scene.equipHandler.unEquip1",_loc3_,backFunUnfix);
            facade.sendNotification("cmdRequestServer",_loc4_);
         }
      }
      
      private function backFunUnfix(param1:Object) : void
      {
         facade.sendNotification("PUT_DOWN_SOUL",param1);
         viewer.update();
         BuffSceneManager.getIns().updateBuff(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_SOUL_BODY","UPDATE_SOUL_BODY","CHANGE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SOUL_BODY":
               viewer.removeFromParent();
               if(param1.getBody() == 3)
               {
                  container.addChild(viewer);
                  viewer.update();
               }
               break;
            case "UPDATE_SOUL_BODY":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "CHANGE_ROLE_HEAD":
               if(viewer.parent)
               {
                  container.addChild(viewer);
                  viewer.update();
               }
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

