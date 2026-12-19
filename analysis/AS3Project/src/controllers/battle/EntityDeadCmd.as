package controllers.battle
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import controllers.team2.TeamHorseModelManager;
   import flash.geom.Point;
   import models.constants.Const;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.managers.SoulStoneManager;
   import models.managers.UserModelManager;
   import models.vo.DropVO;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.skywars.SWManEntity;
   import nape.geom.Vec2;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.enemys.E3560;
   
   public class EntityDeadCmd extends SimpleCommand
   {
      
      public static var DeadPoint:Point;
      
      public function EntityDeadCmd()
      {
         super();
         "cmdEntityDead";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Vec2 = null;
         var _loc21_:Vector.<ICollide> = undefined;
         var _loc15_:int = 0;
         var _loc11_:MonsterEntity = null;
         var _loc19_:int = 0;
         var _loc13_:int = 0;
         var _loc12_:int = 0;
         var _loc14_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         _loc21_ = undefined;
         _loc15_ = 0;
         _loc11_ = null;
         var _loc7_:Boolean = false;
         var _loc6_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc3_:int = 0;
         var _loc20_:RequestVO = null;
         var _loc22_:Vector.<DropVO> = undefined;
         _loc20_ = null;
         SimpleTextLog.getIns().log2("Const.CMD_ENTITY_DEAD");
         var _loc23_:Entity = param1.getBody() as Entity;
         if(_loc23_.deleted == false)
         {
            _loc4_ = _loc23_.bodyPosition.copy();
         }
         var _loc18_:Point = _loc23_.display.localToGlobal(new Point());
         var _loc8_:UserVO = _loc23_.userVo;
         BuffModelManager.getIns().removeEntityBuffs(_loc8_.entitieId);
         SoulStoneManager.getIns().remove(_loc23_.Id);
         var _loc5_:Boolean = false;
         var _loc9_:Boolean = false;
         EventManager.emit("onEntityDead",_loc8_);
         if(_loc8_.type == "role" && _loc8_.isFriend == false)
         {
            RoleEntity(_loc23_).removeSkillTan();
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
            _loc8_.x = _loc23_.position.x;
            _loc8_.y = _loc23_.position.y;
            DeadPoint = new Point(_loc8_.x,_loc8_.y);
            _loc21_ = BattleModelManager.getIns().getCamp2();
            _loc15_ = 0;
            while(_loc15_ < _loc21_.length)
            {
               _loc11_ = _loc21_[_loc15_] as MonsterEntity;
               if(_loc11_)
               {
                  _loc11_.userVo.removeHatredByEid(_loc8_.entitieId);
               }
               _loc15_++;
            }
            BattleModelManager.getIns().removeEntityByUid(_loc23_.Id,false);
            if(RoleEntity(_loc23_).magicWeaponEntity)
            {
               BattleModelManager.getIns().removeEntityByUid(RoleEntity(_loc23_).magicWeaponEntity.Id,true);
            }
            if(RoleEntity(_loc23_).magicWeaponEntity2)
            {
               BattleModelManager.getIns().removeEntityByUid(RoleEntity(_loc23_).magicWeaponEntity2.Id,true);
            }
            if(_loc8_.isPk)
            {
               _loc8_.flagDead = true;
               if(_loc8_.parent)
               {
                  _loc8_.parent.flagDead = true;
               }
               if(_loc8_.children)
               {
                  _loc8_.children.flagDead = true;
               }
               if(_loc8_.campId == 1)
               {
                  _loc19_ = 0;
                  _loc13_ = 0;
                  while(_loc13_ < BattleModelManager.getIns().pkUser1.length)
                  {
                     if(BattleModelManager.getIns().pkUser1[_loc13_].isDie && BattleModelManager.getIns().pkUser1[_loc13_].flagDead)
                     {
                        _loc19_++;
                     }
                     _loc13_++;
                  }
                  if(_loc19_ == BattleModelManager.getIns().pkUser1.length)
                  {
                     facade.sendNotification("cmdMissionComplete",{"result":0});
                     return;
                  }
               }
               else
               {
                  EventManager.emit("onUserDead",_loc8_);
                  _loc12_ = int(BattleModelManager.getIns().pkUser2.length);
                  _loc14_ = 0;
                  while(_loc14_ < _loc12_)
                  {
                     if(BattleModelManager.getIns().pkUser2[_loc14_].isDie == false || BattleModelManager.getIns().pkUser2[_loc14_].flagDead == false)
                     {
                        return;
                     }
                     _loc14_++;
                  }
                  if(BattleMap.Ins.getImmedSend())
                  {
                     ApplicationFacade.getInstance().sendNotification("enterGateway",{
                        "battleId":0,
                        "down":0,
                        "objvo":{}
                     });
                  }
               }
               return;
            }
            if(_loc8_.isQc)
            {
               _loc2_ = 5;
               if(_loc8_.isMePk)
               {
                  _loc2_ = 4;
               }
               facade.sendNotification("qcCmdBattleExit",{"res":_loc2_});
            }
            if(BattleModelManager.getIns().levelInfo.directResurrection > 0)
            {
               _loc10_ = BattleModelManager.getIns().levelInfo.directResurrection;
               BattleModelManager.getIns().levelInfo.directResurrection = _loc10_ - 1;
               facade.sendNotification("CMD_REVIVE_PLAYER",{
                  "pNum":_loc8_.ps,
                  "directResurrection":true
               });
               EventManager.emit("onUserDead",_loc8_);
               return;
            }
            if(_loc8_.isFixed)
            {
               if(UserModelManager.getIns().playerUserVo1.ps == _loc8_.ps)
               {
                  UserModelManager.getIns().playerUserVo1.isDie = true;
                  UserModelManager.getIns().playerUserVo1.children.isDie = true;
                  UserModelManager.getIns().playerUserVo1.x = _loc8_.x;
                  UserModelManager.getIns().playerUserVo1.y = _loc8_.y;
               }
               if(UserModelManager.getIns().playerUserVo2 && UserModelManager.getIns().playerUserVo2.ps == _loc8_.ps)
               {
                  UserModelManager.getIns().playerUserVo2.isDie = true;
                  UserModelManager.getIns().playerUserVo2.children.isDie = true;
                  UserModelManager.getIns().playerUserVo2.x = _loc8_.x;
                  UserModelManager.getIns().playerUserVo2.y = _loc8_.y;
               }
            }
            if(UserModelManager.getIns().playerUserVo1.isDie || UserModelManager.getIns().getShip(1).isDie)
            {
               _loc5_ = true;
            }
            if(UserModelManager.getIns().playerUserVo2 && UserModelManager.getIns().playerUserVo2.isDie)
            {
               _loc9_ = true;
            }
            else if(!UserModelManager.getIns().playerUserVo2)
            {
               _loc9_ = true;
            }
            if(UserModelManager.getIns().getShip(1).isDie)
            {
               _loc9_ = true;
            }
            if(BattleModelManager.getIns().levelInfo.isLegBoss())
            {
               _loc5_ = _loc9_ = true;
            }
            if(_loc5_ && _loc9_)
            {
               if(BattleModelManager.getIns().levelInfo.isQianShou())
               {
                  BattleMap.Ins.startDown();
                  return;
               }
               if(BattleModelManager.getIns().levelInfo.resurrection == 1)
               {
                  facade.sendNotification("CMD_CONTINUE_GAME");
               }
               else
               {
                  facade.sendNotification("cmdMissionComplete",{"result":0});
               }
            }
            if(TeamHorseModelManager.getIns().isPlaying)
            {
               if(TeamHorseModelManager.getIns().canRevive())
               {
                  facade.sendNotification("CMD_CONTINUE_GAME");
               }
               else
               {
                  facade.sendNotification("cmdMissionComplete",{"result":0});
               }
            }
            return;
         }
         if(_loc8_.type == "role" && _loc8_.isFriend == true)
         {
            _loc21_ = BattleModelManager.getIns().getCamp2();
            _loc15_ = 0;
            while(_loc15_ < _loc21_.length)
            {
               _loc11_ = _loc21_[_loc15_] as MonsterEntity;
               if(_loc11_)
               {
                  _loc11_.userVo.removeHatredByEid(_loc8_.entitieId);
               }
               _loc15_++;
            }
            BattleModelManager.getIns().removeEntityByUid(_loc23_.Id,false);
            if(RoleEntity(_loc23_).magicWeaponEntity)
            {
               BattleModelManager.getIns().removeEntityByUid(RoleEntity(_loc23_).magicWeaponEntity.Id,true);
            }
            if(RoleEntity(_loc23_).magicWeaponEntity2)
            {
               BattleModelManager.getIns().removeEntityByUid(RoleEntity(_loc23_).magicWeaponEntity2.Id,true);
            }
         }
         else
         {
            if(_loc8_.type == ManType.HORSE)
            {
               ApplicationFacade.getInstance().sendNotification("cmdRoleExitHorse",{"oldEntity":_loc23_});
               return;
            }
            if(_loc8_.type == "pet")
            {
               PetUserVO(_loc8_).petInfo.isDie = true;
               BehaviorManager.getIns().removeAIByEntity(_loc8_.entitieId);
               _loc8_.x = _loc23_.position.x;
               _loc8_.y = _loc23_.position.y;
            }
            else if(_loc8_.type == "npc")
            {
               BattleMap.Ins.OnNpcDead();
               return;
            }
         }
         if(_loc23_ is MonsterEntity || _loc23_ is SWManEntity)
         {
            _loc6_ = int(RoleEntity(_loc23_).birthId);
            BattleModelManager.getIns().removeMonsterByUid(_loc23_.Id,_loc6_);
            BehaviorManager.getIns().removeAIByEntity(_loc8_.entitieId);
            facade.sendNotification("createMonsterTrigger",{"birthId":_loc6_},"cmdEntityDead");
            if(RoleEntity(_loc23_).isKillBySelf == false && RoleEntity(_loc23_).isKillByDeadEntity == false)
            {
               if(RoleEntity(_loc23_).attackUserVo && RoleEntity(_loc23_).attackUserVo.isDie == false && RoleEntity(_loc23_).attackUserVo.getEquSkillByChen())
               {
                  if(RoleEntity(_loc23_).attackMan)
                  {
                     RoleEntity(_loc23_).attackMan.createEquChen();
                  }
               }
            }
            if(_loc8_.boss == 1)
            {
               _loc16_ = 0;
               _loc17_ = 0;
               try
               {
                  _loc3_ = int(_loc8_.record_dmages[2]);
                  _loc16_ = Math.round(_loc8_.record_dmages[0] / _loc3_ * 100000) / 100000 * 100;
                  _loc17_ = Math.round(_loc8_.record_dmages[1] / _loc3_ * 100000) / 100000 * 100;
                  SimpleTextLog.getIns().log2("uvo.record_dmages=",_loc8_.record_dmages);
               }
               catch(error:Error)
               {
               }
               _loc20_ = new RequestVO("scene.copyHandler.bossDead",{
                  "atk":_loc16_,
                  "skill":_loc17_
               });
               facade.sendNotification("cmdRequestServer",_loc20_);
            }
            if(_loc6_ > 0 && RoleEntity(_loc23_).isKillBySelf == false)
            {
               _loc22_ = BattleModelManager.getIns().getDrop(_loc8_.charID);
               if(_loc22_.length > 0)
               {
                  if(_loc23_ is E3560)
                  {
                     _loc4_.x -= _loc23_.direction * 60;
                     _loc4_.y += 110;
                  }
                  if(!_loc4_)
                  {
                     _loc4_ = Vec2.weak(_loc23_.position.x,_loc23_.position.y + 110);
                  }
                  facade.sendNotification("cmdDropItem",{
                     "drops":_loc22_,
                     "pos":new Vector2D(_loc4_.x,_loc4_.y - 100),
                     "gloPoint":_loc18_,
                     "isBoss":_loc8_.boss,
                     "charID":_loc8_.charID
                  });
               }
               facade.sendNotification(Const.NF_UPDATE_TASK_COPY,{
                  "charID":_loc8_.charID,
                  "drops":_loc22_
               });
               _loc7_ = BattleModelManager.getIns().monsterTotal == 0;
               SimpleTextLog.getIns().log2("剩余monsterTotal: " + BattleModelManager.getIns().monsterTotal,RoleEntity(_loc23_).manConfigVo.id);
               BattleModelManager.getIns().monsterTotal;
               if(_loc7_)
               {
                  facade.sendNotification("cmdStageClear");
                  if(BattleModelManager.getIns().levelInfo.isPetTrain())
                  {
                     _loc20_ = new RequestVO("scene.copyHandler.bossDead",null);
                     facade.sendNotification("cmdRequestServer",_loc20_);
                  }
               }
               else
               {
                  SimpleTextLog.getIns().log2("uvo.charID=" + _loc8_.charID,"bossId=" + BattleModelManager.getIns().levelInfo.bossId,BattleModelManager.getIns().levelInfo.clearType);
                  if(BattleModelManager.getIns().levelInfo.clearType == 2 || BattleModelManager.getIns().levelInfo.clearType == 3)
                  {
                     if(_loc8_.charID == BattleModelManager.getIns().levelInfo.bossId)
                     {
                        facade.sendNotification("cmdStageClear");
                     }
                  }
               }
            }
            BattleMap.Ins.onMonsterDead(_loc23_.userVo.configVo,param1.getType(),_loc23_.userVo,_loc23_ as ManEntity);
         }
      }
   }
}

