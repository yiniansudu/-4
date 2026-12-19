package controllers.battle
{
   import com.game.engine.battle.interfaces.ICollide;
   import models.managers.BattleModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   
   public class ClearAllMonster extends SimpleCommand
   {
      
      public function ClearAllMonster()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:Boolean = false;
         if(param1.getBody() && param1.getBody().boss == 1)
         {
            _loc2_ = true;
         }
         var _loc3_:Vector.<ICollide> = new Vector.<ICollide>();
         _loc3_ = _loc3_.concat(BattleModelManager.getIns().getCamp2());
         for each(var _loc4_:Entity in _loc3_)
         {
            if(_loc4_.getType() == "monster")
            {
               if(PlayerEntity(_loc4_).userVo)
               {
                  if(PlayerEntity(_loc4_).userVo.boss == 0)
                  {
                     PlayerEntity(_loc4_).goToDieNoKillBySelf();
                  }
                  else if(_loc2_)
                  {
                     PlayerEntity(_loc4_).goToDieNoKillBySelf();
                  }
               }
            }
         }
      }
   }
}

