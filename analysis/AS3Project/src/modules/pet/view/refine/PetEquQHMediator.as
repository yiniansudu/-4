package modules.pet.view.refine
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.pet.model.PetModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetEquQHMediator extends Mediator
   {
      
      protected var _viewer:PetEquQHView;
      
      protected var container:Sprite;
      
      protected var isAllDo:Boolean;
      
      protected var cTime:Number;
      
      public function PetEquQHMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         createView();
      }
      
      protected function createView() : void
      {
         _viewer = new PetEquQHView();
         _viewer.newAddEventListener("EQU_REFINE",onSendMessage);
         _viewer.btnAllDo.addEventListener("click",onClick);
         _viewer.btnCancel.addEventListener("click",onClick);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         trace(param1.data);
         if(param1.type == "EQU_REFINE")
         {
            isAllDo = false;
            sendMessage();
         }
      }
      
      protected function sendMessage() : void
      {
         var _loc1_:RequestVO = null;
         if(_viewer.parent)
         {
            _loc1_ = new RequestVO("scene.equipHandler.intensifyHorseEquip",_viewer.param,backFunction);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
      }
      
      public function onClick(param1:MouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "btn_allDo":
               if(_viewer.checkProp)
               {
                  isAllDo = true;
                  sendMessage();
               }
               break;
            case "btn_cancel":
               cancelAllDo();
         }
         _viewer.btnCancel.visible = isAllDo;
      }
      
      private function cancelAllDo() : void
      {
         isAllDo = false;
         clearTimeout(cTime);
         _viewer.btnCancel.visible = isAllDo;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["PET_EQU_QH_OPEN","PET_EQU_CLOSE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "PET_EQU_CLOSE":
               _viewer.removeFromParent();
               break;
            case "PET_EQU_QH_OPEN":
               initViewer(param1.getBody());
         }
      }
      
      protected function initViewer(param1:Object) : void
      {
         _viewer.clearPropBody();
         container.addChild(_viewer);
         _viewer.addPropBody(param1 as ItemVo);
      }
      
      protected function backFunction(param1:Object) : void
      {
         trace(param1);
         PetModelManager.getIns().updatePetEquip(param1.equip);
         var _loc3_:Array = _viewer.getPropNums();
         var _loc2_:String = ResourceManager.getIns().getAssetURLByName("sound");
         MusicManager.getIns().playSoundEffect(_loc2_,"strengthenCompound");
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s" + (int(3 + _loc3_.length)),
            "effect":_viewer.getMovieClip("effect_mc")
         });
         updateBackpack(_loc3_);
         updateEquipment(param1.equip);
         updatePet(param1.equip);
         if(isAllDo)
         {
            if(_viewer.checkProp)
            {
               cTime = setTimeout(sendMessage,1000);
            }
            else
            {
               cancelAllDo();
            }
         }
      }
      
      protected function updateBackpack(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:String = null;
         var _loc3_:UpdateVo = null;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            _loc2_ = _loc4_.id.toString().substr(0,1);
            if(_loc2_ == "1")
            {
               _loc3_ = new UpdateVo();
               _loc3_.itemId = _loc4_.id;
               _loc3_.num = _loc4_.num;
               _loc3_.type = 2;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
            }
            _loc5_++;
         }
      }
      
      protected function updateEquipment(param1:Object) : void
      {
         _viewer.clearPropBody();
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1);
         _viewer.addPropBody(_loc2_);
      }
      
      protected function updatePet(param1:Object) : void
      {
         facade.sendNotification("CHANGE_PET");
         facade.sendNotification("UPDATE_PROPERTY");
         facade.sendNotification("UPDATE_EQUIPMENT",param1);
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("EQU_REFINE",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

