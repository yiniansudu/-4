package controllers.battle.yaoyuan
{
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.LandDataVO;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.union.model.UnionModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   import viewers.container.YaoYuanBattleMap;
   
   public class LandOperateCmd extends SimpleCommand
   {
      
      private var requ:RequestVO;
      
      private var landData:LandDataVO;
      
      private var route:String;
      
      public function LandOperateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:RequestProxy = null;
         super.execute(param1);
         route = param1.getBody().route;
         landData = param1.getBody().landData as LandDataVO;
         var _loc2_:Object = param1.getBody().param;
         if(landData)
         {
            _loc2_.landNum = landData.id;
         }
         requ = new RequestVO(route,_loc2_,onCallBack);
         if(route == "scene.leagueHandler.wateringSeed" && _loc2_.type == 2)
         {
            _loc3_ = new RequestProxy();
            _loc3_.sendMessageSPW(route,onCallBack,_loc2_);
         }
         else
         {
            facade.sendNotification("cmdRequestServer",requ);
         }
      }
      
      private function onCallBack(param1:Object) : void
      {
         var _loc2_:YaoYuanBattleMap = null;
         var _loc3_:UpdateVo = null;
         if(param1.error)
         {
            facade.sendNotification("CMD_CODE_ERROR",param1.error);
         }
         if(param1.code == 200)
         {
            if(requ.route == "scene.leagueHandler.getResultItem" && landData)
            {
               if(landData.farmerInfo.userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
               {
                  facade.sendNotification("CMD_CODE_ERROR","该植物收获成功，已放入药园仓库中");
               }
            }
            else if(requ.route == "scene.leagueHandler.removeLand" && landData)
            {
               facade.sendNotification("CMD_CODE_ERROR","铲除成功");
            }
         }
         if(param1.hasOwnProperty("landInfo"))
         {
            UnionModelManager.getIns().landInfo.updateByCallBack(param1.landInfo,param1.time);
            _loc2_ = YaoYuanBattleMap(BattleMap.Ins);
            if(_loc2_)
            {
               _loc2_.refresh();
            }
         }
         var _loc4_:Boolean = true;
         if(param1.hasOwnProperty("storageInfo"))
         {
            UnionModelManager.getIns().personData.storageInfo = param1.storageInfo;
            if(param1.storageInfo != null)
            {
               _loc4_ = false;
            }
         }
         if(param1.code == 500)
         {
            _loc4_ = false;
         }
         else if(param1.code == 200 && param1.error)
         {
            _loc4_ = false;
         }
         if(_loc4_ && route == "scene.leagueHandler.getResultItem")
         {
            facade.sendNotification("CMD_CODE_ERROR","你已帮助他人收获该植物");
         }
         if(param1.hasOwnProperty("itemId"))
         {
            _loc3_ = new UpdateVo();
            _loc3_.itemId = param1.itemId;
            _loc3_.num = param1.count;
            _loc3_.type = 2;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
         }
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         param1;
      }
   }
}

