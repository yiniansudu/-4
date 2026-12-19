package modules.petPk.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetPkApplyMediator extends Mediator
   {
      
      private var _viewer:PetPkApplyView;
      
      private var container:Sprite;
      
      public function PetPkApplyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PetPkApplyView();
         _viewer.newAddEventListener("apply",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Array = PetPkModelManager.getIns().entityIds;
         if(_loc2_.length < 3)
         {
            facade.sendNotification("OPEN_LAYOUT");
            return;
         }
         var _loc3_:RequestVO = new RequestVO(PetPkModelManager.ARENA_APPLY,{"eIdArray":_loc2_},backApplyFunction);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function backApplyFunction(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("恭喜你报名成功");
         PetPkModelManager.getIns().userArenaInfo.isApply = 1;
         _viewer.update();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_APPLY","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_APPLY":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_VIEW":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

