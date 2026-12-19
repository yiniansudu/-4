package modules.pet.view
{
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import models.vo.pet.PetItemVo;
   import models.vo.players.UpdateVo;
   import modules.EventMediator;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AttributeResetMediator extends EventMediator
   {
      
      protected var viewer:AttributeResetView = new AttributeResetView();
      
      protected var proxy:RequestProxy;
      
      protected var itemVo:PetItemVo;
      
      public function AttributeResetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = new RequestProxy();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         var _loc3_:String = null;
         var _loc2_:Object = {};
         viewer.allButtonGray();
         if(param1 == "btn_close")
         {
            facade.sendNotification("ATTRIBUTE_COMPLETE");
            viewer.removeFromParent();
         }
         else if(param1 == "btn_change")
         {
            proxy.sendMessage("scene.animalHandler.sureResetAnimalAttr",backChange,{});
         }
         else if(param1 == "btn_retain")
         {
            viewer.updateChange();
         }
         else
         {
            _loc5_ = int(param1.split("_")[1]);
            _loc4_ = viewer.getItemIdByIndex(_loc5_);
            if(Unify.getItemNumById(_loc4_) == 0)
            {
               Unify.alert(0,"道具不足");
               return;
            }
            viewer.addCover(1);
            if(viewer.type == 1)
            {
               _loc3_ = PetModelManager.getIns().currentPet.petItemVo.entityId;
            }
            else
            {
               _loc3_ = HorseModelManager.getIns().currentHorse.horseItemVo.entityId;
            }
            _loc2_["entityId"] = _loc3_;
            _loc2_["itemId"] = _loc4_;
            proxy.sendMessage("scene.animalHandler.tryResetAnimalAttr",backFun,_loc2_);
         }
      }
      
      protected function backFun(param1:Object) : void
      {
         viewer.initButton();
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 2;
         _loc2_.itemId = param1.removeItemId;
         _loc2_.num = param1.num;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         viewer.update();
         viewer.updateChange(param1.newVal);
      }
      
      protected function backChange(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 3;
         _loc2_.data = param1.animal;
         if(viewer.type == 1)
         {
            facade.sendNotification("CMD_UPDATE_PETLIST",_loc2_);
         }
         else
         {
            facade.sendNotification("CMD_UPDATE_HORSELIST",_loc2_);
         }
         viewer.update();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ATTRIBUTE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ATTRIBUTE" === _loc2_)
         {
            container.addChild(viewer);
            itemVo = param1.getBody() as PetItemVo;
            viewer.update();
            viewer.allButtonGray();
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

