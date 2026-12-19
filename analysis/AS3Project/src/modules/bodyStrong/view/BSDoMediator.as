package modules.bodyStrong.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.players.UpdateVo;
   import modules.bodyStrong.model.BodyStrongModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BSDoMediator extends Mediator
   {
      
      private var _viewer:BSDoView;
      
      private var container:Sprite;
      
      private var id:int;
      
      private var pNum:int = 1;
      
      private var playerInfoVo:PlayerInfoVO;
      
      public function BSDoMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new BSDoView();
         _viewer.newAddEventListener("event-click",onSendMessage);
         playerInfoVo = UserModelManager.getIns().getCurretPlayerInfo();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         var name:String = e.data as String;
         switch(name)
         {
            case "close":
               _viewer.removeFromParent();
               break;
            case "prop":
               this.sendMessage(0);
               break;
            case "ticket":
               warnBar = CreateComponent.createWarnBar("你确定花费" + _viewer.ticket + "点券修炼吗？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function():void
                  {
                     if(Unify.checkGem(_viewer.ticket))
                     {
                        sendMessage(1);
                        return;
                     }
                  };
               })());
         }
      }
      
      protected function sendMessage(param1:int) : void
      {
         var _loc2_:Object = {
            "pNum":pNum,
            "bodyId":id,
            "type":param1
         };
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.sendMessageSPWByType("scene.playerHandler.practiceBody",backFunction,_loc2_,param1 == 1);
      }
      
      protected function backFunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         checkAttr(param1.body);
         BodyStrongModelManager.getIns().updateBody(param1.body,pNum);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.ticket;
         if(param1.type == 0)
         {
            _loc2_ = new UpdateVo();
            _loc2_.setItemId(param1.propId,param1.propNum,2);
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         facade.sendNotification("UPDATE_BODY");
         _viewer.setData(id);
         if(param1.addexp == 0)
         {
            CreateComponent.createAutoWarnBar("修炼进度+" + param1.exp);
         }
         else
         {
            CreateComponent.createAutoWarnBar("突飞猛进，修炼进度+" + param1.exp);
         }
      }
      
      private function checkAttr(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc4_:Object = null;
         var _loc3_:UserVO = null;
         if(param1.hasOwnProperty(id))
         {
            _loc2_ = param1[id];
            _loc4_ = BodyStrongModelManager.getIns().curr[id];
            if(_loc4_ && _loc2_.level > _loc4_.level || _loc4_ == null && _loc2_.level == 1)
            {
               _loc3_ = playerInfoVo.currentUserVo;
               _loc3_.updateBodyStrong(id,_loc2_.level);
               if(_loc3_.children)
               {
                  _loc3_.children.updateBodyStrong(id,_loc2_.level);
               }
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BS_DO","CHANGE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_BS_DO":
               id = int(param1.getBody());
               container.addChild(_viewer);
               _viewer.setData(id);
               break;
            case "CHANGE_ROLE_HEAD":
               pNum = int(param1.getBody());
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

