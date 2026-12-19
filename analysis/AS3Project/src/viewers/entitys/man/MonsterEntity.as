package viewers.entitys.man
{
   import com.game.engine.character.ActionState;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.display.Sprite;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ManModelManager;
   import models.managers.NewGuidManager;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.skills.SkillMove;
   import models.skills.SkillParam;
   import models.skills.SkillTeleport;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   
   public class MonsterEntity extends RoleEntity
   {
      
      protected var _time:Number = 0;
      
      private var ztime:int = 0;
      
      protected var skillMove:SkillMove;
      
      public function MonsterEntity()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:SkillConfigVO = null;
         super.onCreateAfter();
         try
         {
            if(MonsterConfigVO(this._manConfigVo).appearSkill > 0)
            {
               _loc1_ = SkillModelManager.getIns().getSkillConfigVOByID(MonsterConfigVO(this._manConfigVo).appearSkill);
               if(_loc1_ && _loc1_.myBuff)
               {
                  BuffModelManager.getIns().createBuff(_loc1_.myBuff,[],1,this.userVo);
               }
            }
         }
         catch(error:Error)
         {
         }
         if(NewGuidManager.getIns().isVer2 && false && GameData.uid == 2002)
         {
         }
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(isDie)
         {
            return;
         }
         var _loc2_:String = ActionState.getName(param1);
         SimpleTextLog.getIns().log2("toAttack=",param1);
         if(param1 == 71 || param1 == 72 || param1 == 73 || param1 == 74 || param1 == 75 || param1 == 756)
         {
            toSkill(param1);
         }
         else
         {
            attack(param1);
         }
      }
      
      override protected function getMp(param1:int) : int
      {
         return 0;
      }
      
      override public function getType() : String
      {
         return this.userVo.type;
      }
      
      protected function superGetMp(param1:int) : int
      {
         return super.getMp(param1);
      }
      
      protected function superGetMpEnough(param1:int) : Boolean
      {
         return super.getMpEnough(param1);
      }
      
      public function floow(param1:Entity) : void
      {
         if(this._body)
         {
            this._body.position.setxy(param1.body.position.x,param1.body.position.y - 20);
         }
         this.updateDirection(param1.direction);
      }
      
      override protected function getMpEnough(param1:int) : Boolean
      {
         return true;
      }
      
      override protected function getWingTexture(param1:int, param2:Sprite) : void
      {
      }
      
      override public function toDie() : void
      {
         var _loc3_:PlayerEntity = null;
         var _loc4_:MonsterConfigVO = null;
         var _loc2_:UserVO = null;
         var _loc5_:Vector2D = null;
         var _loc1_:int = 0;
         super.toDie();
         if(_attackSkillConfigvo && this.userVo && _attackSkillConfigvo.isZhaoHuan && this.manConfigVo.friendlyAiId > 0)
         {
            _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(_attackUserVo.entitieId) as PlayerEntity;
            if(!_loc3_)
            {
               return;
            }
            if(_attackUserVo.charID != 2007)
            {
               return;
            }
            this.display.visible = false;
            _loc4_ = ManModelManager.getIns().getManById(this.manConfigVo.id,"monster") as MonsterConfigVO;
            _loc4_ = _loc4_.clone() as MonsterConfigVO;
            _loc2_ = UserVO.buildFrom(_loc4_);
            _loc2_.type = _loc4_.getType();
            _loc2_.charID = _loc4_.id;
            _loc2_.configVo = _loc4_;
            _loc2_.campId = 1;
            _loc2_.isRole = false;
            _loc2_.isPk = this.userVo.isPk;
            _loc2_.isQc = this.userVo.isQc;
            _loc2_.iszhaohuan = true;
            _loc5_ = this.position.clone();
            if(this._body)
            {
               _loc5_ = new Vector2D(this.bodyPosition.x,this.bodyPosition.y);
            }
            _loc1_ = -1;
            ApplicationFacade.getInstance().sendNotification("addMonster",{
               "userVo":_loc2_,
               "pos":_loc5_,
               "birthId":_loc1_,
               "parent":_loc3_,
               "buff":[],
               "scaleX":this.direction
            });
            BuffModelManager.getIns().createSummonBuf(_loc2_,_attackSkillConfigvo.summonBuff);
         }
      }
      
      public function toZhaoHuan(param1:PlayerEntity, param2:Number) : void
      {
         var _loc6_:MonsterConfigVO = null;
         var _loc4_:UserVO = null;
         var _loc5_:Array = null;
         var _loc7_:Vector2D = null;
         var _loc3_:int = 0;
         this.userVo.setHP(0);
         this.setToDie();
         if(this.userVo && this.manConfigVo.friendlyAiId > 0)
         {
            if(!param1)
            {
               return;
            }
            this.display.visible = false;
            _loc6_ = ManModelManager.getIns().getManById(this.manConfigVo.id,"monster") as MonsterConfigVO;
            _loc6_ = _loc6_.clone() as MonsterConfigVO;
            _loc4_ = UserVO.buildFrom(_loc6_);
            _loc4_.type = _loc6_.getType();
            _loc4_.charID = _loc6_.id;
            _loc4_.configVo = _loc6_;
            _loc4_.campId = 1;
            _loc4_.isRole = false;
            _loc4_.isPk = this.userVo.isPk;
            _loc4_.isQc = this.userVo.isQc;
            _loc4_.iszhaohuan = true;
            _loc4_.iszhaohuanByZhuoQu = true;
            _loc5_ = CommonConfig.zhuoQuSummonSurvivalTime.split(";");
            _loc4_.zhuoQuSummonSurvivalTime = Number(_loc5_[0]) + param2;
            _loc7_ = this.position.clone();
            if(this._body)
            {
               _loc7_ = new Vector2D(this.bodyPosition.x,this.bodyPosition.y);
            }
            _loc3_ = -1;
            ApplicationFacade.getInstance().sendNotification("addMonster",{
               "userVo":_loc4_,
               "pos":_loc7_,
               "birthId":_loc3_,
               "parent":param1,
               "buff":[],
               "scaleX":this.direction
            });
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.userVo && this.userVo.iszhaohuanByZhuoQu)
         {
            this._time += param1;
            if(this._time >= 1000)
            {
               this._time -= 1000;
               this.ztime += 1;
               if(this.ztime >= this.userVo.zhuoQuSummonSurvivalTime)
               {
                  this.goToDie();
                  return;
               }
            }
         }
         super.advanceTime(param1);
      }
      
      public function getHatredEntity() : PlayerEntity
      {
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc1_)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
            if(!_loc1_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
            }
         }
         return _loc1_;
      }
      
      public function getPlayer() : PlayerEntity
      {
         var _loc3_:PlayerEntity = null;
         var _loc1_:PlayerEntity = null;
         var _loc2_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p1.entitieId) as PlayerEntity;
         if(_loc2_ && _loc2_.isDie == false)
         {
            _loc3_ = _loc2_;
         }
         else if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p2.entitieId) as PlayerEntity;
            if(_loc1_ && _loc1_.isDie == false)
            {
               _loc3_ = _loc1_;
            }
         }
         return _loc3_;
      }
      
      public function getPlayer1() : PlayerEntity
      {
         var _loc2_:PlayerEntity = null;
         var _loc1_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p1.entitieId) as PlayerEntity;
         if(_loc1_ && _loc1_.isDie == false)
         {
            _loc2_ = _loc1_;
         }
         return _loc2_;
      }
      
      public function getPlayer2() : PlayerEntity
      {
         var _loc2_:PlayerEntity = null;
         var _loc1_:PlayerEntity = null;
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p2.entitieId) as PlayerEntity;
            if(_loc1_ && _loc1_.isDie == false)
            {
               _loc2_ = _loc1_;
            }
         }
         return _loc2_;
      }
      
      override public function getTargetPos() : Vector2D
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = this.position.clone();
         _loc2_ = this.getPlayer1();
         if(!_loc2_)
         {
            _loc2_ = getPlayer2();
         }
         if(_loc2_ && this.userVo.campId == _loc2_.userVo.campId)
         {
            _loc2_ = null;
         }
         if(!_loc2_)
         {
            _loc2_ = this.userVo.getHatredEntity();
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0 && !_loc2_)
         {
            _loc2_ = _loc1_[0];
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(RoleConfigVO(_loc2_.manConfigVo).targetCenter)
            {
               _loc3_.x += _loc2_.direction * RoleConfigVO(_loc2_.manConfigVo).targetCenter.x;
               _loc3_.y -= RoleConfigVO(_loc2_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc2_.manConfigVo).targetCenter.y == 0)
               {
                  _loc3_.y -= 20;
               }
            }
            else
            {
               _loc3_.y -= 20;
            }
            if(this.body)
            {
               _loc3_.y -= 10;
            }
         }
         return _loc3_;
      }
      
      override public function getTargetNoHidePos(param1:int = 25) : Vector2D
      {
         var _loc3_:PlayerEntity = null;
         var _loc4_:int = 0;
         var _loc5_:Vector2D = this.position.clone();
         if(param1 != 33)
         {
            _loc3_ = this.getPlayer1();
            if(_loc3_ && _loc3_.isHide)
            {
               _loc3_ = null;
            }
            if(!_loc3_)
            {
               _loc3_ = getPlayer2();
            }
            if(_loc3_ && _loc3_.isHide)
            {
               _loc3_ = null;
            }
            if(_loc3_ && this.userVo.campId == _loc3_.userVo.campId)
            {
               _loc3_ = null;
            }
         }
         if(!_loc3_)
         {
            _loc3_ = this.userVo.getHatredEntity();
         }
         if(_loc3_ && _loc3_.isHide)
         {
            _loc3_ = null;
         }
         var _loc2_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(!_loc3_)
            {
               _loc3_ = _loc2_[_loc4_];
            }
            if(_loc3_ && _loc3_.isHide)
            {
               _loc3_ = null;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            _loc5_ = _loc3_.position.clone();
            if(RoleConfigVO(_loc3_.manConfigVo).targetCenter)
            {
               _loc5_.x += _loc3_.direction * RoleConfigVO(_loc3_.manConfigVo).targetCenter.x;
               _loc5_.y -= RoleConfigVO(_loc3_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc3_.manConfigVo).targetCenter.y == 0)
               {
                  _loc5_.y -= 20;
               }
            }
            else
            {
               _loc5_.y -= 20;
            }
            if(this.body)
            {
               _loc5_.y -= 10;
            }
         }
         return _loc5_;
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Object = null;
         _loc2_ = null;
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toTeleport")
         {
            if(this.body)
            {
               _loc3_ = getTargetPos();
               if(_loc3_.y < 50)
               {
                  _loc3_.y = 50;
               }
               _loc2_ = JSON.parse(skillConfigVo.param).teleport;
               _loc2_.pos = _loc3_;
               new SkillTeleport(this,new SkillParam(_loc2_),null);
            }
         }
         else if(param1.frameLabel == "toMove")
         {
            _loc2_ = JSON.parse(skillConfigVo.param).toMove;
            if(_loc2_)
            {
               this.skillMove = new SkillMove(this,new SkillParam(_loc2_),skillConfigVo);
            }
         }
      }
      
      protected function toPauseAI() : void
      {
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         this.toIdle();
         this.isReadyCanAI = false;
      }
      
      protected function toResumeAI() : void
      {
         isReadyCanAI = true;
      }
   }
}

