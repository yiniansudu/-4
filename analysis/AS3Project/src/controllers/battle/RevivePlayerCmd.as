package controllers.battle
{
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.players.UpdateVo;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   
   public class RevivePlayerCmd extends SimpleCommand
   {
      
      public function RevivePlayerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:RequestVO = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:RequestVO = null;
         var _loc4_:int = 0;
         "CMD_REVIVE_PLAYER";
         if(param1.getBody().pNum == 3)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc2_ = 2;
            }
            else
            {
               _loc2_ = 1;
            }
         }
         else
         {
            _loc2_ = 1;
         }
         if(param1.getBody().isPkBoss)
         {
            _loc5_ = 1;
            if(param1.getBody().timeup == false)
            {
               _loc5_ = 2;
            }
            _loc6_ = new RequestVO("scene.leagueBossHandler.resurgenceLeagueBoss",{"type":_loc5_},backFunction2);
            facade.sendNotification("cmdRequestServer",_loc6_);
            if(_loc5_ == 2)
            {
               _loc3_ = new RequestVO("scene.playerHandler.useItem1",{
                  "useNum":1,
                  "itemId":CommonConfig.resurrectionItem,
                  "pNum":1
               },backFunction3);
               facade.sendNotification("cmdRequestServer",_loc3_);
            }
         }
         else if(param1.getBody().hasOwnProperty("directResurrection"))
         {
            ContinueGameCmd.CREATED = false;
            _loc4_ = int(param1.getBody().pNum);
            reVive(_loc4_);
         }
         else if(param1.getBody().hasOwnProperty("vip") && param1.getBody().vip == true)
         {
            _loc6_ = new RequestVO("scene.playerFourthHandler.resurgence",{
               "useNum":_loc2_,
               "pNum":param1.getBody().pNum
            },backFunctionVip);
            facade.sendNotification("cmdRequestServer",_loc6_);
         }
         else
         {
            _loc6_ = new RequestVO("scene.playerHandler.useItem1",{
               "useNum":_loc2_,
               "itemId":CommonConfig.resurrectionItem,
               "pNum":param1.getBody().pNum
            },backFunction);
            facade.sendNotification("cmdRequestServer",_loc6_);
         }
      }
      
      private function backFunctionVip(param1:Object) : void
      {
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               ContinueGameCmd.CREATED = false;
               if(param1.hasOwnProperty("resurgenceNum"))
               {
                  RecordNewManager.getIns().resurgenceNum = param1.resurgenceNum;
               }
               if(param1.isFree)
               {
                  if(param1.pNum == 1)
                  {
                     reVive(1);
                  }
                  else if(param1.pNum == 2)
                  {
                     if(UserModelManager.getIns().playerUserVo2)
                     {
                        reVive(2);
                     }
                  }
                  else if(param1.pNum == 3)
                  {
                     reVive(1);
                     if(UserModelManager.getIns().playerUserVo2)
                     {
                        reVive(2);
                     }
                  }
                  return;
               }
            }
         }
         facade.sendNotification("cmdMissionComplete",{"result":0});
      }
      
      private function backFunction3(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               _loc2_ = new UpdateVo();
               _loc2_.type = 2;
               _loc2_.itemId = param1.itemId;
               _loc2_.num = param1.useNum;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
            }
         }
      }
      
      private function backFunction2(param1:Object) : void
      {
         var _loc2_:int = 0;
         facade.sendNotification("NF_LEG_BOSS_ROLE_REPLAY_COMPLETE");
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               ContinueGameCmd.CREATED = false;
               _loc2_ = 1;
               if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
               {
                  if(UserModelManager.getIns().playerUserVo2.isPKBoss)
                  {
                     _loc2_ = 2;
                  }
               }
               reVive(_loc2_);
            }
            else
            {
               CreateComponent.createAutoWarnBar("复活失败！",10);
            }
         }
         else
         {
            CreateComponent.createAutoWarnBar("复活失败！",10);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               ContinueGameCmd.CREATED = false;
               _loc2_ = new UpdateVo();
               _loc2_.type = 2;
               _loc2_.itemId = param1.itemId;
               _loc2_.num = param1.useNum;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
               if(param1.pNum == 1)
               {
                  reVive(1);
               }
               else if(param1.pNum == 2)
               {
                  if(UserModelManager.getIns().playerUserVo2)
                  {
                     reVive(2);
                  }
               }
               else if(param1.pNum == 3)
               {
                  reVive(1);
                  if(UserModelManager.getIns().playerUserVo2)
                  {
                     reVive(2);
                  }
               }
               return;
            }
         }
         facade.sendNotification("cmdMissionComplete",{"result":0});
      }
      
      private function reVive(param1:int) : void
      {
         BattleModelManager.getIns().resurrectionTime = BattleModelManager.getIns().resurrectionTime - 1;
         var _loc8_:int = int(UserModelManager.getIns()["playerUserVo" + param1].getCurrentUVO().x);
         var _loc6_:int = int(UserModelManager.getIns()["playerUserVo" + param1].getCurrentUVO().y);
         var _loc7_:int = UserModelManager.getIns().getCurretPlayerInfo().pMode;
         var _loc4_:int = BattleModelManager.getIns().nowScreen;
         if(BattleModelManager.getIns().levelInfo.resurrection == 1 && BattleModelManager.getIns().levelInfo.resurrectionPlace.length >= _loc4_)
         {
            if(BattleModelManager.getIns().levelInfo.isYunChuan())
            {
               _loc4_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().x / 1200 + 1;
            }
            _loc8_ = _loc6_ = -1;
            if(_loc7_ == 2 && _loc8_ == -1 && _loc6_ == -1)
            {
               if(!(UserModelManager.getIns().playerUserVo1.isDie && UserModelManager.getIns().playerUserVo2.isDie))
               {
                  if(UserModelManager.getIns().playerUserVo1.isDie && UserModelManager.getIns().playerUserVo2.isDie == false)
                  {
                     _loc8_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().x;
                     _loc6_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().y;
                  }
                  else if(UserModelManager.getIns().playerUserVo1.isDie == false && UserModelManager.getIns().playerUserVo2.isDie)
                  {
                     _loc8_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().x;
                     _loc6_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().y;
                  }
               }
            }
            if(BattleModelManager.getIns().levelInfo.isYunChuan())
            {
               _loc8_ = _loc6_ = -1;
            }
            if(_loc8_ == -1 && _loc6_ == -1)
            {
               _loc8_ = int(BattleModelManager.getIns().levelInfo.resurrectionPlace[_loc4_ - 1].x);
               _loc6_ = int(BattleModelManager.getIns().levelInfo.resurrectionPlace[_loc4_ - 1].y);
            }
            if(BattleModelManager.getIns().levelInfo && (BattleModelManager.getIns().levelInfo.id == 30 || BattleModelManager.getIns().levelInfo.id == 300))
            {
               if(BattleMap.Ins.HasBoss())
               {
                  if(UserModelManager.getIns().playerUserVo1.isDie)
                  {
                     _loc8_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().x;
                     _loc6_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().y;
                  }
                  if(_loc7_ == 2)
                  {
                     if(UserModelManager.getIns().playerUserVo1.isDie && UserModelManager.getIns().playerUserVo2.isDie)
                     {
                        _loc8_ = EntityDeadCmd.DeadPoint.x;
                        _loc6_ = EntityDeadCmd.DeadPoint.y;
                     }
                     else if(UserModelManager.getIns().playerUserVo1.isDie && UserModelManager.getIns().playerUserVo2.isDie == false)
                     {
                        _loc8_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().x;
                        _loc6_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().y;
                        if(UserModelManager.getIns().playerUserVo1.isPKBoss)
                        {
                           _loc8_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().x;
                           _loc6_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().y;
                        }
                     }
                     else if(UserModelManager.getIns().playerUserVo1.isDie == false && UserModelManager.getIns().playerUserVo2.isDie)
                     {
                        _loc8_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().x;
                        _loc6_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().y;
                        if(UserModelManager.getIns().playerUserVo2.isPKBoss)
                        {
                           _loc8_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().x;
                           _loc6_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().y;
                        }
                     }
                  }
               }
            }
         }
         else
         {
            if(_loc7_ == 2)
            {
               if(UserModelManager.getIns().playerUserVo1.isDie && UserModelManager.getIns().playerUserVo2.isDie)
               {
                  _loc8_ = EntityDeadCmd.DeadPoint.x;
                  _loc6_ = EntityDeadCmd.DeadPoint.y;
               }
               else if(UserModelManager.getIns().playerUserVo1.isDie && UserModelManager.getIns().playerUserVo2.isDie == false)
               {
                  _loc8_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().x;
                  _loc6_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().y;
                  if(UserModelManager.getIns().playerUserVo1.isPKBoss)
                  {
                     _loc8_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().x;
                     _loc6_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().y;
                  }
               }
               else if(UserModelManager.getIns().playerUserVo1.isDie == false && UserModelManager.getIns().playerUserVo2.isDie)
               {
                  _loc8_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().x;
                  _loc6_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().y;
                  if(UserModelManager.getIns().playerUserVo2.isPKBoss)
                  {
                     _loc8_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().x;
                     _loc6_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().y;
                  }
               }
            }
            if(UserModelManager.getIns().playerUserVo1.isPKBoss)
            {
               _loc6_ = 600;
            }
         }
         if(_loc6_ != -1)
         {
            _loc6_ -= 20;
         }
         ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":UserModelManager.getIns()["playerUserVo" + param1]});
         var _loc3_:UserVO = UserModelManager.getIns()["playerUserVo" + param1];
         var _loc5_:PetUserVO = _loc3_.currentPet as PetUserVO;
         _loc3_.x = _loc8_;
         _loc3_.y = _loc6_;
         _loc3_ = _loc3_.getCurrentUVO();
         _loc3_.x = _loc8_;
         _loc3_.y = _loc6_;
         var _loc2_:UserVO = _loc3_.currentPet;
         _loc3_.onStart();
         _loc3_.onBattle();
         if(_loc3_.parent)
         {
            _loc3_.parent.x = _loc8_;
            _loc3_.parent.y = _loc6_;
            _loc3_.parent.onStart();
            _loc3_.parent.onBattle();
         }
         else if(_loc3_.children)
         {
            _loc3_.children.x = _loc8_;
            _loc3_.children.y = _loc6_;
            _loc3_.children.onStart();
            _loc3_.children.onBattle();
         }
         else if(_loc3_.children2)
         {
            _loc3_.children2.x = _loc8_;
            _loc3_.children2.y = _loc6_;
            _loc3_.children2.onStart();
            _loc3_.children2.onBattle();
         }
         if(_loc8_ == -1 && _loc6_ == -1)
         {
            facade.removeMediator("BattleMapMediator");
            facade.removeMediator("BossBleedContainerMediator");
            BattleModelManager.getIns().init();
            BattleModelManager.getIns().resurrectionTime = BattleModelManager.getIns().levelInfo.resurrectionTime;
            BattleModelManager.getIns().buildDrops(BattleModelManager.getIns().enterCopyResponse);
            facade.sendNotification("NF_START_BATTLE");
            facade.sendNotification("nfPlayerInfoChange",UserModelManager.getIns().playerUserVo1);
            facade.sendNotification("nfPlayerInfoChange",UserModelManager.getIns().playerUserVo2);
         }
         else
         {
            if(_loc5_)
            {
               UserModelManager.getIns()["playerUserVo" + param1].currentPet = _loc5_;
               _loc5_.updateHP(_loc5_.hpMax,false);
            }
            if(_loc2_)
            {
               _loc3_.currentPet = _loc2_;
            }
            BattleMap.Ins.resetPlayerPos(_loc3_);
            BattleMap.Ins.createPlayer1(_loc3_,param1,false);
            BattleMap.Ins.checkResetBattleItem();
            BuffModelManager.getIns().createBuff([1000301],null,0,_loc3_);
            facade.sendNotification(Const.NF_UPDATE_KEY_SET);
            BuffSceneManager.getIns().Start(param1);
         }
      }
   }
}

