package modules.achieve
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.achieve.model.AchieveComManager;
   import modules.achieve.model.AchieveModelManager;
   import modules.achieve.view.AchieveContentMediator;
   import modules.achieve.view.AchieveRankMediator;
   import modules.achieve.view.AchieveRewardMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AchieveMediator extends MediatorBasic
   {
      
      private var _viewer:AchieveModule;
      
      private var label:String;
      
      private var num:String;
      
      public function AchieveMediator(param1:String = null, param2:Object = null)
      {
         NAME = "AchieveMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as AchieveModule;
         super.onRegister();
         AchieveModelManager.getIns().initData();
         requestData();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new AchieveContentMediator("ACHIEVE_CONTENT_MEDIATOR",_viewer));
         facade.registerMediator(new AchieveRewardMediator("ACHIEVE_REWARD_MEDIATOR",_viewer));
         facade.registerMediator(new AchieveRankMediator("ACHIEVE_RANK_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_POINT":
               _viewer.updatePoint();
               break;
            case "UPDATE_TREE":
               _viewer.updateRedPoint();
               AchieveComManager.getIns().checkIsComplete(label);
               _viewer.updateTreeItem();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_POINT","UPDATE_TREE"];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         if(param1.type == "tabbar")
         {
            facade.sendNotification("CLOSE_VIEW");
            this.openView(param1.page);
         }
         else
         {
            num = param1.num;
            this.openView(param1.page);
            if(param1.label.length == 1)
            {
               label = param1.label;
               facade.sendNotification("UPDATE_TREE");
            }
         }
      }
      
      private function openView(param1:int) : void
      {
         if(param1 == 0)
         {
            facade.sendNotification("OPEN_ACHIEVE_CONTENT",num);
         }
         else if(param1 == 1)
         {
            facade.sendNotification("OPEN_ACHIEVE_REWARD",num);
         }
         else if(param1 == 2)
         {
            facade.sendNotification("OPEN_ACHIEVE_RANK",num);
         }
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.playerThirdHandler.getAchievementInfo",{},onBackData);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function onBackData(param1:Object) : void
      {
         AchieveModelManager.getIns().setData(param1);
         AchieveModelManager.getIns().initContentData();
         _viewer.initView();
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_cj");
         facade.removeMediator("ACHIEVE_CONTENT_MEDIATOR");
         facade.removeMediator("ACHIEVE_REWARD_MEDIATOR");
         facade.removeMediator("ACHIEVE_RANK_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

