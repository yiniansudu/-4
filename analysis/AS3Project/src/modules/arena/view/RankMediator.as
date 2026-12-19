package modules.arena.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.arena.model.ArenaModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RankMediator extends Mediator
   {
      
      private var _viewer:RankView;
      
      private var container:Sprite;
      
      private var arenaNum:int;
      
      public function RankMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new RankView();
         _viewer.getBtn("btn_cx").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         if(_viewer.canSelectRank)
         {
            requestData(_viewer.number);
         }
      }
      
      private function backRankFunction(param1:Object) : void
      {
         trace(param1);
         if(_viewer)
         {
            _viewer.showView(param1);
            ArenaModelManager.getIns().setCurrentRank(param1,this.arenaNum);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RANK","CLOSE_VIEW"];
      }
      
      private function requestData(param1:int) : void
      {
         this.arenaNum = param1;
         var _loc2_:RequestVO = new RequestVO(ArenaModelManager.ARENA_RANK_INFO,{"arenaNum":param1},backRankFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_RANK":
               container.addChild(_viewer);
               if(ArenaModelManager.getIns().currentRank)
               {
                  _viewer.showView(ArenaModelManager.getIns().currentRank);
               }
               else
               {
                  requestData(ArenaModelManager.getIns().userArenaInfo.currentArenaNum);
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

