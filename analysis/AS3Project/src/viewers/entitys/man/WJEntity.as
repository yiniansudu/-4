package viewers.entitys.man
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.constants.GroupType;
   import models.managers.BattleModelManager;
   import models.managers.ManResourceManager;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Polygon;
   import utils.CBTypes;
   import utils.Physics;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.enemys.E3027;
   import viewers.entitys.man.skills.WJSkill5;
   
   public class WJEntity extends RoleEntity
   {
      
      private var _effect5_1:WJSkill5;
      
      private var _effect2_2:SkillEntity;
      
      private var _effect2_1:SkillEntity;
      
      private var _e3027:E3027;
      
      private var _effect4_1:Entity;
      
      private var entarget:Entity;
      
      private var _skill5Once:Boolean = false;
      
      private var _effect4_1Eff:SkillEntity;
      
      private var _eff5CanDodge:Boolean;
      
      private var _eff5JumpCan:Boolean;
      
      private var _effect51s:Vector.<WJSkill5> = new Vector.<WJSkill5>();
      
      private var _effect2VelFrame:int;
      
      public function WJEntity()
      {
         super();
         _maxAttak = 43;
      }
      
      override public function onCreateAfter() : void
      {
         var _loc3_:int = 0;
         var _loc1_:E3027 = null;
         super.onCreateAfter();
         var _loc2_:Vector.<Entity> = BattleModelManager.getIns().getPlayerByParentEid(this.userVo.entitieId);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_] as E3027;
            if(_loc1_)
            {
               SimpleTextLog.getIns().log2("前面已经放过了娃娃");
               _e3027 = _loc1_;
            }
            _loc3_++;
         }
      }
      
      override protected function hurt() : void
      {
         if(_actionState == 74)
         {
            if(_e3027)
            {
               _e3027.setToDie();
               _e3027 = null;
               _effect4_1 = null;
               if(_effect4_1Eff)
               {
                  _effect4_1Eff.destory();
                  _effect4_1Eff = null;
               }
            }
         }
         super.hurt();
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:int = userVo.keyBoard.getActionByKey(param1);
         if(!(_loc2_ == 71 && getAttacking() == false))
         {
            if(_loc2_ == 72 && getAttacking() == false)
            {
               if(_onGround == false)
               {
                  return;
               }
            }
            else if(_loc2_ == 74)
            {
               if(_effect4_1 || _e3027)
               {
                  return;
               }
               entarget = BattleModelManager.getIns().getManInNearView(this,[3027,3080,3081]);
               if(!entarget)
               {
                  SimpleTextLog.getIns().log("没有目标，不能放沙和尚这招.");
                  return;
               }
            }
            else if(_loc2_ == 75)
            {
               checkSill5();
               if(_onGround == false && _eff5JumpCan == false)
               {
                  return;
               }
               if(_skill5Once)
               {
                  if(_effect5_1 && _effect5_1.deleted == false)
                  {
                     return;
                  }
               }
            }
         }
         super.onKeyDown(param1);
      }
      
      private function checkSill5() : void
      {
         _eff5JumpCan = false;
         _eff5CanDodge = false;
         if(_manConfigVo.skills[ActionState.getName(75)])
         {
            if(getSkillConfigVo(75).isAwake)
            {
               if(getSkillConfigVo(75).id == 1107150)
               {
                  _eff5JumpCan = true;
               }
               else if(getSkillConfigVo(75).id == 1107250)
               {
                  _eff5CanDodge = true;
               }
            }
         }
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill3() : void
      {
         _body.gravMass = 0;
         _body.velocity.setxy(0,0);
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         var _loc1_:SkillConfigVO = this.skillConfigVo.clone();
         _loc1_.summonMonster = 0;
         _effect4_1Eff = addSKillEntity("effect4_1",_loc1_,this.position.clone(),false,0);
         if(skillConfigVo.id == 1107240)
         {
            _effect4_1Eff.nowAnimation.fps = 60;
         }
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         _effect5_1 = null;
         checkSill5();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(_actionState != 73)
         {
            _body.gravMass = _gravity;
         }
         if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 11 && !_effect2_1)
            {
               addEffect2_1();
            }
            else if(_nowAnimation.currentFrame >= 13 && !_effect2_2)
            {
               addEffect2_2();
            }
         }
         else if(_actionState == 721)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 4)
            {
               if(_effect2VelFrame < 1)
               {
                  _effect2VelFrame = 3;
               }
            }
         }
         else if(_actionState != 74)
         {
            if(_actionState == 75)
            {
               if(_nowAnimation.currentFrame >= 11 && !_effect5_1)
               {
                  addEffect5_1();
               }
            }
         }
         if(_effect4_1Eff)
         {
            if(_effect4_1Eff.deleted == false)
            {
               if(_effect4_1Eff.nowAnimation.currentFrame >= 35 && !_effect4_1)
               {
                  addEffect4_1();
               }
               else
               {
                  _effect4_1Eff.bodyPosition.y = this.bodyPosition.y + 40;
               }
            }
            else
            {
               _effect4_1Eff = null;
            }
         }
         if(_e3027)
         {
            if(_e3027.isDie || _e3027.deleted)
            {
               _e3027 = null;
               _effect4_1 = null;
            }
         }
         if(_effect2VelFrame > 0)
         {
            _effect2VelFrame = _effect2VelFrame - 1;
            maxVelocity.setxy(1300,100);
            updateBodyVelocity(new Vec2(this.direction * -1300,0));
            _nowAnimation.currentFrame;
            if(_effect2VelFrame <= 0)
            {
               maxVelocity.setxy(0,0);
               updateBodyVelocity(new Vec2(this.direction * 0,0));
            }
         }
      }
      
      private function addEffect4_1() : void
      {
         if(_e3027)
         {
            _effect4_1 = _e3027;
            _e3027.display.visible = true;
            _effect4_1Eff.destory();
            _effect4_1Eff = null;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 is E3027)
         {
            _e3027 = param1 as E3027;
            _e3027.display.visible = false;
            if(skillConfigVo.id == 1107140)
            {
               _e3027.setTarget(entarget,skillConfigVo.getRealLevel);
            }
            else
            {
               _e3027.setTarget(entarget,0);
            }
         }
      }
      
      private function addEffect2_1() : void
      {
         var _loc2_:Vector2D = new Vector2D(0,0);
         _loc2_ = this.position.clone();
         var _loc1_:SkillConfigVO = this.skillConfigVo.clone();
         _loc1_.shootTime = 0;
         _effect2_1 = addSKillEntity("effect2_1",_loc1_,_loc2_,false,0,2);
      }
      
      private function addEffect2_2() : void
      {
         var _loc1_:Vector2D = new Vector2D(0,0);
         _loc1_ = this.position.clone();
         _effect2_2 = addSKillEntity("effect2_2",this.skillConfigVo,_loc1_,true,this.userVo.campId,2);
      }
      
      private function addEffect5_1() : void
      {
         var _loc7_:int = 0;
         _loc7_ = _effect51s.length - 1;
         while(_loc7_ >= 0)
         {
            if(_effect51s[_loc7_].isDie || _effect51s[_loc7_].deleted)
            {
               _effect51s.splice(_loc7_,1);
            }
            _loc7_--;
         }
         if(_effect51s.length >= 3)
         {
            _effect51s.shift().destory();
         }
         var _loc4_:SkillConfigVO = _skillConfigVo.clone();
         _effect5_1 = new WJSkill5("effect5_1",_loc4_,10);
         _effect5_1.loop = true;
         _effect5_1.setUserVo(this.userVo,this.userVo.configVo);
         _effect5_1.setLayerIndex(this.layerIndex + 1);
         var _loc6_:Vector2D = new Vector2D(this.bodyPosition.x,this.position.y);
         var _loc2_:Rectangle = new Rectangle(_loc6_.x + _loc4_.x * direction,_loc6_.y + _loc4_.y,200,90);
         var _loc1_:Body = new Body(BodyType.DYNAMIC,new Vec2(_loc2_.x,_loc2_.y));
         _loc1_.allowRotation = false;
         var _loc5_:Polygon = new Polygon(Polygon.box(_loc2_.width,_loc2_.height));
         _loc1_.shapes.add(_loc5_);
         _loc1_.cbTypes.add(CBTypes.dropItemCbType);
         var _loc3_:BodyUserData = new BodyUserData();
         _loc3_.group = GroupType.EFFECT5_1;
         _loc3_.entity = _effect5_1;
         _loc1_.userData.data = _loc3_;
         _loc1_.space = Physics.Ins.space;
         _effect5_1.gravMass = _loc1_.gravMass;
         _loc1_.gravMass = 0;
         if(_eff5CanDodge)
         {
            _loc5_.filter.collisionGroup = 0;
         }
         else
         {
            _loc5_.filter.collisionGroup = 4096;
         }
         _loc5_.filter.collisionMask = userVo.ps;
         _loc5_.material.dynamicFriction = 0;
         _loc5_.material.staticFriction = 0;
         _effect5_1.setPhysicsBody(_loc1_);
         BattleMap.Ins.manContainer.addChild(_effect5_1.display);
         _loc6_ = _loc6_.clone();
         _loc6_.x = _loc6_.x + _loc4_.x * this.direction;
         _loc6_.y += _loc4_.y;
         _effect5_1.position = _loc6_;
         _effect5_1.setAssets(ManResourceManager.getIns().getResourceByManId(this.userVo.charID));
         _effect5_1.updateDirection(this.direction);
         GameFrame.juggler.add(_effect5_1);
         BattleModelManager.getIns().addEntity(_effect5_1,this.userVo.campId);
         _effect51s.push(_effect5_1);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _effect2_1 = null;
         _effect2_2 = null;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 72)
         {
            if(skillConfigVo.isAwake && skillConfigVo.id == 1107220)
            {
               _actionState = 721;
               updateAnimation();
               _nowAnimation.loop = false;
               return;
            }
         }
         else if(currentActionState == 721)
         {
            if(_body)
            {
               updateBodyVelocity(new Vec2(0,_body.velocity.y));
            }
            else
            {
               updateBodyVelocity(new Vec2(0,0));
            }
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(_actionState == 74)
         {
            if(skillConfigVo.id == 1107240)
            {
               param1 = 60;
            }
         }
         else if(_actionState == 72)
         {
            if(skillConfigVo.id == 1107220)
            {
               param1 = 60;
            }
         }
         super.updateAnimation(param1);
      }
      
      override public function handCollide(param1:BodyUserData) : void
      {
         super.handCollide(param1);
         if(_skill5Once)
         {
            if(param1.entity is WJSkill5 && WJSkill5(param1.entity).userVo.entitieId == this.userVo.entitieId)
            {
               _effect5_1.destory();
               _actionState = 751;
               updateAnimation();
               _nowAnimation.loop = false;
            }
         }
         else if(param1.entity is WJSkill5 && WJSkill5(param1.entity).userVo.entitieId == this.userVo.entitieId)
         {
            param1.entity.destory();
            if(!(currentActionState == 75 && nowAnimation.currentFrame < 8))
            {
               _actionState = 751;
               updateAnimation();
               _nowAnimation.loop = false;
            }
         }
      }
   }
}

