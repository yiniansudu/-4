package modules.pet.view.refine
{
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.pet.model.PetModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetEquQYXLMediator extends PetEquQHMediator
   {
      
      public function PetEquQYXLMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         createView();
      }
      
      override protected function createView() : void
      {
         _viewer = new PetEquQYXLView();
         _viewer.newAddEventListener("event-click",onSendMessage);
         _viewer.newAddEventListener("PET_EQU_XL_OPEN",onSendMessage);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var proxy:RequestProxy;
         var e:MoonEvent = param1;
         if(e.type == "PET_EQU_XL_OPEN")
         {
            facade.sendNotification("PET_EQU_CLOSE");
            facade.sendNotification(e.type,e.data);
            return;
         }
         proxy = new RequestProxy();
         proxy.againSure(0,PetEquQYXLView(_viewer).againTip).backFunction = function():void
         {
            proxy.sendMessageSPW("scene.equipHandler.petEquipmentLuckyReset",callBack,e.data);
         };
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["PET_EQU_QYXL_OPEN","PET_EQU_CLOSE"];
      }
      
      protected function callBack(param1:Object) : void
      {
         var _loc2_:Object = param1.newEquip;
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.buildFromObject(_loc2_);
         PetModelManager.getIns().addPetEquip(_loc3_);
         if(param1.hasOwnProperty("petLuckyReset"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().petLuckyReset = param1.petLuckyReset;
         }
         updateEquipment(_loc2_);
         updatePet(_loc2_);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s11",
            "effect":_viewer.getMovieClip("effect_mc")
         });
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("PET_EQU_QYXL_OPEN" === _loc2_)
         {
            initViewer(param1.getBody() as ItemVo);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("event-click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

