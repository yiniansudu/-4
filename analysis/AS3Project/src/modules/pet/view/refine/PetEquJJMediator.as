package modules.pet.view.refine
{
   import flash.utils.setTimeout;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.pet.model.PetModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetEquJJMediator extends PetEquQHMediator
   {
      
      public function PetEquJJMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         createView();
      }
      
      override protected function createView() : void
      {
         _viewer = new PetEquJJView();
         _viewer.newAddEventListener("EQU_REFINE",onSendMessage);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         trace(param1.data);
         if(param1.type == "EQU_REFINE")
         {
            _loc2_ = new RequestVO("scene.equipHandler.petEquipmentEvolve",param1.data,backFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["PET_EQU_JJ_OPEN","PET_EQU_CLOSE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ItemVo = null;
         super.handleNotification(param1);
         var _loc3_:String = param1.getName();
         if("PET_EQU_JJ_OPEN" === _loc3_)
         {
            _loc2_ = param1.getBody() as ItemVo;
            initViewer(_loc2_);
            if(PetEquJJView(_viewer).isJJ3)
            {
               facade.sendNotification("PET_EQU_CLOSE");
               facade.sendNotification("PET_EQU_JJ_3_OPEN",_loc2_);
            }
         }
      }
      
      override protected function backFunction(param1:Object) : void
      {
         var props:Array;
         var url:String;
         var data:Object = param1;
         trace(data);
         props = _viewer.getPropNums();
         url = ResourceManager.getIns().getAssetURLByName("sound");
         MusicManager.getIns().playSoundEffect(url,"strengthenCompound");
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s" + (int(5 + props.length)),
            "effect":_viewer.getMovieClip("effect_mc")
         });
         PetEquJJView(_viewer).clearPropBodyNoNew();
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               var _loc1_:Object = data.addItems[0].item;
               PetModelManager.getIns().addPetEquip(_loc1_);
               updateBackpack(data.removeItems);
               updateEquipment(_loc1_);
               updatePet(_loc1_);
            };
         })(),2000);
      }
      
      override protected function updateBackpack(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:UpdateVo = null;
         var _loc3_:ItemVo = null;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            _loc2_ = new UpdateVo();
            if(_loc4_.hasOwnProperty("id"))
            {
               _loc2_.itemId = _loc4_.id;
               _loc2_.num = _loc4_.num;
               _loc2_.type = 2;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
            }
            else
            {
               _loc3_ = new ItemVo();
               _loc3_.entityId = _loc4_.entityId;
               PetModelManager.getIns().removePetEquip(_loc3_);
            }
            _loc5_++;
         }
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

