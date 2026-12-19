package controllers.battle
{
   import com.game.engine.core.GameFrame;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import flash.utils.setTimeout;
   import models.managers.BattleModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   
   public class SlowPlayCmd extends SimpleCommand
   {
      
      public static var _inter:uint = 0;
      
      private var body:Object;
      
      public function SlowPlayCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(BattleModelManager.getIns().isTeam)
         {
            BattleMap.Ins.showSlowEff();
            setTimeout(clearSlowPlay2,3000);
            return;
         }
         if(_inter > 0)
         {
            return;
         }
         if(param1.getBody())
         {
            this.body = param1.getBody();
         }
         GameFrame.getCurrentFrame().stop();
         BattleMap.Ins.showSlowEff();
         _inter = setInterval(slowPlay,150);
         setTimeout(clearSlowPlay,3000);
      }
      
      private function clearSlowPlay2() : void
      {
         BattleMap.Ins.clearSlowEff();
      }
      
      private function clearSlowPlay() : void
      {
         clearInterval(_inter);
         _inter = 0;
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().start();
            BattleMap.Ins.clearSlowEff();
         }
      }
      
      private function slowPlay() : void
      {
         if(!GameFrame.getCurrentFrame())
         {
            clearSlowPlay();
            return;
         }
         GameFrame.getCurrentFrame().nextFrameByManual();
      }
   }
}

