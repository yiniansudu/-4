package modules.pet.view
{
   import flash.geom.Point;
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
      
      private var event:MoonEvent;
      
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
         cancelButton.newAddEventListener("CANCEL_BATCH",onCancel);
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         cancelButton.removeFromParent();
         clearTimeout(timeId);
         hasMore = false;
         this.event = null;
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Point = null;
         this.event = param1;
         super.onSendMessage(param1);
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
               _viewer.removeFromParent();
               break;
            case "CHANGE_PET":
               if(_viewer.parent)
               {
                  _viewer.update();
               }
               break;
            case "CMD_CODE_ERROR":
               onCancel();
         }
      }
      
      override protected function backFunction(param1:Object) : void
      {
         var fosterValues2:Array;
         var fosterProgress2:Array;
         var effectNum:int;
         var data:Object = param1;
         var fosterValues1:Array = PetModelManager.getIns().currentPet.petItemVo.fosters;
         var fosterProgress1:Array = PetModelManager.getIns().currentPet.petItemVo.fosterList;
         super.backFunction(data);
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
         if(hasMore && event)
         {
            clearTimeout(timeId);
            timeId = setTimeout(function():void
            {
               onSendMessage(event);
            },500);
         }
      }
   }
}

