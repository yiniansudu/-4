package modules.union.view
{
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.players.UpdateVo;
   import modules.union.model.UnionModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionContributeMediator extends UnionBasicMediator
   {
      
      public function UnionContributeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new UnionContributeView();
         _viewer.newAddEventListener("event-down",onSendMessage);
         _viewer.newAddEventListener("change",onSendMessage);
         _viewer.getBtn("btn_bugong").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         facade.sendNotification("OPEN_ADD_CONTRIBUTE");
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:RequestProxy = null;
         if(param1.type == "CLOSE_MAIN")
         {
            _viewer.removeFromParent();
         }
         else
         {
            _loc2_ = {};
            _loc3_ = new RequestProxy();
            if(param1.data.type == "spirit")
            {
               _loc2_.type = 1;
            }
            else if(param1.data.type == "prop")
            {
               _loc2_.type = 2;
               _loc2_.itemId = param1.data.id;
            }
            else if(param1.data.type == "pointTicket")
            {
               _loc2_.type = 3;
            }
            _loc3_.sendMessageSPWByType("scene.leagueHandler.playerDevoteLeague",backFunction,_loc2_,_loc2_.type == 3);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_UNION_CONTRIBUTE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_UNION_CONTRIBUTE" === _loc2_)
         {
            container.addChild(_viewer);
            UnionContributeView(_viewer).changeText(0);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         trace(param1);
         UnionModelManager.getIns().updateUnionData(param1);
         if(param1.type == 2)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemId = param1.itemId;
            _loc2_.num = 1;
            _loc2_.type = 2;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         else if(param1.type == 3)
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         UnionContributeView(_viewer).changeText(param1.type);
         facade.sendNotification("UPDATE_UNION");
         if(param1.totalSpirit)
         {
            UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_bugong").removeEventListener("click",onClick);
         _viewer.newRemoveEventListener("event-down",onSendMessage);
         _viewer.newRemoveEventListener("change",onSendMessage);
         super.onRemove();
      }
   }
}

