package controllers
{
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.FightSkillVo;
   import models.vo.players.UpdateVo;
   import modules.skill.utils.SkillConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UpdatePlayerInfoVoCmd extends SimpleCommand
   {
      
      private var playerInfoVo:PlayerInfoVO;
      
      private var updateVo:UpdateVo;
      
      private var pNum:int = 0;
      
      public function UpdatePlayerInfoVoCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:UserVO = null;
         "CMD_UPDATE_PLAYERINFOVO";
         playerInfoVo = UserModelManager.getIns().getCurretPlayerInfo();
         updateVo = param1.getBody() as UpdateVo;
         pNum = updateVo.type;
         if(pNum == 0)
         {
            if(playerInfoVo.hasOwnProperty(updateVo.key))
            {
               if(updateVo.isAddKey)
               {
                  var _loc3_:String = updateVo.key;
                  var _loc4_:Number = playerInfoVo[_loc3_] + updateVo.num;
                  playerInfoVo[_loc3_] = _loc4_;
               }
               else
               {
                  playerInfoVo[updateVo.key] = updateVo.num;
               }
            }
         }
         else if(pNum == 1)
         {
            if(updateVo.key == SkillConst.PASSIVITY)
            {
               updateUserVo(playerInfoVo.p1);
               if(UserModelManager.hasOpenProfession(playerInfoVo.p1.charID))
               {
                  updateUserVo(playerInfoVo.p1.children);
               }
            }
            else
            {
               if(updateVo.key == SkillConst.SKILL1)
               {
                  _loc2_ = playerInfoVo.p1;
               }
               else if(updateVo.key == SkillConst.SKILL2)
               {
                  _loc2_ = playerInfoVo.p1.children;
               }
               else if(updateVo.key == SkillConst.SKILL3)
               {
                  _loc2_ = playerInfoVo.p1.children2;
               }
               else
               {
                  _loc2_ = playerInfoVo.p1;
               }
               updateUserVo(_loc2_);
            }
         }
         else if(pNum == 2)
         {
            if(updateVo.key == SkillConst.PASSIVITY)
            {
               updateUserVo(playerInfoVo.p2);
               if(UserModelManager.hasOpenProfession(playerInfoVo.p2.charID))
               {
                  updateUserVo(playerInfoVo.p2.children);
               }
            }
            else
            {
               if(updateVo.key == SkillConst.SKILL1)
               {
                  _loc2_ = playerInfoVo.p2;
               }
               else if(updateVo.key == SkillConst.SKILL2)
               {
                  _loc2_ = playerInfoVo.p2.children;
               }
               else if(updateVo.key == SkillConst.SKILL3)
               {
                  _loc2_ = playerInfoVo.p2.children2;
               }
               else
               {
                  _loc2_ = playerInfoVo.p2;
               }
               updateUserVo(_loc2_);
            }
         }
         updateVo.destory();
         updateVo = null;
         facade.sendNotification("NF_ROLE_FIGHT_UPDATE");
      }
      
      private function updateUserVo(param1:UserVO) : void
      {
         var _loc3_:String = null;
         var _loc6_:Boolean = false;
         var _loc5_:int = 0;
         if(param1)
         {
            if(param1.hasOwnProperty(updateVo.key))
            {
               if(updateVo.isAddKey)
               {
                  var _loc7_:String = updateVo.key;
                  var _loc8_:Number = param1[_loc7_] + updateVo.num;
                  param1[_loc7_] = _loc8_;
               }
               else
               {
                  param1[updateVo.key] = updateVo.num;
               }
            }
            if(updateVo.fightSkillVo)
            {
               addFightSkill(updateVo.fightSkillVo,param1);
            }
            if(updateVo.itemVo)
            {
               _loc3_ = ItemVoManager.getIns().getPropPart(updateVo.itemVo.id);
               _loc6_ = playerInfoVo.hasBodyByPart(_loc3_,pNum);
               if(_loc6_)
               {
                  playerInfoVo.removeBodyByPart(_loc3_,pNum);
               }
               playerInfoVo.addBodyItemByVo(updateVo.itemVo,pNum);
               if(updateVo.itemVo.id.toString().substr(0,1) == "4")
               {
                  facade.sendNotification("NF_PLAYER_CHANGE_MAGIC_WEAPON",updateVo.type);
               }
            }
            if(updateVo.data.resetSkillIds)
            {
               for(var _loc4_:String in param1.configVo.awakeSkills)
               {
                  delete param1.configVo.awakeSkills[_loc4_];
               }
               for each(var _loc2_:FightSkillVo in param1.fightSkills)
               {
                  _loc5_ = 0;
                  while(_loc5_ < updateVo.data.resetSkillIds.length)
                  {
                     if(_loc2_.skillId == updateVo.data.resetSkillIds[_loc5_])
                     {
                        removeSkillLevel(_loc2_,param1);
                     }
                     _loc5_++;
                  }
               }
            }
            if(updateVo.data.type == SkillConst.REMOVE_AWAKEN)
            {
               removeSkillAwakeSkill(updateVo.data,param1);
            }
         }
      }
      
      private function addFightSkill(param1:FightSkillVo, param2:UserVO) : void
      {
         for each(var _loc3_:FightSkillVo in param2.fightSkills)
         {
            if(_loc3_.skillId == param1.skillId)
            {
               if(updateVo.data.isAwaken)
               {
                  _loc3_.awakeSkId = param1.awakeSkId;
                  _loc3_.awakeSkLev = param1.awakeSkLev;
               }
               else
               {
                  _loc3_.level += 1;
               }
               addSkillIdAndLevel(_loc3_,param2);
               return;
            }
         }
         pushSkill(param1,param2);
         addSkillIdAndLevel(param1,param2);
      }
      
      private function pushSkill(param1:FightSkillVo, param2:UserVO) : void
      {
         var _loc3_:FightSkillVo = new FightSkillVo();
         _loc3_.buildFromObject(param1.cloneToObject());
         param2.fightSkills.push(_loc3_);
      }
      
      private function removeSkillLevel(param1:FightSkillVo, param2:UserVO) : void
      {
         for each(var _loc3_:FightSkillVo in param2.fightSkills)
         {
            if(_loc3_.skillId == param1.skillId)
            {
               _loc3_.level = 0;
               _loc3_.awakeSkId = 0;
               _loc3_.awakeSkLev = 0;
               if(updateVo.key == SkillConst.SKILL1)
               {
                  param2.awakenPoint1 = 0;
               }
               else
               {
                  param2.awakenPoint2 = 0;
               }
               addSkillIdAndLevel(_loc3_,param2);
            }
         }
      }
      
      private function removeSkillAwakeSkill(param1:Object, param2:UserVO) : void
      {
         for each(var _loc3_:FightSkillVo in param2.fightSkills)
         {
            if(_loc3_.skillId == param1.skillId)
            {
               _loc3_.awakeSkId = 0;
               _loc3_.awakeSkLev = 0;
               for each(var _loc4_:SkillConfigVO in param2.configVo.skills)
               {
                  if(_loc4_.id == _loc3_.skillId)
                  {
                     _loc4_.awakeSKId = _loc3_.awakeSkId;
                     _loc4_.awakeSkLev = _loc3_.awakeSkLev;
                     _loc4_.updateBuff();
                     break;
                  }
               }
            }
         }
         for(var _loc5_:String in param2.configVo.awakeSkills)
         {
            delete param2.configVo.awakeSkills[_loc5_];
         }
         param2.awakenPoint1 = param1.awakenPoint1;
         param2.awakenPoint2 = param1.awakenPoint2;
      }
      
      private function addSkillIdAndLevel(param1:FightSkillVo, param2:UserVO) : void
      {
         for each(var _loc3_:SkillConfigVO in param2.configVo.skills)
         {
            if(_loc3_.id == param1.skillId)
            {
               _loc3_.awakeSKId = param1.awakeSkId;
               _loc3_.awakeSkLev = param1.awakeSkLev;
               _loc3_.level = param1.level;
               _loc3_.level2 = param1.level + 10;
               _loc3_.updateBuff();
               break;
            }
         }
         param2.updatePassiveSkill(param1.skillId,param1.level);
         facade.sendNotification(Const.NF_UPDATE_KEY_SET);
      }
   }
}

