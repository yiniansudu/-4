package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3671 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var effect1_1:SkillEntity;
      
      private var effect1_1ChangeDir:Boolean;
      
      private var effect1ChangeDir:Boolean;
      
      private var _effect2Y:Number;
      
      private var effect3ChangePos:Boolean;
      
      private var _canZ:Boolean;
      
      public function E3671()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         _loc2_ = null;
         super.advanceTime(param1);
         if(this.currentActionState == 71)
         {
            if(this.body && effect1_1 && !effect1_1.deleted)
            {
               this._body.velocity = effect1_1.body.velocity;
               effect1_1.body.position.x = this.body.position.x;
               if(!this.effect1_1ChangeDir && this.getAnimationCurrentFrame() >= 33)
               {
                  this.effect1_1ChangeDir = true;
                  _loc2_ = this.devLocal_getTargetPos().subtract(this.position);
                  if(_loc2_.x > 0 && effect1_1.direction == -1)
                  {
                     effect1_1.reDir(1);
                  }
                  else if(_loc2_.x < 0 && effect1_1.direction == 1)
                  {
                     effect1_1.reDir(-1);
                  }
               }
               if(!this.effect1ChangeDir && this.getAnimationCurrentFrame() >= 47)
               {
                  this.effect1ChangeDir = true;
                  _loc2_ = this.devLocal_getTargetPos().subtract(this.position);
                  if(_loc2_.x > 0)
                  {
                     this.updateDirection(1);
                  }
                  else if(_loc2_.x < 0)
                  {
                     this.updateDirection(-1);
                  }
               }
            }
         }
         else if(this.currentActionState == 73)
         {
            if(this.getAnimationCurrentFrame() >= 16 && !this.effect3ChangePos)
            {
               this.effect3ChangePos = true;
               this.body.position.x = this.devLocal_getTargetPos().x;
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
         this.effect1_1ChangeDir = false;
         this.effect1ChangeDir = false;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(isNaN(_effect2Y))
         {
            _effect2Y = this.skillConfigVo.y;
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         this.effect3ChangePos = false;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Body = null;
         var _loc17_:BodyUserData = null;
         var _loc16_:Material = null;
         if(param1 == "effect1_1")
         {
            if(!param2.subs || param2.subs.length < 1)
            {
               throw new Error("找不到子技能",param2.name);
            }
            param2 = param2.subs[0];
         }
         else if(param1 == "effect2_1")
         {
            param3.y = this._effect2Y;
            param2.y = 0;
            param3.x = devLocal_getTargetPos().x;
         }
         else if(param1 == "effect4_1")
         {
            param10 = Skill3277_4;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect1_1")
         {
            this.effect1_1 = _loc14_;
         }
         else if(param1 == "effect4_1")
         {
            _loc14_.updateDirection(1);
            _loc15_ = Physics.Ins.createCircle2(new Rectangle(_loc14_.position.x,_loc14_.position.y,120,120),new Vec2());
            _loc15_.allowRotation = true;
            _loc17_ = new BodyUserData();
            _loc17_.entity = _loc14_;
            _loc17_.group = "monster";
            _loc15_.userData.data = _loc17_;
            _loc15_.velocity = new Vec2(param2.shootSpeedX * this.direction,param2.shootSpeedY);
            _loc16_ = new Material(2,0,0,1,0);
            _loc15_.shapes.at(0).material = _loc16_;
            _loc15_.shapes.at(0).filter.collisionGroup = 1;
            _loc15_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            Skill3277_4(_loc14_).add(_loc15_);
         }
         return _loc14_;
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
      
      override protected function hide(param1:Number) : void
      {
         GameFrame.juggler.delayCall(this.hideOver,1650);
         GameFrame.juggler.delayCall(this.destory,2145);
      }
      
      private function hideOver() : void
      {
         _canZ = true;
         checkZhaoHuan(dieSkillConfigVo);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_canZ == false)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
   }
}

