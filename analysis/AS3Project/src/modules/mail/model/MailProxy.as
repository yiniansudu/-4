package modules.mail.model
{
   import models.proxys.RequestProxy;
   import models.vo.MailVo;
   
   public class MailProxy extends RequestProxy
   {
      
      public static const NAME:String = "MailProxy";
      
      private var mailVo:MailVo;
      
      public function MailProxy(param1:String = null, param2:Object = null)
      {
         super("MailProxy",param2);
      }
      
      public function changeStatus(param1:Object) : void
      {
         mailVo = param1 as MailVo;
         if(mailVo.status == 0)
         {
            sendMessage("scene.mailHandler.changeMailStatus",changeStatusBack,{"mailId":mailVo.id});
         }
      }
      
      private function changeStatusBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("MAIL_UPDATE_STATUS");
         facade.sendNotification("UPDATE_MAIL");
      }
      
      public function getRewardAndRemoveMail(param1:Object) : void
      {
         mailVo = param1 as MailVo;
         sendMessage("scene.mailHandler.getAndRemoveMail",getRewardAndRemoveMailBack,{"mailId":mailVo.id});
      }
      
      private function getRewardAndRemoveMailBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("items"))
         {
            this.updateSaveData(param1);
         }
         else
         {
            alert(0,"邮件删除成功");
         }
         MailManager.getIns().removeData(mailVo.id);
         facade.sendNotification("MAIL_UPDATE_REMOVE");
      }
   }
}

