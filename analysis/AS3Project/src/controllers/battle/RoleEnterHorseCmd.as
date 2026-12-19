package controllers.battle
{
   import com.game.utils.Vector2D;
   import models.PropertyName;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.BuffVO;
   import models.vo.FightAttributeVO;
   import models.vo.HorseConfigVO;
   import models.vo.HorseVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseInfoVo;
   import models.vo.horse.HorseSkillVo;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class RoleEnterHorseCmd extends BattleCommand
   {
      
      public function RoleEnterHorseCmd()
      {
         super();
         "cmdRoleEnterHorse";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:UserVO = null;
         var _loc7_:Vector2D = null;
         var _loc13_:HorseVO = null;
         var _loc4_:HorseInfoVo = null;
         var _loc15_:HorseConfigVO = null;
         var _loc9_:FightAttributeVO = null;
         var _loc3_:SkillConfigVO = null;
         var _loc10_:int = 0;
         var _loc6_:HorseSkillVo = null;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isCanEnterHorse() == false)
         {
            return;
         }
         var _loc11_:Entity = param1.getBody().oldEntity as Entity;
         if(_loc11_)
         {
            _loc8_ = _loc11_.userVo;
         }
         var _loc2_:RoleEntity = param1.getBody().newEntity;
         var _loc12_:int = 1;
         if(param1.getType() == "Z")
         {
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(_loc8_.ps);
            if(!(_loc4_ && _loc4_.horseConfigVo.fatigue == 0))
            {
               return;
            }
            _loc13_ = new HorseVO();
            _loc15_ = _loc4_.horseConfigVo;
            _loc13_.buildFromObject(_loc15_.cloneToObject());
            _loc13_.userId = _loc8_.userId;
            _loc13_.experience = _loc4_.horseItemVo.exp;
            _loc13_.enterState = -1;
            _loc13_.entitieId = UserVO.EID;
            _loc9_ = _loc15_.fightConfig.clone();
            _loc15_ = ManModelManager.getIns().getManById(_loc4_.horseConfigVo.id,ManType.HORSE) as HorseConfigVO;
            _loc15_ = _loc15_.clone() as HorseConfigVO;
            _loc15_.fightConfig = _loc9_;
            if(_loc9_.xMove > _loc9_.xRun)
            {
               _loc9_.xRun = _loc9_.xMove;
            }
            for(var _loc14_:String in _loc15_.skills)
            {
               _loc3_ = _loc15_.skills[_loc14_];
               if(_loc14_.indexOf("effect") == 0 || _loc14_.indexOf("aoyiSkill") == 0)
               {
                  _loc3_.level = 0;
                  _loc3_.level2 = 10;
               }
               else
               {
                  _loc3_.level = 1;
                  _loc3_.level2 = 11;
               }
               _loc10_ = 0;
               while(_loc10_ < _loc4_.horseSkillVos.length)
               {
                  _loc6_ = _loc4_.horseSkillVos[_loc10_];
                  if(_loc3_.id == _loc6_.skillId)
                  {
                     _loc3_.level = _loc6_.level;
                     _loc3_.level2 = _loc6_.level + 10;
                     _loc3_.updateBuff();
                     break;
                  }
                  _loc10_++;
               }
               _loc3_.nowCD = 0;
            }
            _loc13_.configVo = _loc15_;
            _loc13_.type = ManType.HORSE;
            _loc13_.charID = _loc13_.configVo.id;
            _loc13_.fatigueMax = _loc4_.horseConfigVo.fatigueMax;
            _loc13_.fatigue = 0;
            _loc13_.ridingFatigue = _loc4_.horseConfigVo.ridingFatigue;
            _loc13_.ridingFatigue *= 1 + _loc8_.getSoulProperty(PropertyName.horseFatigue);
            _loc13_.reFatigue = _loc4_.horseConfigVo.reFatigue;
            _loc13_.canUse = true;
            _loc13_.hosrseInfo = _loc4_;
            _loc4_.horseVo = _loc13_;
            _loc7_ = _loc11_.position.clone();
            _loc12_ = _loc11_.direction;
         }
         else if(param1.getType() == "C")
         {
            _loc8_ = param1.getBody().user;
            _loc13_ = param1.getBody().horse;
            _loc7_ = param1.getBody().horsePos;
            _loc12_ = int(param1.getBody().horseDir);
         }
         else
         {
            _loc13_ = _loc2_.userVo as HorseVO;
            _loc7_ = _loc2_.position.clone();
            _loc12_ = _loc2_.direction;
         }
         _loc13_.updatePropertyByBuff(Math.floor(_loc8_.allsuckBlood * 0.3),"suckBlood");
         _loc13_.updatePropertyByBuff(Math.floor(_loc8_.allbackLash * 0.3),"backLash");
         BuffModelManager.getIns().removeEntityBuffs(_loc8_.entitieId);
         if(_loc11_)
         {
            BattleModelManager.getIns().removeEntityByUid(_loc11_.Id,true);
         }
         _loc13_.ps = _loc8_.ps;
         _loc13_.campId = _loc8_.campId;
         _loc13_.enterState = 1;
         _loc13_.parent = _loc8_;
         _loc13_.keyBoard = _loc13_.parent.keyBoard.clone();
         var _loc5_:uint = uint(_loc13_.keyBoard.getKeyCodeByAction(75));
         _loc13_.keyBoard.setKey(_loc5_,756);
         _loc13_.buff_gaiLiArr = new Vector.<BuffVO>();
         _loc13_.buff_gaiLiHurtArr = new Vector.<BuffVO>();
         _loc13_.entitieId = _loc8_.entitieId;
         _loc13_.ps = _loc8_.ps;
         _loc13_.userId = _loc8_.userId;
         if(param1.getType() != "C1")
         {
            if(_loc13_.hosrseInfo && _loc13_.hosrseInfo.horseItemVo.getWSSkill())
            {
               _loc13_.xp = CommonConfig.xpMax;
            }
         }
         if(_loc8_)
         {
            _loc8_.clearCheckDead();
            facade.sendNotification("nfSkillMode",{"user":_loc8_});
         }
         facade.sendNotification("nfChangeRole",_loc13_);
         facade.sendNotification("NF_CHANGE_PLAYER_TYPE",_loc13_);
         getBattleMap().roleEnter(_loc8_,_loc13_,_loc7_,_loc12_);
         facade.sendNotification(Const.NF_UPDATE_KEY_SET,_loc13_);
      }
   }
}

