package modules.unionRedpacket.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnRedSetMediator extends Mediator
   {
      
      private var _viewer:UnRedSetView;
      
      private var container:Sprite;
      
      public function UnRedSetMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnRedSetView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_help").addEventListener("mouseOver",onClick);
         _viewer.getBtn("btn_sure").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               facade.sendNotification(Const.CLOSE_MODULE);
               break;
            case "btn_help":
               TipsManager.getIns().showSimple(TipsManager.white(ItemVoManager.getIns().getTipsContentById(96)),_loc2_);
               break;
            case "btn_sure":
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 1)
               {
                  CreateComponent.createAutoWarnBar("没有二级密码",3,95);
                  return;
               }
               facade.sendNotification("CMD_SECOND_PASSWORD","UnRedSetMediator","input");
         }
      }
      
      private function onBackFun(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("发红包成功");
         if(_viewer)
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
            _viewer.updateMyGem();
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UN_RED_SET","NF_SECOND_PASSWORD_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:RequestVO = null;
         switch(param1.getName())
         {
            case "OPEN_UN_RED_SET":
               container.addChild(_viewer);
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               if(param1.getBody() == "UnRedSetMediator")
               {
                  _loc2_ = new RequestVO("scene.playerThirdHandler.sendGemByRedPacket",_viewer.param,onBackFun);
                  facade.sendNotification("cmdRequestServer",_loc2_);
               }
         }
      }
      
      private function sendRedRequest() : void
      {
         trace("发送红包的请求");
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

