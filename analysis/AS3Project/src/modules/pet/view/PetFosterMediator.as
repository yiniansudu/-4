package modules.pet.view
{
   import flash.geom.Point;
   import flash.events.Event;
   import models.managers.UserModelManager;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.pet.model.PetModelManager;
   import modules.utils.CancelButtonView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetFosterMediator extends PetFeedMediator
   {
      
      private var cancelButton:CancelButtonView;
      
      private var hasMore:Boolean;
      
      private var item:int;
      private var owner:String;
      private var pending:Boolean;
      
      private var timeId:Number;
      
      public function PetFosterMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function initViewer() : void
      {
         _viewer = new PetFosterView();
         _viewer.newAddEventListener("scene.playerHandler.useItem1",onSendMessage);
         cancelButton = new CancelButtonView();
         cancelButton.changeSkin(_viewer.getMovieClip("btnCancel"));
         _viewer.addEventListener(Event.REMOVED_FROM_STAGE,removed);
         cancelButton.allowPanelInput();
         cancelButton.newAddEventListener("CANCEL_BATCH",onCancel);
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         cancelButton.removeFromParent();
         clearTimeout(timeId);
         hasMore = false;
         owner = null;
      }

      private function removed(e:Event) : void
      {
         onCancel();
      }

      override public function onRemove() : void
      {
         onCancel();
         _viewer.removeEventListener(Event.REMOVED_FROM_STAGE,removed);
         super.onRemove();
      }

      private function canFeed() : Boolean
      {
         var current:Object = PetModelManager.getIns().currentPet;
         if(!_viewer || !_viewer.stage || !current || current.petItemVo.entityId != owner) return false;
         if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(item) < 1) return false;
         var levels:Array = current.petItemVo.fosters;
         if(item == 166200001) return levels[0] < 5 || levels[1] < 5 || levels[2] < 5;
         return item >= 167300001 && item <= 167300003 && levels[item - 167300001] < 5;
      }

      private function feed() : void
      {
         if(!canFeed())
         {
            onCancel();
            return;
         }
         pending = true;
         super.onSendMessage(new MoonEvent("scene.playerHandler.useItem1",{itemId:item}));
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Point = null;
         if(pending || hasMore) return;
         owner = PetModelManager.getIns().currentPet.petItemVo.entityId;
         item = int(param1.data.itemId);
         if(!canFeed()) { onCancel(); return; }
         hasMore = PetFosterView(_viewer).isMore;
         if(hasMore)
         {
            cancelButton.addStage();
            _loc2_ = PetFosterView(_viewer).getBtnPos(param1.data.itemId);
            if(_loc2_)
            {
               cancelButton.setPositionByObject(_loc2_);
            }
         }
         feed();
      }

      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PET_FOSTER","CLOSE_VIEW","CHANGE_PET","CMD_CODE_ERROR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PET_FOSTER":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_VIEW":
               onCancel();
               _viewer.removeFromParent();
               break;
            case "CHANGE_PET":
               if(hasMore && !canFeed()) onCancel();
               if(_viewer.parent)
               {
                  _viewer.update();
               }
               break;
            case "CMD_CODE_ERROR":
               pending = false;
               onCancel();
         }
      }
      
      override protected function backFunction(param1:Object) : void
      {
         var fosterValues2:Array;
         var fosterProgress2:Array;
         var effectNum:int;
         pending = false;
         if(!_viewer || !PetModelManager.getIns().currentPet)
         {
            super.backFunction(param1);
            return;
         }
         var data:Object = param1;
         var fosterValues1:Array = PetModelManager.getIns().currentPet.petItemVo.fosters;
         var fosterProgress1:Array = PetModelManager.getIns().currentPet.petItemVo.fosterList;
         super.backFunction(data);
         if(!_viewer.stage || !owner || param1.entityId != owner) return;
         fosterValues2 = PetModelManager.getIns().currentPet.petItemVo.fosters;
         fosterProgress2 = PetModelManager.getIns().currentPet.petItemVo.fosterList;
         effectNum = 1;
         if(fosterValues1[0] != fosterValues2[0])
         {
            effectNum = 1;
         }
         else if(fosterValues1[1] != fosterValues2[1])
         {
            effectNum = 2;
         }
         else if(fosterValues1[2] != fosterValues2[2])
         {
            effectNum = 3;
         }
         else if(fosterProgress1[0] != fosterProgress2[0])
         {
            if(fosterProgress2[0] - fosterProgress1[0] == 10)
            {
               effectNum = 4;
            }
            else
            {
               effectNum = 7;
            }
         }
         else if(fosterProgress1[1] != fosterProgress2[1])
         {
            if(fosterProgress2[1] - fosterProgress1[1] == 10)
            {
               effectNum = 5;
            }
            else
            {
               effectNum = 8;
            }
         }
         else if(fosterProgress1[2] != fosterProgress2[2])
         {
            if(fosterProgress2[2] - fosterProgress1[2] == 10)
            {
               effectNum = 6;
            }
            else
            {
               effectNum = 9;
            }
         }
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s" + effectNum,
            "effect":_viewer.getMovieClip("effect_mc2")
         });
         if(hasMore && canFeed()) timeId = setTimeout(feed,500);
         else onCancel();
      }
   }
}

