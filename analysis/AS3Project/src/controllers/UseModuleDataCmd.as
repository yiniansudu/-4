package controllers
{
   import models.vo.RequestVO;
   import modules.union.model.UnionModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UseModuleDataCmd extends SimpleCommand
   {
      
      public function UseModuleDataCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:RequestVO = null;
         "CMD_MODULE_DATA_REQUEST";
         var _loc3_:String = String(param1.getBody());
         var _loc2_:Object = {};
         if(_loc3_ == "league.leagueHandler.getLeagueInfo1")
         {
            if(UnionModelManager.getIns().unionId == "NONE" || UnionModelManager.getIns().unionId == null)
            {
               return;
            }
         }
         if(param1.getType() != null)
         {
            var _loc5_:String = param1.getType();
            if("vision" === _loc5_)
            {
               _loc2_.param = "vision";
            }
         }
         _loc4_ = new RequestVO(_loc3_,_loc2_,backFunction);
         facade.sendNotification("cmdRequestServer",_loc4_);
      }
      
      private function backFunction(param1:Object) : void
      {
         if(param1.leagueInfo)
         {
            UnionModelManager.getIns().setUnionData(param1.leagueInfo);
         }
         facade.sendNotification("CMD_MODULE_DATA_GET",param1);
      }
   }
}

