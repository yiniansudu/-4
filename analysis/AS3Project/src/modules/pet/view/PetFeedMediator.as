package modules.pet.view
{
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetFeedMediator extends Mediator
   {
      
      protected var _viewer:PetFeedView;
      
      protected var container:Sprite;
      
      public function PetFeedMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         initViewer();
      }
      
      protected function initViewer() : void
      {
         _viewer = new PetFeedView();
         _viewer.newAddEventListener("scene.playerHandler.useItem1",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Object = param1.data;
         if(CommonConfig.attributeResetPropId.search(_loc6_.itemId) >= 0)
         {
            facade.sendNotification("OPEN_ATTRIBUTE",PetModelManager.getIns().currentPet.petItemVo);
            return;
         }
         var _loc4_:String = "{\"161200001\":\"capacityMax\",\"161200002\":\"boneMax\",\"161200003\":\"wakanMax\"}";
         var _loc5_:Object = JSON.parse(_loc4_);
         if(CommonConfig.petNtureItemId.search(_loc6_.itemId) >= 0)
         {
            _loc4_ = _loc5_[_loc6_.itemId];
            _loc2_ = int(PetModelManager.getIns().currentPet.petConfigVo[_loc4_]);
            _loc8_ = int(PetModelManager.getIns().currentPet.petItemVo.cloneToObject()[_loc4_.split("Max")[0] + "Min"]);
            if(_loc8_ >= _loc2_)
            {
               _viewer.alert(0,"当前天赋值已满");
               return;
            }
         }
         if(_loc6_.itemId == 161100001)
         {
            _loc3_ = 0;
            for(var devKey:* in _loc5_)
            {
               var _loc10_:int = int(devKey);
               _loc4_ = _loc5_[_loc10_];
               _loc2_ = int(PetModelManager.getIns().currentPet.petConfigVo[_loc4_]);
               _loc8_ = int(PetModelManager.getIns().currentPet.petItemVo.cloneToObject()[_loc4_.split("Max")[0] + "Min"]);
               if(_loc8_ >= _loc2_)
               {
                  _loc3_++;
               }
            }
            if(_loc3_ >= 3)
            {
               _viewer.alert(0,"该宠物天赋已满");
               return;
            }
         }
         var _loc7_:String = PetModelManager.getIns().currentPet.petItemVo.entityId;
         _loc6_.entityId = _loc7_;
         var _loc9_:RequestVO = new RequestVO("scene.animalHandler.usePetProp",_loc6_,backFunction);
         facade.sendNotification("cmdRequestServer",_loc9_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PET_FEED","CLOSE_VIEW","CHANGE_PET","ATTRIBUTE_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PET_FEED":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "CHANGE_PET":
            case "ATTRIBUTE_COMPLETE":
               if(_viewer.parent)
               {
                  _viewer.update();
               }
         }
      }
      
      protected function backFunction(param1:Object) : void
      {
         trace(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 2;
         _loc2_.itemId = param1.itemId;
         _loc2_.num = 1;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _loc2_ = new UpdateVo();
         _loc2_.type = 3;
         _loc2_.data = param1.pet;
         facade.sendNotification("CMD_UPDATE_PETLIST",_loc2_);
         if(!_viewer || !_viewer.stage || !PetModelManager.getIns().currentPet) return;
         _viewer.update();
         if(param1.type && param1.type == 1)
         {
            facade.sendNotification("CHANGE_PET","evolve");
            CreateComponent.createAutoWarnBar("进化成功");
            if(param1.pet.status > 0)
            {
               facade.sendNotification("nfAddNewPet",{"pNum":param1.pet.status});
            }
         }
         else
         {
            facade.sendNotification("CHANGE_PET");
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

