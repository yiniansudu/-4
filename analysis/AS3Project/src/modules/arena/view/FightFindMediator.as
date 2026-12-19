package modules.arena.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.arena.model.ArenaModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FightFindMediator extends Mediator
   {
      
      private var _viewer:FightFindView;
      
      private var container:Sprite;
      
      public function FightFindMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new FightFindView();
         _viewer.getBtn("btn_zh").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_qx").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_ == _viewer.getBtn("btn_zh"))
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeFindNum >= _viewer.number)
            {
               _loc3_ = new RequestVO(ArenaModelManager.ARENA_FINT_NUM,{"num":_viewer.number},backFindFunction);
               facade.sendNotification("cmdRequestServer",_loc3_);
            }
            else
            {
               CreateComponent.createAutoWarnBar("可找回次数超出");
            }
         }
         else if(container.contains(_viewer))
         {
            container.removeChild(_viewer);
         }
      }
      
      private function backFindFunction(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("成功找回");
         UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeFindNum = param1.arenaFindNum;
         UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeNum = param1.arenaNum;
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         _viewer.update();
         facade.sendNotification("UPDATE_ARENA_NUM");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FIGHT_FIND"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_FIGHT_FIND":
               container.addChild(_viewer);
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

