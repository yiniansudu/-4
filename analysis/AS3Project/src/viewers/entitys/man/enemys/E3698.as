package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3698_4;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class E3698 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _attack2JumpFrame:int;
      
      public function E3698()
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
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
      }
      
      protected function onFrame(param1:FrameEvent) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(param1.frameLabel == "addbuff5")
         {
            _loc2_ = skillConfigVo.clone();
            _loc2_.myBuff = [41001401];
            BuffModelManager.getIns().createMyBuf(userVo,_loc2_);
         }
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc1_:SkillConfigVO = null;
         super.onBeginSkil();
         if(this.currentActionState == 42)
         {
            this._attack2JumpFrame = 8;
            _loc1_ = skillConfigVo.clone();
            _loc1_.shootSpeedX += 110;
            _loc1_.x += 10;
            _loc1_.y += -10;
            GameFrame.juggler.delayCall(addattack2_1,(_loc1_.shootFrame + 1) * 33,_loc1_);
            _loc1_ = skillConfigVo.clone();
            _loc1_.shootSpeedX += 220;
            _loc1_.x += 10;
            _loc1_.y += -10;
            GameFrame.juggler.delayCall(addattack2_1,(_loc1_.shootFrame + 1) * 33,_loc1_);
         }
      }
      
      private function addattack2_1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted || this.getCanNotAttack())
         {
            return;
         }
         var _loc2_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,this.position.clone(),true,this.userVo.campId);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         super.advanceTime(param1);
         if(currentActionState == 42)
         {
            if(this._attack2JumpFrame > 0)
            {
               this._attack2JumpFrame--;
               if(this._attack2JumpFrame <= 0)
               {
                  _loc2_ = new Vec2(0,-200);
                  updateBodyVelocity(_loc2_);
               }
            }
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!this._skillConfigVo1)
         {
            this._skillConfigVo1 = skillConfigVo;
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeffect2_1,561);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
         var _loc1_:Vector2D = this.getTarget();
         var _loc2_:Array = [[-86,-266,39],[7,-278,35],[86,-326,23],[114,-417,30]];
         GameFrame.juggler.delayCall(addeff3_1,33,_loc1_,_loc2_[0][0],_loc2_[0][1],_loc2_[0][2]);
         GameFrame.juggler.delayCall(addeff3_1,297,_loc1_,_loc2_[1][0],_loc2_[1][1],_loc2_[0][2]);
         GameFrame.juggler.delayCall(addeff3_1,528,_loc1_,_loc2_[2][0],_loc2_[2][1],_loc2_[0][2]);
         GameFrame.juggler.delayCall(addeff3_1,660,_loc1_,_loc2_[3][0],_loc2_[3][1],_loc2_[0][2]);
         GameFrame.juggler.delayCall(addeff3_2,858,_loc1_,_loc2_[0][0],_loc2_[0][1],_loc2_[0][2]);
         GameFrame.juggler.delayCall(addeff3_2,1122,_loc1_,_loc2_[1][0],_loc2_[1][1],_loc2_[0][2]);
         GameFrame.juggler.delayCall(addeff3_2,1353,_loc1_,_loc2_[2][0],_loc2_[2][1],_loc2_[0][2]);
         GameFrame.juggler.delayCall(addeff3_2,1518,_loc1_,_loc2_[3][0],_loc2_[3][1],_loc2_[0][2]);
      }
      
      private function addeff3_1(param1:Vector2D, param2:int, param3:int, param4:Number) : void
      {
         if(isDie || deleted || this.getCanNotReleaseSkillEntity())
         {
            return;
         }
         var _loc7_:SkillConfigVO = this._skillConfigVo3.clone();
         _loc7_.assetLink = ["effect3_1"];
         _loc7_.shootSpeedX = 4;
         _loc7_.shootTime = 825;
         _loc7_.arrow = 1;
         _loc7_.x = param2;
         _loc7_.y = param3;
         var _loc8_:Vector2D = new Vector2D(this.position.x + direction * 1,this.position.y);
         var _loc6_:Vector2D = param1.subtract(_loc8_);
         _loc6_.angle = param4 * 3.141592653589793 / 180;
         _loc7_.shootSpeedY = Math.sin(_loc6_.angle) * _loc7_.shootSpeedX;
         _loc7_.shootSpeedX = Math.abs(Math.cos(_loc6_.angle) * _loc7_.shootSpeedX);
         var _loc5_:SkillEntity = addSKillEntity(_loc7_.assetLink[0],_loc7_,_loc8_,false,0);
         _loc5_.display.rotation = _loc6_.angle2;
      }
      
      private function addeff3_2(param1:Vector2D, param2:int, param3:int, param4:Number) : void
      {
         if(isDie || deleted || this.getCanNotReleaseSkillEntity())
         {
            return;
         }
         var _loc7_:SkillConfigVO = this._skillConfigVo3.clone();
         _loc7_.shootThrough = 1;
         _loc7_.x = param2;
         _loc7_.y = param3;
         param1 = param1.clone();
         param1.x += direction * param2;
         var _loc8_:Vector2D = new Vector2D(this.position.x + direction * 1,this.position.y);
         var _loc6_:Vector2D = param1.subtract(_loc8_);
         _loc6_.angle = param4 * 3.141592653589793 / 180;
         _loc7_.shootSpeedY = Math.sin(_loc6_.angle) * _loc7_.shootSpeedX;
         _loc7_.shootSpeedX = Math.abs(Math.cos(_loc6_.angle) * _loc7_.shootSpeedX);
         var _loc5_:SkillEntity = addSKillEntity(_loc7_.assetLink[0],_loc7_,_loc8_,true,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         _loc5_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc5_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeffect4_1,561,-1);
         GameFrame.juggler.delayCall(addeffect4_1,561,1);
      }
      
      private function addeffect4_1(param1:int) : void
      {
         if(isDie || deleted || this.getCanNotReleaseSkillEntity())
         {
            return;
         }
         var _loc3_:SkillConfigVO = this._skillConfigVo4.clone();
         var _loc4_:Vector2D = this.getTarget();
         _loc4_.x = _loc4_.x + param1 * 330;
         var _loc2_:int = 2300;
         if(this.userVo.configVo.id == 3701)
         {
            _loc2_ = 470;
         }
         _loc4_.y = _loc2_;
         addSKillEntity(_loc3_.assetLink[0],_loc3_,_loc4_,false,this.userVo.campId,1,2,2,1,Skill3698_4,param1);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      private function addeffect2_1() : void
      {
         if(isDie || deleted || this.getCanNotReleaseSkillEntity())
         {
            return;
         }
         var _loc1_:int = 2300;
         if(this.userVo.configVo.id == 3701)
         {
            _loc1_ = 470;
         }
         var _loc2_:Vector2D = this.getTarget();
         _loc2_.y = _loc1_ - 2;
         var _loc3_:SkillConfigVO = this._skillConfigVo2.clone();
         _loc3_.shootSpeedX = _loc3_.shootSpeedY = 0;
         _loc3_.shootTime = 1650;
         _loc3_.shootFrame = -1;
         _loc3_.arrow = 0;
         addSKillEntity("effect2_4",_loc3_,_loc2_,true,0);
         var _loc4_:int = BattleModelManager.getIns().viewPort.y;
         GameFrame.juggler.delayCall(addeffect2_2,627,_loc2_.x - 160,_loc4_);
         GameFrame.juggler.delayCall(addeffect2_2,693,_loc2_.x - 80,_loc4_);
         GameFrame.juggler.delayCall(addeffect2_2,759,_loc2_.x,_loc4_);
         GameFrame.juggler.delayCall(addeffect2_2,825,_loc2_.x + 80,_loc4_);
         GameFrame.juggler.delayCall(addeffect2_2,891,_loc2_.x + 160,_loc4_);
      }
      
      private function addeffect2_2(param1:int, param2:int) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:Vector2D = this.getTarget();
         var _loc6_:Vector2D = new Vector2D(param1,param2);
         var _loc5_:SkillConfigVO = this._skillConfigVo2.clone();
         _loc5_.assetLink = ["effect2_2","effect2_3"];
         var _loc3_:SkillEntity = addSKillEntity(_loc5_.assetLink[0],_loc5_,_loc6_,true,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         _loc3_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      private function getTarget() : Vector2D
      {
         var _loc2_:PlayerEntity = null;
         _loc2_ = this.getPlayer();
         if(!_loc2_)
         {
            _loc2_ = this.userVo.getHatredEntity();
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0 && !_loc2_)
         {
            _loc2_ = _loc1_[0];
         }
         var _loc3_:Vector2D = this.position.clone();
         if(_loc2_)
         {
            _loc3_.x = _loc2_.position.x;
            _loc3_.y = _loc2_.position.y;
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
         }
         return _loc3_;
      }
   }
}

