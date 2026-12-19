package controllers.battle
{
   import controllers.team2.TeamHorseModelManager;
   import models.GameData;
   import models.constants.Const;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   import viewers.entitys.man.PlayerEntity;
   
   public class ChangeProfessionCmd extends SimpleCommand
   {
      
      public function ChangeProfessionCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Object = null;
         var _loc8_:UserVO = null;
         var _loc5_:Object = null;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:PlayerEntity = param1.getBody() as PlayerEntity;
         if(_loc2_)
         {
            if(change(_loc2_) == false)
            {
               return;
            }
            _loc4_ = {
               "professionType":2,
               "pNum":_loc2_.userVo.ps
            };
            if(_loc2_.userVo.parent)
            {
               _loc4_.professionType = 1;
            }
         }
         else
         {
            _loc5_ = param1.getBody();
            _loc3_ = int(_loc5_.pNum);
            _loc7_ = int(_loc5_.type);
            _loc8_ = UserModelManager.getIns().getCurretPlayerInfo().getUserVoBypNum(_loc3_);
            if(GameData.playerIsInTown == false)
            {
               _loc8_ = _loc8_.getCurrentUVO();
               if(_loc8_.isPk == true || _loc8_.isQc == true)
               {
                  return;
               }
               _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(_loc8_.entitieId) as PlayerEntity;
               if(change(_loc2_) == false)
               {
                  return;
               }
            }
            else if(UserModelManager.canUseProfession(_loc8_.charID) == false)
            {
               CreateComponent.createAutoWarnBar("通关万妖穴后开启",3,101);
               return;
            }
            _loc4_ = {
               "professionType":_loc5_.type,
               "pNum":_loc5_.pNum
            };
         }
         if(BattleModelManager.getIns().levelInfo)
         {
            if(BattleModelManager.getIns().levelInfo.isPK() || BattleModelManager.getIns().levelInfo.isQC())
            {
               return;
            }
         }
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            return;
         }
         var _loc6_:RequestVO = new RequestVO("scene.playerThirdHandler.changeProfession",_loc4_,onBackFun);
         facade.sendNotification("cmdRequestServer",_loc6_);
      }
      
      private function change(param1:PlayerEntity) : Boolean
      {
         var _loc2_:UserVO = null;
         if(!param1)
         {
            return false;
         }
         _loc2_ = param1.userVo;
         if(_loc2_ && _loc2_.isRun)
         {
            CreateComponent.createAutoWarnBar("跑酷关卡不能切换心法");
            return false;
         }
         if(_loc2_.type == ManType.HORSE)
         {
            CreateComponent.createAutoWarnBar("乘骑状态无法切换心法");
            return false;
         }
         if(UserModelManager.canUseProfession(_loc2_.getRootUservo().charID) == false)
         {
            CreateComponent.createAutoWarnBar("通关万妖穴后开启",3,101);
            return false;
         }
         if(_loc2_.changeCD > 0)
         {
            CreateComponent.createAutoWarnBar("" + int(_loc2_.changeCD / 1000) + "秒后才能切换其他心法");
            return false;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isSLC())
         {
            CreateComponent.createAutoWarnBar("此关卡不能切换心法");
            return false;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isSummonCL())
         {
            CreateComponent.createAutoWarnBar("此关卡不能切换心法");
            return false;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isPantao())
         {
            CreateComponent.createAutoWarnBar("此关卡不能切换心法");
            return false;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isPKSelf())
         {
            return false;
         }
         BattleMap.Ins.ChangeProfession(param1);
         facade.sendNotification(Const.NF_UPDATE_KEY_SET,_loc2_.getRootUservo());
         return true;
      }
      
      private function onBackFun(param1:Object) : void
      {
         facade.sendNotification("NF_CHANGE_PROFESSION",param1);
      }
   }
}

