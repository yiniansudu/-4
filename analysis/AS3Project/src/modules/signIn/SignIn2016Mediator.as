package modules.signIn
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.utils.CreateComponent;
   
   public class SignIn2016Mediator extends MediatorBasic
   {
      
      private var _viewer:SignIn2016Module;
      
      public function SignIn2016Mediator(param1:String = null, param2:Object = null)
      {
         NAME = "SignIn2016Mediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as SignIn2016Module;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lq").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_lq":
               _loc3_ = new RequestVO("scene.playerFourthHandler.getEnterNumOne",{},backFun);
               facade.sendNotification("cmdRequestServer",_loc3_);
         }
      }
      
      private function backFun(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("领取成功");
         SignInModelManager.getIns().setData(param1);
         facade.sendNotification("CMD_GET_REWARD",param1);
         _viewer.update();
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lq").removeEventListener("click",onSendMessage);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

