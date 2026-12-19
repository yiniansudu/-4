package modules.dragonBoat
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.dragonBoat.model.DragonBoatManager;
   import modules.dragonBoat.view.DragonBoatRewardMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DragonBoatMediator extends MediatorBasic
   {
      
      private var _viewer:DragonBoatModule;
      
      public function DragonBoatMediator(param1:String = null, param2:Object = null)
      {
         NAME = "DragonBoatMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as DragonBoatModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         requestData();
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:RequestVO = null;
         if(param1 == 1)
         {
            _loc2_ = new RequestVO("scene.holidayHandler.DragonBoatGame",{},backStartGame);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else
         {
            facade.sendNotification("OPEN_DBOAT_REWARD",param1);
         }
      }
      
      private function requestData() : void
      {
         _viewer.visible = false;
         var _loc1_:RequestVO = new RequestVO("scene.holidayHandler.getDragonBoat",{},backRequestData);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function backStartGame(param1:Object) : void
      {
         var _loc2_:MovieClip = _viewer.getEffectMc(param1);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s1",
            "effect":_loc2_
         });
         if(param1.buffs)
         {
            BuffSceneManager.getIns().data = param1;
            BuffSceneManager.getIns().updateBattle(param1);
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         }
         doData(param1);
      }
      
      private function backRequestData(param1:Object) : void
      {
         _viewer.visible = true;
         doData(param1);
      }
      
      private function doData(param1:Object) : void
      {
         trace(param1);
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         DragonBoatManager.getIns().updateData(param1);
         _viewer.update();
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new DragonBoatRewardMediator("DBOAT_REWARD_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE" === _loc2_)
         {
            _viewer.update();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE"];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("DBOAT_REWARD_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

