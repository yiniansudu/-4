package modules.union.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class AddContributeMediator extends Mediator
   {
      
      private var _viewer:AddContributeView;
      
      private var container:Sprite;
      
      public function AddContributeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new AddContributeView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var warnBar:WarnBar;
         var onWarn:*;
         var e:MoonEvent = param1;
         var startSend:* = function(param1:Object):void
         {
            var _loc2_:RequestVO = new RequestVO("scene.leagueHandler.playerRedevoteLeague",param1,backFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         };
         var data:Object = e.data;
         if(data.reDevoteCount > 2)
         {
            onWarn = function(param1:MoonEvent):void
            {
               startSend(data);
            };
            warnBar = CreateComponent.createWarnBar("确定花费" + e.data.money + "点券补贡？");
            warnBar.newAddEventListener("sure",onWarn);
         }
         else
         {
            startSend(data);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         param1.type = -1;
         UnionModelManager.getIns().updateUnionData(param1);
         if(param1.gem)
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         Unify.log("灵魂:" + param1.totalSpirit);
         if(param1.totalSpirit >= 0)
         {
            UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         }
         facade.sendNotification("UPDATE_UNION");
         _viewer.updateMoney();
         _viewer.setData(null);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ADD_CONTRIBUTE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ADD_CONTRIBUTE" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

