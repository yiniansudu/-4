package modules.reportMessage
{
   import models.proxys.RequestProxy;
   import modules.BasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ReportMessageMediator extends BasicMediator
   {
      
      private var devLocal_viewer:ReportMessageModule;
      
      private var proxy:RequestProxy = new RequestProxy();
      
      private var uid:Number;
      
      private var index:int = 0;
      
      public function ReportMessageMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as ReportMessageModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn")
         {
            if(devLocal_viewer.canSend)
            {
               proxy.sendMessage("scene.playerHandler.zmreport",callBack,devLocal_viewer.paramData);
            }
         }
      }
      
      private function callBack(param1:Object) : void
      {
         proxy.alert(0,"举报成功");
         removeMySelf();
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CMD_CODE_ERROR");
         nameList.push("CLOSE_PERSON_SHOW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CMD_CODE_ERROR":
            case "CLOSE_PERSON_SHOW":
               break;
            default:
               return;
         }
         removeMySelf();
      }
      
      override public function onRemove() : void
      {
         proxy.onRemove();
         proxy = null;
         super.onRemove();
      }
   }
}

