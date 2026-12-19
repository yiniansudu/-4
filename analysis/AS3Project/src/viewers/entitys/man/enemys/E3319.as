package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3319 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect2_2:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect3_1:SkillEntity;
      
      private var _effect3_2:Boolean;
      
      private var _effect4_1:SkillEntity;
      
      public function E3319()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _effect3_2 = false;
         _effect3_1 = null;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 20)
            {
               addeff2_1();
            }
         }
         else if(currentActionState == 73)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 18)
            {
               addeffect3_1();
            }
            if(nowAnimation && nowAnimation.currentFrame >= 35)
            {
               addeffect3_2();
            }
         }
         if(_effect2_1 && _effect2_1.deleted)
         {
            addEff2_2();
         }
         if(_effect2_2 && _effect2_2.deleted)
         {
            if(this.body)
            {
               this.bodyPosition.setxy(_effect2_2.position.x,_effect2_2.position.y - 40);
            }
            _effect2_2 = null;
            _effect2_1 = null;
            toIdle();
         }
         if(_effect4_1 && _effect4_1.deleted)
         {
            if(this.body)
            {
               this.bodyPosition.setxy(_effect4_1.position.x,_effect4_1.position.y - 10);
               this.display.visible = true;
            }
            _effect4_1 = null;
            this.isUnbeatable = false;
            toIdle();
         }
         else if(_effect4_1 && _effect4_1.deleted == false)
         {
            if(this.isDie || this.deleted)
            {
               _effect4_1.destory();
               _effect4_1 = null;
            }
         }
         super.advanceTime(param1);
      }
      
      private function addeffect3_2() : void
      {
         var _loc5_:Vector2D = null;
         var _loc2_:SkillConfigVO = null;
         var _loc4_:int = 0;
         if(_effect3_2)
         {
            return;
         }
         _effect3_2 = true;
         var _loc3_:Array = [-100,-50,0,50,100];
         var _loc1_:Array = [0,150,300,450,600];
         MathUtil.randArr(_loc1_);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = this._effect3_1.position.clone();
            _loc5_.x = _loc5_.x + _loc3_[_loc4_];
            _loc2_ = _skillConfigVo3.clone();
            GameFrame.juggler.delayCall(eff32,_loc1_[_loc4_],_loc2_,_loc5_);
            _loc4_++;
         }
      }
      
      private function eff32(param1:SkillConfigVO, param2:Vector2D) : void
      {
         addSKillEntity("effect3_2",param1,param2,true,this.userVo.campId);
      }
      
      private function addeffect3_1() : void
      {
         if(_effect3_1)
         {
            return;
         }
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.y -= 364;
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc3_.x = _loc1_.position.x;
         }
         else
         {
            _loc3_.x += this.direction * 300;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo3.clone();
         _loc2_.shootTime = 1600;
         _loc2_.shootSpeedX = _loc2_.shootSpeedY = 0;
         _loc2_.assetLink = [];
         _loc2_.gravity = 0;
         _effect3_1 = addSKillEntity("effect3_1",_loc2_,_loc3_,true,0);
      }
      
      private function addeff2_1() : void
      {
         if(_effect2_1)
         {
            return;
         }
         var _loc4_:SkillConfigVO = this._skillConfigVo2.clone();
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += this.direction * 100;
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(_loc3_.x > this.position.x)
            {
               _loc3_.x -= 100;
            }
            else
            {
               _loc3_.x += 100;
            }
         }
         var _loc1_:Vector2D = _loc3_.subtract(this.position);
         _loc4_.shootSpeedX = Math.abs(_loc1_.x) / (_loc4_.shootTime / 1000) / 3;
         _effect2_1 = addSKillEntity("effect2_1",_loc4_,this.position.clone(),true,this.userVo.campId);
         _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
      
      private function addEff2_2() : void
      {
         if(_effect2_2)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo2.clone();
         _loc1_.shootTime = -1;
         _effect2_2 = addSKillEntity("effect2_2",_loc1_,_effect2_1.position.clone(),false,this.userVo.campId);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      override public function setToDie() : void
      {
         super.setToDie();
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Body = null;
         var _loc17_:BodyUserData = null;
         var _loc16_:Material = null;
         if(param1 == "effect4_1")
         {
            param7 = 100;
            param8 = 110;
            param3.y -= 20;
            this.display.visible = false;
            param10 = Skill3277_4;
            this.isUnbeatable = true;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect4_1")
         {
            _effect4_1 = _loc14_;
            _loc15_ = Physics.Ins.createCircle2(new Rectangle(_loc14_.position.x,_loc14_.position.y,200,140),new Vec2());
            _loc17_ = new BodyUserData();
            _loc17_.entity = null;
            _loc17_.group = "monster";
            _loc15_.userData.data = _loc17_;
            _loc15_.velocity = new Vec2(param2.shootSpeedX * this.direction,param2.shootSpeedY);
            _loc16_ = new Material(1,0,0,1,0);
            _loc15_.shapes.at(0).material = _loc16_;
            _loc15_.shapes.at(0).filter.collisionGroup = 1;
            _loc15_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            _loc15_.shapes.at(0).filter.fluidGroup = 0;
            _loc15_.shapes.at(0).filter.fluidMask = 0;
            _loc15_.gravMass = 0;
            Skill3277_4(_loc14_).add(_loc15_);
         }
         return _loc14_;
      }
   }
}

