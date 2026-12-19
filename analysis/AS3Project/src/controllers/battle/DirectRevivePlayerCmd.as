package controllers.battle
{
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   
   public class DirectRevivePlayerCmd extends SimpleCommand
   {
      
      public function DirectRevivePlayerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_DirectRevivePlayerCmd";
         reVive(1);
         if(UserModelManager.getIns().playerUserVo2)
         {
            reVive(2);
         }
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
                  if(UserModelManager.getIns().playerUserVo2 && UserModelManager.getIns().playerUserVo2.isDie)
                  {
                     _loc8_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().x;
                     _loc6_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().y;
                  }
               }
            }
         }
         else if(_loc7_ == 2)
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
            BattleMap.Ins.createPlayer1(_loc3_,param1,false);
            BuffModelManager.getIns().createBuff([1000301],null,0,_loc3_);
            facade.sendNotification(Const.NF_UPDATE_KEY_SET);
            BuffSceneManager.getIns().Start(param1);
         }
      }
   }
}

