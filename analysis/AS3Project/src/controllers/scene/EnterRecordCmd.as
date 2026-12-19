package controllers.scene
{
   import com.game.engine.utils.SimpleTextLog;
   import models.vo.RecordVO;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.NoticeVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import utils.BrowserInfo;
   
   public class EnterRecordCmd extends SimpleCommand
   {
      
      public function EnterRecordCmd()
      {
         super();
         SimpleTextLog.getIns().log("EnterRecordCmd");
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:RecordVO = param1.getBody() as RecordVO;
         var _loc2_:NoticeVo = ItemVoManager.getIns().noticeVos[0];
         var _loc4_:Number = Number(_loc2_.ver.substr(1)) * 10;
         var _loc3_:RequestVO = new RequestVO("connector.entryHandler.entry",{
            "rid":_loc5_.rid,
            "ver":_loc4_,
            "userAgent":BrowserInfo.info
         });
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
   }
}

