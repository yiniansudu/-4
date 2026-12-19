package controllers.battle
{
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   
   public class PauseResumeGameCmd extends SimpleCommand
   {
      
      public function PauseResumeGameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "cmdPauseResumeGame";
         if(BattleModelManager.getIns().levelInfo)
         {
            if(BattleModelManager.getIns().levelInfo.isQC())
            {
               return;
            }
         }
         var _loc2_:int = param1.getBody() as int;
         GameFrame.stage.focus = null;
         if(_loc2_ == 1 && param1.getType() != "")
         {
            if(GameFrame.getCurrentFrame())
            {
               GameFrame.getCurrentFrame().pause();
            }
            BattleMap.Ins.pause();
         }
         else
         {
            if(GameFrame.getCurrentFrame())
            {
               GameFrame.getCurrentFrame().resume();
            }
            if(BattleMap.Ins)
            {
               BattleMap.Ins.resume();
            }
         }
      }
   }
}

