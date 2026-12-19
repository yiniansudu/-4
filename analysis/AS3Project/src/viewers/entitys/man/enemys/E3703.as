package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class E3703 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _child:MonsterEntity;
      
      private var _phyDef:Number;
      
      private var isAttack3:Boolean;
      
      public function E3703()
      {
         super();
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         super.setAssets(param1);
         if(this._armature)
         {
            this._armature.addEventListener("animationFrameEvent",this.onFrame);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         this._time += param1;
         if(this._time >= 500)
         {
            this._time -= 500;
            if(this._child)
            {
               if(this._child.isDie || _child.deleted)
               {
                  this.userVo.phyDef += this._phyDef;
                  SimpleTextLog.getIns().log2("还原this.userVo.phyDef",this.userVo.phyDef);
                  this.userVo.protectedData.setValue("phyDef",this.userVo.phyDef);
                  this._child = null;
               }
            }
         }
         if(this.isAttack3 && this.currentActionState != 43)
         {
            this.isAttack3 = false;
            isReadyCanAI = true;
         }
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
      }
      
      protected function onFrame(param1:FrameEvent) : void
      {
         var _loc2_:Vector2D = null;
         if(param1.frameLabel == "teleport")
         {
            if(this.body)
            {
               _loc2_ = devLocal_getTargetPos();
               _loc2_.y -= 70;
               if(_loc2_.y < 100)
               {
                  _loc2_.y = 100;
               }
               if(this.direction == -1)
               {
                  _loc2_.x += 150;
                  if(_loc2_.x > this.screenRange.x + this.screenRange.width - 150)
                  {
                     _loc2_.x -= 150;
                     _loc2_.x -= 150;
                     this.updateDirection(1);
                  }
               }
               else if(this.direction == 1)
               {
                  _loc2_.x -= 150;
                  if(_loc2_.x < this.screenRange.x + 150)
                  {
                     _loc2_.x += 150;
                     _loc2_.x += 150;
                     this.updateDirection(-1);
                  }
               }
               this.body.position = new Vec2(_loc2_.x,_loc2_.y);
            }
         }
         else if(param1.frameLabel == "add_effect3_2")
         {
            this.addSkill32();
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!this._skillConfigVo1)
         {
            this._skillConfigVo1 = skillConfigVo;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo1.clone();
         _loc1_.shootSpeedY = 0;
         GameFrame.juggler.delayCall(addeffect1_1,297,_loc1_);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
      }
      
      override protected function skill4() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Vector2D = null;
         _loc2_ = 0;
         _loc3_ = null;
         _loc2_ = 0;
         _loc3_ = null;
         _loc2_ = 0;
         _loc3_ = null;
         _loc3_ = null;
         super.skill4();
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo4.clone();
         _loc1_.assetLink = ["effect4_5","effect4_1"];
         _loc1_.shootTime = 660;
         _loc3_ = this.position.clone();
         GameFrame.juggler.delayCall(this.addeffect4_5,33,_loc1_,_loc3_);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = this.position.clone();
            _loc3_.x += 1 * (200 + 200 * _loc2_);
            GameFrame.juggler.delayCall(this.addeffect4_5,33,_loc1_,_loc3_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = this.position.clone();
            _loc3_.x += -1 * (200 + 200 * _loc2_);
            GameFrame.juggler.delayCall(this.addeffect4_5,33,_loc1_,_loc3_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = this.position.clone();
            _loc3_.x += 1 * (300 + 200 * _loc2_);
            GameFrame.juggler.delayCall(this.addeffect4_5,1386,_loc1_,_loc3_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = this.position.clone();
            _loc3_.x += -1 * (300 + 200 * _loc2_);
            GameFrame.juggler.delayCall(this.addeffect4_5,1386,_loc1_,_loc3_);
            _loc2_++;
         }
         _loc3_ = this.position.clone();
         _loc3_.x += 100;
         GameFrame.juggler.delayCall(this.addeffect4_5,1386,_loc1_,_loc3_);
         _loc3_ = this.position.clone();
         _loc3_.x -= 100;
         GameFrame.juggler.delayCall(this.addeffect4_5,1386,_loc1_,_loc3_);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      private function addeffect4_5(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,null,1);
      }
      
      private function addeffect1_1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(param1.assetLink[0],param1,this.position.clone(),true,this.userVo.campId);
      }
      
      private function devLocal_getTargetPos() : Vector2D
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = this.position.clone();
         _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         if(!_loc2_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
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
                  _loc3_.y -= 60;
               }
            }
            else
            {
               _loc3_.y -= 60;
            }
            if(this.body)
            {
               _loc3_.y -= 10;
            }
         }
         return _loc3_;
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param1.id == this.protectSkillConfigVo.id)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            this.isAttack3 = true;
            toAttack(43);
         }
      }
      
      private function addSkill32() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Vector2D = devLocal_getTargetPos();
         _loc3_.y = 422;
         _loc3_.y -= 313;
         var _loc2_:SkillConfigVO = this._skillConfigVo3.clone();
         _loc2_.shootTime = 495;
         var _loc1_:SkillEntity = addSKillEntity("effect3_2",_loc2_,_loc3_,true,0);
         GameFrame.juggler.delayCall(this.addSkill33,858,_loc2_,_loc3_,90);
         _loc3_ = devLocal_getTargetPos();
         _loc3_.x -= 118;
         _loc3_.y = 422;
         _loc3_.y -= 313;
         _loc1_ = addSKillEntity("effect3_2",_loc2_,_loc3_,true,0);
         GameFrame.juggler.delayCall(this.addSkill33,858,_loc2_,_loc3_,75);
         _loc3_ = devLocal_getTargetPos();
         _loc3_.x += 118;
         _loc3_.y = 422;
         _loc3_.y -= 313;
         _loc1_ = addSKillEntity("effect3_2",_loc2_,_loc3_,true,0);
         GameFrame.juggler.delayCall(this.addSkill33,858,_loc2_,_loc3_,105);
      }
      
      private function addSkill33(param1:SkillConfigVO, param2:Vector2D, param3:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.addSkill34(param1,param2,param3);
      }
      
      private function addSkill34(param1:SkillConfigVO, param2:Vector2D, param3:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         param1 = param1.clone();
         if(param3 == 90)
         {
            param1.assetLink = ["effect3_3","effect3_5"];
         }
         else
         {
            param1.assetLink = ["effect3_3"];
         }
         param1.shootSpeedX = 600 * Math.cos(param3 / 180 * 3.141592653589793);
         param1.shootSpeedY = 600 * Math.sin(param3 / 180 * 3.141592653589793);
         param1.shootTime = 3000;
         param1.shootThrough = 1;
         param1.alone = 1;
         param1.arrow = 1;
         param1.buffId = [2012901];
         var _loc4_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,SkillArrowGround,1);
         _loc4_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc4_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override public function addSon(param1:Entity) : void
      {
         if(this._child)
         {
            this._child.goToDie();
         }
         SimpleTextLog.getIns().log2("this._phyDef====",this.userVo.phyDef);
         this._phyDef = this.userVo.phyDef * 0.2;
         this.userVo.phyDef -= this._phyDef;
         this.userVo.protectedData.setValue("phyDef",this.userVo.phyDef);
         super.addSon(param1);
         this._child = param1 as MonsterEntity;
         var _loc3_:SkillConfigVO = new SkillConfigVO();
         _loc3_.shootTime = 1000;
         _loc3_.summonMonster = -1;
         _loc3_.shootThrough = 1;
         _loc3_.x = _loc3_.y = 0;
         _loc3_.shootSpeedX = 0;
         _loc3_.shootSpeedY = 0;
         _loc3_.shootFrame = -1;
         var _loc2_:SkillEntity = addSKillEntity("effect5_1",_loc3_,param1.position.clone(),false,0,1,2,2,this.layerIndex + 20,null,1);
      }
   }
}

