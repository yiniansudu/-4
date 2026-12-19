package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CatchHorseCmd extends SimpleCommand
   {
      
      public function CatchHorseCmd()
      {
         super();
         "cmdCatchHorse";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:String = "scene.animalHandler.catchHorse";
         SimpleTextLog.getIns().log("CatchHorseCmd rout=" + _loc3_);
         var _loc2_:RequestVO = new RequestVO(_loc3_,{
            "cType":param1.getBody().cType,
            "copyId":param1.getBody().copyId
         });
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
   }
}

