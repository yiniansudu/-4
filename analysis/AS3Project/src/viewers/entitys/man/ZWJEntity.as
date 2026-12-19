package viewers.entitys.man
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.shape.Circle;
   import viewers.entitys.Entity;
   import viewers.entitys.man.skills.ZWJSkill5;
   
   public class ZWJEntity extends RoleEntity
   {
      
      private var _effect3_1:SkillEntity;
      
      private var _effect5_3:ZWJSkill5;
      
      private var _effect5_3ShootPos:Vector.<Vector2D>;
      
      private var _effect5_3ShootRos:Vector.<Number>;
      
      private var _skill1:Boolean;
      
      public function ZWJEntity()
      {
         super();
         _maxAttak = 44;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(_effect3_1)
         {
            if(_effect3_1.isDie || _effect3_1.deleted)
            {
               toIdle();
               _effect3_1 = null;
            }
            else
            {
               getWingTexture(751,_effect3_1.nowAnimation);
               if(_wingEntity)
               {
                  _wingEntity.advanceTime(this.direction,_effect3_1.nowAnimation);
               }
               this.bodyPosition.set(_effect3_1.bodyPosition);
               if(this.keyControl.directionLR != 0 && _effect3_1.shootVel)
               {
                  _effect3_1.shootVel.x = Math.abs(_effect3_1.shootVel.x) * this.keyControl.directionLR;
                  _effect3_1.setVelocity(_effect3_1.shootVel.x,_effect3_1.shootVel.y);
               }
            }
         }
         if(_effect5_3 && _effect5_3.sk && _effect5_3.sk.deleted == false)
         {
            _effect5_3.sk.bodyPosition.setxy(this.bodyPosition.x,this.bodyPosition.y + 30);
         }
         if(_skill1 && currentActionState != 71)
         {
            _body.gravMass = _gravity;
            _skill1 = false;
         }
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:Entity = null;
         var _loc3_:int = userVo.keyBoard.getActionByKey(param1);
         if(!(_loc3_ == 71 && getAttacking() == false))
         {
            if(_loc3_ == 73 && getAttacking() == false)
            {
               if(_onGround == false)
               {
                  return;
               }
            }
            else if(_loc3_ == 75 && _effect5_3 && _effect5_3.isReady)
            {
               _loc2_ = BattleModelManager.getIns().getManInNearView(this,[]);
               _effect5_3.toAttack(_loc2_);
               _effect5_3 = null;
               toIdle();
               return;
            }
         }
         super.onKeyDown(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc1_:SkillConfigVO = _skillConfigVo;
         super.onBeginSkil();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(_actionState == 72)
         {
            if(skillConfigVo.id == 1105220)
            {
               param1 = 60;
            }
         }
         super.updateAnimation(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
         if(_effect5_3)
         {
            _effect5_3.destroy();
         }
         _effect5_3 = null;
      }
      
      override public function addSZSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null, param14:int = 0) : SkillEntity
      {
         if(param14 == 0 && _effect3_1)
         {
            _effect3_1.destory();
            _effect3_1 = null;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Circle = null;
         var _loc18_:int = 2;
         var _loc16_:int = 2;
         var _loc17_:Boolean = false;
         if(param13 && param13.isSzSkill)
         {
            _loc17_ = true;
         }
         if(_actionState == 73 && !_loc17_)
         {
            param3 = new Vector2D(this.bodyPosition.x,this.bodyPosition.y - 20);
            _loc18_ = 40;
            _loc16_ = 10;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,_loc18_,_loc16_,param9,param10,param11,param12,param13);
         if(_actionState == 73 && !_loc17_)
         {
            _loc18_ = 40;
            _loc16_ = 70;
            _effect3_1 = _loc14_;
            _loc14_.body.shapes.at(0).filter.collisionGroup = this.userVo.ps;
            _loc14_.body.shapes.at(0).filter.collisionMask = 0x0400 | 0x0800 | 0x4000 | 0x0100;
            _loc15_ = new Circle(_loc18_ / 2,new Vec2(0,30));
            _loc15_.filter.collisionGroup = this.userVo.ps;
            _loc15_.filter.collisionMask = 0x0400 | 0x0800 | 0x4000 | 0x0100;
            _loc14_.body.shapes.add(_loc15_);
            _loc14_.body.align();
         }
         return _loc14_;
      }
      
      override protected function skill1() : void
      {
         _body.gravMass = 0;
         _body.velocity.setxy(0,0);
         _skill1 = true;
         super.skill1();
      }
      
      override protected function skill5() : void
      {
         var _loc1_:Class = null;
         var _loc3_:MovieClip = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Sprite = null;
         super.skill5();
         if(!_effect5_3ShootPos)
         {
            getRes();
            _loc1_ = AssetManager.getIns().getClass(_normalUrl,"mc_effect5_3");
            _loc3_ = new _loc1_();
            _loc3_.gotoAndStop(35);
            _loc4_ = _loc3_.numChildren;
            _effect5_3ShootPos = new Vector.<Vector2D>();
            _effect5_3ShootRos = new Vector.<Number>();
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc2_ = _loc3_.getChildAt(_loc6_) as Sprite;
               if(_loc2_)
               {
                  _effect5_3ShootPos.push(new Vector2D(_loc2_.transform.matrix.tx,_loc2_.transform.matrix.ty));
                  _effect5_3ShootRos.push(_loc2_.rotation / 180 * 3.141592653589793);
               }
               _loc6_++;
            }
         }
         var _loc5_:Vector2D = this.position.clone();
         _effect5_3 = new ZWJSkill5(addSKillEntity("effect5_3",skillConfigVo,_loc5_,false,this.userVo.campId));
         _effect5_3.addShootPoins(_effect5_3ShootPos,_effect5_3ShootRos,_assetDict["ac"]["effect5_2"],_assetDict["ac"]["effect5_1"]);
         GameFrame.juggler.add(_effect5_3);
         if(userVo.isPk && userVo.campId != 1)
         {
            GameFrame.juggler.delayCall(pkShoot,3000);
         }
      }
      
      private function pkShoot() : void
      {
         handKey(userVo.keyBoard.getKeyCodeByAction(75),1);
         handKey(userVo.keyBoard.getKeyCodeByAction(75),0);
      }
   }
}

