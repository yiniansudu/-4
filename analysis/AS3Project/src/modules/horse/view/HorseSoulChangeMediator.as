package modules.horse.view
{
   import controllers.SecondPassWordCmd;
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import modules.horse.model.HorseModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class HorseSoulChangeMediator extends Mediator
   {
      
      private var _viewer:HorseSoulChangeView;
      
      private var container:Sprite;
      
      private var param:Object;
      
      public function HorseSoulChangeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new HorseSoulChangeView();
         _viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:RequestProxy = null;
         if(param1.dataType == "btn_close")
         {
            _viewer.removeFromParent();
         }
         else
         {
            _loc3_ = param1.data;
            if(SecondPassWordCmd.doSecond("scene.animalHandler.swapHorseSoul",_loc3_,callBack))
            {
               _loc2_ = new RequestProxy();
               _loc2_.sendMessage("scene.animalHandler.swapHorseSoul",callBack,_loc3_);
            }
         }
      }
      
      protected function callBack(param1:Object) : void
      {
         trace(param1);
         _viewer.alert(0,"转换成功");
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         HorseModelManager.getIns().updateHorseItemVo(param1.horse1);
         HorseModelManager.getIns().updateHorseItemVo(param1.horse2);
         facade.sendNotification("UPDATE_PROPERTY");
         facade.sendNotification("CHANGE_HORSE");
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HORSE_SOUL_CHANGE","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "OPEN_HORSE_SOUL_CHANGE":
               container.addChild(_viewer);
               _viewer.update();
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

