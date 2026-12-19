package controllers
{
   import models.vo.players.UpdateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RemovePropCmd extends SimpleCommand
   {
      
      public function RemovePropCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:UpdateVo = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         "CMD_REMOVE_PROP";
         var _loc3_:Object = param1.getBody();
         if(_loc3_.hasOwnProperty("removeItems"))
         {
            _loc5_ = _loc3_.removeItems;
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc4_ = _loc5_[_loc6_];
               _loc2_ = new UpdateVo();
               if(_loc4_.hasOwnProperty("entityId"))
               {
                  _loc2_.entityId = _loc4_.entityId;
                  _loc2_.type = 1;
               }
               else
               {
                  _loc2_.itemId = _loc4_.id;
                  _loc2_.num = _loc4_.num;
                  if(_loc4_.count)
                  {
                     _loc2_.num = _loc4_.count;
                  }
                  _loc2_.type = 2;
               }
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
               _loc6_++;
            }
         }
         else if(_loc3_.hasOwnProperty("id"))
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemId = _loc3_.id;
            _loc2_.num = _loc3_.num;
            if(_loc3_.count)
            {
               _loc2_.num = _loc3_.count;
            }
            _loc2_.type = 2;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
      }
   }
}

