package modules.pet.view.refine
{
   import flash.utils.setTimeout;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.horse.view.refine.EquipWashSureView;
   import modules.pet.model.PetModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetEquXLMediator extends PetEquQHMediator
   {
      
      private var washSure:EquipWashSureView;
      
      private var newEquip:Object;
      
      private var oldEquip:Object;
      
      public function PetEquXLMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         createView();
      }
      
      override protected function createView() : void
      {
         washSure = new EquipWashSureView("pet");
         washSure.newAddEventListener("event-click",backFun3);
         _viewer = new PetEquXLView();
         _viewer.newAddEventListener("EQU_REFINE",onSendMessage);
         _viewer.newAddEventListener("PET_EQU_QYXL_OPEN",onOpenQYXL);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var data:Object;
         var proxy:RequestProxy;
         var serverType:String;
         var washDa:Object;
         var send:*;
         var e:MoonEvent = param1;
         trace(e.data);
         _viewer.addCover(1);
         if(e.type == "EQU_REFINE")
         {
            data = e.data;
            data.typt = 0;
            proxy = new RequestProxy();
            if(data.hasOwnProperty("isOne"))
            {
               serverType = "scene.equipHandler.tryPetEquipmentReset1Attr";
            }
            else
            {
               serverType = "scene.equipHandler.tryPetEquipmentReset";
            }
            if(data.ticket)
            {
               send = function():void
               {
                  proxy.sendMessage(serverType,backFun1,data);
               };
               if(data.isOne)
               {
                  washDa = data.voOne;
               }
               else
               {
                  washDa = data.voAll;
               }
               if(Unify.checkBagItemIsEnough(washDa.id,washDa.num))
               {
                  send();
               }
               else
               {
                  proxy.fastBuyItem({
                     "itemId":washDa.id,
                     "backFun":send,
                     "totalNum":washDa.num
                  });
               }
            }
            else
            {
               proxy.sendMessage(serverType,backFun1,data);
            }
         }
      }
      
      protected function onOpenQYXL(param1:MoonEvent) : void
      {
         facade.sendNotification("PET_EQU_CLOSE");
         facade.sendNotification("PET_EQU_QYXL_OPEN",param1.data);
      }
      
      private function backFun1(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         if(param1.hasOwnProperty("petLuckyReset"))
         {
            _loc2_ = param1.petLuckyReset - UserModelManager.getIns().getCurretPlayerInfo().petLuckyReset;
            if(_loc2_ > 0)
            {
               _viewer.alert(0,"强运值+" + _loc2_);
            }
            UserModelManager.getIns().getCurretPlayerInfo().petLuckyReset = param1.petLuckyReset;
            PetEquXLView(_viewer).updateTextTip();
         }
         newEquip = param1.newEquip;
         updateBackpack(param1.removeItems);
         updateEquipment(oldEquip.cloneToObject());
         var _loc4_:Array = _viewer.getPropNums();
         var _loc3_:String = ResourceManager.getIns().getAssetURLByName("sound");
         MusicManager.getIns().playSoundEffect(_loc3_,"strengthenCompound");
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s" + (int(9 + _loc4_.length)),
            "effect":_viewer.getMovieClip("effect_mc")
         });
         setTimeout(backFun2,700);
      }
      
      private function backFun2() : void
      {
         container.addChild(washSure);
         washSure.setData(oldEquip,newEquip);
      }
      
      private function backFun3(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.equipHandler.confirmPetEquipmentReset",param1.data,backFun4);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function backFun4(param1:Object) : void
      {
         oldEquip = new ItemVo();
         oldEquip.buildFromObject(newEquip);
         PetModelManager.getIns().addPetEquip(newEquip);
         updateEquipment(newEquip);
         updatePet(newEquip);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["PET_EQU_XL_OPEN","PET_EQU_CLOSE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("PET_EQU_XL_OPEN" === _loc2_)
         {
            oldEquip = param1.getBody();
            initViewer(param1.getBody() as ItemVo);
         }
      }
      
      override protected function backFunction(param1:Object) : void
      {
         trace(param1);
         var _loc2_:Object = param1.addItems[0].item;
         PetModelManager.getIns().addPetEquip(_loc2_);
         var _loc4_:Array = _viewer.getPropNums();
         var _loc3_:String = ResourceManager.getIns().getAssetURLByName("sound");
         MusicManager.getIns().playSoundEffect(_loc3_,"strengthenCompound");
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s" + (int(9 + _loc4_.length)),
            "effect":_viewer.getMovieClip("effect_mc")
         });
         updateBackpack(param1.removeItems);
         updateEquipment(_loc2_);
         updatePet(_loc2_);
      }
      
      override protected function updateBackpack(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:UpdateVo = null;
         var _loc3_:ItemVo = null;
         if(param1 == null)
         {
            return;
         }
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

