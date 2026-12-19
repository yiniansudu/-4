package controllers
{
   import models.vo.LandDataVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClickLandCmd extends SimpleCommand
   {
      
      public function ClickLandCmd()
      {
         super();
         "cmdLandClick";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:LandDataVO = param1.getBody() as LandDataVO;
         if(_loc2_.getCurrentState() == 0)
         {
            facade.sendNotification("cmdLandSeed",{"landData":_loc2_});
         }
         else if(_loc2_.getCurrentState() >= 1 && _loc2_.getCurrentState() < 4)
         {
            facade.sendNotification("cmdLandWater",{"landData":_loc2_});
         }
         else if(_loc2_.getCurrentState() == 4)
         {
            facade.sendNotification("cmdLandOperate",{
               "route":"scene.leagueHandler.getResultItem",
               "landData":_loc2_,
               "param":{}
            });
         }
         else if(_loc2_.getCurrentState() == 6)
         {
            facade.sendNotification("cmdLandOperate",{
               "route":"scene.leagueHandler.removeLandCD",
               "landData":_loc2_,
               "param":{}
            });
         }
         else if(_loc2_.getCurrentState() == 7)
         {
            facade.sendNotification("cmdLandLock",{"landData":_loc2_});
         }
      }
   }
}

