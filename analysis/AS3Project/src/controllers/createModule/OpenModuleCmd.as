package controllers.createModule
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenModuleCmd extends SimpleCommand
   {
      
      public function OpenModuleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "OPEN_MODULE";
         var _loc4_:Object = param1.getBody();
         var _loc3_:String = _loc4_.openModule;
         var _loc2_:String = _loc4_.openModuleParam;
         if(_loc2_ == "-1")
         {
            _loc2_ = null;
         }
         if(_loc3_ == "shop")
         {
            facade.sendNotification("CMD_CREATE_SHOP",_loc2_);
         }
         else if(_loc3_ == "task")
         {
            facade.sendNotification("CMD_CREATE_TASK",_loc2_);
         }
         else if(_loc3_ == "refine")
         {
            facade.sendNotification("CMD_CREATE_REFINE",_loc2_);
         }
         else if(_loc3_ == "title")
         {
            facade.sendNotification("CMD_CREATE_TITLE",_loc2_);
         }
         else if(_loc3_ == "wing")
         {
            facade.sendNotification("CMD_CREATE_WING",_loc2_);
         }
         else if(_loc3_ == "skill")
         {
            facade.sendNotification("CMD_CREATE_SKILL",_loc2_);
         }
         else if(_loc3_ == "pet")
         {
            facade.sendNotification("CMD_CREATE_PET",_loc2_);
         }
         else if(_loc3_ == "horse")
         {
            facade.sendNotification("CMD_CREATE_HORSE",_loc2_);
         }
         else if(_loc3_ == "fashionTran")
         {
            facade.sendNotification("CMD_CREATE_FA_TRAN",_loc2_);
         }
         else if(_loc3_ == "sword")
         {
            facade.sendNotification("CMD_CREATE_SWORD",_loc2_);
         }
         else if(_loc3_ == "warehouse")
         {
            facade.sendNotification("CMD_CREATE_WAREHOUSE",_loc2_);
         }
         else if(_loc3_ == "mazeTwo")
         {
            facade.sendNotification("CMD_CREATE_MAZE_TWO",_loc2_);
         }
         else if(_loc3_ == "magicweapon")
         {
            facade.sendNotification("CMD_CREATE_MAGICWEAPON",_loc2_);
         }
         else if(_loc3_ == "stoneJoinMelt")
         {
            facade.sendNotification("CMD_CREATE_STONE_JOIN_MELT",_loc2_);
         }
         else
         {
            facade.sendNotification("CMD_CREATE_MODULE",_loc2_,_loc3_);
         }
      }
   }
}

