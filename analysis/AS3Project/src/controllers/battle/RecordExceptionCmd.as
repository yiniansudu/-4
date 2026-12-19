package controllers.battle
{
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RecordExceptionCmd extends SimpleCommand
   {
      
      public function RecordExceptionCmd()
      {
         super();
         "cmdRecordException";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:String = "scene.playerSecondHandler.playerCheat";
         var _loc2_:RequestVO = new RequestVO(_loc3_,{"type":param1.getBody().type});
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
   }
}

