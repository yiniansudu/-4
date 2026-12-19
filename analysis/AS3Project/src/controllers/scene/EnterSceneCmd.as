package controllers.scene
{
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EnterSceneCmd extends SimpleCommand
   {
      
      public function EnterSceneCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.enterScene",null);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
   }
}

