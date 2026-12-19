package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class P2000530 extends PetEntity
   {
      
      private var _attack1_1:SkillEntity;
      
      private var _attack1_2:SkillEntity;
      
      public function P2000530()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         if(currentActionState == 41)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 19)
            {
               addAttack1_1();
            }
            if(_attack1_1 && _attack1_1.deleted)
            {
               addAttack1_2();
            }
            if(_attack1_2 && _attack1_2.deleted)
            {
               toIdle();
            }
         }
         else if(currentActionState == 71)
         {
            if(this.nowAnimation && this.nowAnimation.currentFrame >= 14 && this.nowAnimation.currentFrame <= 20)
            {
               _loc2_ = _body.velocity.copy();
               _loc2_.x = skillConfigVo.shootSpeedX * this.direction;
               _loc2_.y = 0;
               this.updateBodyVelocity(_loc2_);
            }
            else
            {
               this.updateBodyVelocity(Vec2.weak());
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function hurt() : void
      {
         if(_attack1_1)
         {
            _attack1_1.destory();
         }
         if(_attack1_2)
         {
            _attack1_2.destory();
         }
         _attack1_1 = null;
         _attack1_2 = null;
         super.hurt();
      }
      
      private function addAttack1_2() : void
      {
         if(_attack1_2)
         {
            return;
         }
         var _loc1_:SkillConfigVO = skillConfigVo;
         var _loc2_:Vector2D = this._attack1_1.position.clone();
         this.bodyPosition.setxy(_loc2_.x,this.bodyPosition.y);
         _attack1_2 = addSKillEntity("attack1_2",_loc1_,_loc2_,false,0);
      }
      
      private function addAttack1_1() : void
      {
         if(_attack1_1)
         {
            return;
         }
         var _loc4_:SkillConfigVO = skillConfigVo.subs[0];
         var _loc5_:Vector2D = this.position.clone();
         _loc5_.y = _loc5_.y - 30;
         _attack1_1 = addSKillEntity("attack1_1",_loc4_,_loc5_,true,this.userVo.campId,1,100,100,-1,Skill3277_4);
         _loc5_ = this.position.clone();
         var _loc1_:Body = Physics.Ins.createCircle(new Rectangle(_attack1_1.position.x,_loc5_.y - 50,50,50));
         _loc1_.gravMass = 0;
         var _loc3_:BodyUserData = new BodyUserData();
         _loc3_.entity = null;
         _loc3_.group = "monster";
         _loc1_.userData.data = _loc3_;
         _loc1_.velocity = new Vec2(_loc4_.shootSpeedX * this.direction,_loc4_.shootSpeedY);
         var _loc2_:Material = new Material(1,0,0,1,0);
         _loc1_.shapes.at(0).material = _loc2_;
         _loc1_.shapes.at(0).filter.collisionGroup = 1;
         _loc1_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         Skill3277_4(_attack1_1).add(_loc1_);
      }
      
      override public function toAttack(param1:int) : void
      {
         _attack1_1 = null;
         _attack1_2 = null;
         super.toAttack(param1);
      }
   }
}

