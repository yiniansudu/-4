package controllers
{
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AddRemoveItemCmd extends SimpleCommand
   {
      
      public function AddRemoveItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:UpdateVo = null;
         var _loc7_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc6_:String = param1.getType();
         "CMD_ADD_REMOVE_ITEM";
         var _loc5_:Object = param1.getBody();
         if(_loc5_.hasOwnProperty("removeItems"))
         {
            _loc7_ = 0;
            while(_loc7_ < _loc5_.removeItems.length)
            {
               _loc3_ = _loc5_.removeItems[_loc7_];
               _loc4_ = new UpdateVo();
               if(_loc3_.hasOwnProperty("id"))
               {
                  _loc2_ = int(_loc3_.num || _loc3_.count);
                  _loc4_.setItemId(_loc3_.id,_loc2_,2);
               }
               else
               {
                  _loc4_.setEntityIdId(_loc3_.entityId,_loc3_.num);
               }
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc4_);
               _loc7_++;
            }
         }
         if(_loc5_.hasOwnProperty("addItems"))
         {
            _loc7_ = 0;
            while(_loc7_ < _loc5_.addItems.length)
            {
               _loc3_ = _loc5_.addItems[_loc7_];
               _loc4_ = new UpdateVo();
               if(_loc3_.hasOwnProperty("id"))
               {
                  _loc2_ = int(_loc3_.num || _loc3_.count);
                  _loc4_.setItemId(_loc3_.id,_loc2_,0);
               }
               else
               {
                  _loc4_.itemVo = new ItemVo();
                  _loc4_.itemVo.buildFromObject(_loc3_.item);
                  _loc4_.itemVo.isNew = true;
               }
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc4_);
               _loc7_++;
            }
         }
      }
   }
}

