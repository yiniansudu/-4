package controllers.battle
{
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   import viewers.container.BattleMapMediator;
   
   public class BattleCommand extends SimpleCommand
   {
      
      public function BattleCommand()
      {
         super();
      }
      
      public function getBattleMap() : BattleMap
      {
         var _loc1_:BattleMapMediator = facade.retrieveMediator("BattleMapMediator") as BattleMapMediator;
         if(_loc1_)
         {
            return _loc1_.getViewComponent() as BattleMap;
         }
         return null;
      }
   }
}

