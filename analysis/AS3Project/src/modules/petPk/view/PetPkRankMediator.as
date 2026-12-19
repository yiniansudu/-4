package modules.petPk.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.petPk.model.PetPkModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetPkRankMediator extends Mediator
   {
      
      private var _viewer:PetPkRankView;
      
      private var container:Sprite;
      
      private var arenaNum:int;
      
      public function PetPkRankMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PetPkRankView();
         _viewer.getBtn("btn_cx").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         requestData(_viewer.number);
      }
      
      private function backRankFunction(param1:Object) : void
      {
         trace(param1);
         _viewer.showView(param1);
         PetPkModelManager.getIns().setCurrentRank(param1,this.arenaNum);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RANK","CLOSE_VIEW"];
      }
      
      private function requestData(param1:int) : void
      {
         this.arenaNum = param1;
         var _loc2_:RequestVO = new RequestVO(PetPkModelManager.ARENA_RANK_INFO,{"arenaNum":param1},backRankFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_RANK":
               container.addChild(_viewer);
               if(PetPkModelManager.getIns().currentRank)
               {
                  _viewer.showView(PetPkModelManager.getIns().currentRank);
               }
               else
               {
                  requestData(PetPkModelManager.getIns().userArenaInfo.currentArenaNum);
               }
               break;
            case "CLOSE_VIEW":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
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

