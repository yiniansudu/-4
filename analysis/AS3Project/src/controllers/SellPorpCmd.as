package controllers
{
   import models.managers.BattleModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SellPorpCmd extends SimpleCommand
   {
      
      public function SellPorpCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Array = param1.getBody() as Array;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_.bagType != 1)
            {
               BattleModelManager.getIns().sellItems(-1,_loc2_.entityId,1);
            }
            else
            {
               BattleModelManager.getIns().sellItems(_loc2_.itemId,null,_loc2_.num);
            }
            _loc4_++;
         }
      }
   }
}

