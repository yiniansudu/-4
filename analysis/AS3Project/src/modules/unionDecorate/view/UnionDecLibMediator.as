package modules.unionDecorate.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.vo.RequestVO;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnionDecLibMediator extends Mediator
   {
      
      private var _viewer:UnionDecLibView;
      
      private var container:Sprite;
      
      public function UnionDecLibMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnionDecLibView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("league.leagueHandler.decorateLeague",onSendMessage);
         _viewer.newAddEventListener("league.leagueHandler.unDecorateLeague",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Function = null;
         if(param1.type == "league.leagueHandler.decorateLeague")
         {
            _loc2_ = onBackUp;
         }
         else
         {
            _loc2_ = onBackDown;
         }
         var _loc3_:RequestVO = new RequestVO(param1.type,param1.data,_loc2_);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onBackUp(param1:Object) : void
      {
         trace(param1);
      }
      
      private function onBackDown(param1:Object) : void
      {
         trace(param1);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UN_DEC_LIB","nfDecor"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_UN_DEC_LIB":
               container.addChild(_viewer);
               break;
            case "nfDecor":
               _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("league.leagueHandler.decorateLeague",onSendMessage);
         _viewer.newRemoveEventListener("league.leagueHandler.unDecorateLeague",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

