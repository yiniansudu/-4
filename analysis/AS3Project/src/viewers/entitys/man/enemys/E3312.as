package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3312 extends MonsterEntity
   {
      
      private static const P1:Array = [100,200,300];
      
      private static const P2:Array = [900,1000,1100];
      
      private var _eff1:Boolean;
      
      private var _eff2:Boolean;
      
      private var _nowP:int = 1;
      
      public function E3312()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff1 = false;
         _eff2 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 71)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 60)
            {
               addeff1();
            }
         }
         else if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 36)
            {
               addeff2();
            }
         }
         super.advanceTime(param1);
      }
      
      private function addeff1() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Number = NaN;
         var _loc2_:SkillConfigVO = null;
         if(_eff1)
         {
            return;
         }
         _eff1 = true;
         var _loc1_:Array = [65,62,67,70,66,73,74,71];
         var _loc5_:Vector.<Point> = new <Point>[new Point(117,-121),new Point(101,-110),new Point(88,-93),new Point(80,-72),new Point(79,-54),new Point(89,-35),new Point(105,-19),new Point(125,-10)];
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc4_] - 61;
            _loc2_ = skillConfigVo.clone();
            _loc2_.x = _loc5_[_loc4_].x;
            _loc2_.y = _loc5_[_loc4_].y;
            GameFrame.juggler.delayCall(addeff1_1,_loc3_ * 33,_loc2_);
            _loc4_++;
         }
      }
      
      private function addeff1_1(param1:SkillConfigVO) : void
      {
         var _loc2_:Vector2D = this.position.clone();
         addSKillEntity(param1.assetLink[0],param1,_loc2_,true,this.userVo.campId);
      }
      
      private function addeff2() : void
      {
         var _loc8_:int = 0;
         var _loc7_:SkillConfigVO = null;
         var _loc3_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc1_:SkillEntity = null;
         var _loc2_:Body = null;
         var _loc5_:BodyUserData = null;
         var _loc4_:Material = null;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc9_:Number = 135;
         _loc8_ = 0;
         while(_loc8_ < 8)
         {
            _loc7_ = skillConfigVo.clone();
            _loc3_ = _loc7_.shootSpeedX;
            _loc6_ = _loc9_ * 3.141592653589793 / 180;
            _loc7_.shootSpeedX = Math.cos(_loc6_) * _loc3_;
            _loc7_.shootSpeedY = Math.sin(_loc6_) * _loc3_;
            _loc1_ = addSKillEntity(_loc7_.assetLink[0],_loc7_,this.position.clone(),true,this.userVo.campId,1,2,2,-1,Skill3277_4);
            _loc9_ += 36;
            _loc1_.updateDirection(1);
            _loc2_ = Physics.Ins.createCircle(new Rectangle(this.position.x,this.position.y,10,10));
            _loc2_.gravMass = 0;
            _loc5_ = new BodyUserData();
            _loc5_.entity = null;
            _loc5_.group = "monster";
            _loc2_.userData.data = _loc5_;
            _loc2_.velocity = new Vec2(_loc7_.shootSpeedX,_loc7_.shootSpeedY);
            _loc4_ = new Material(1,0,0,1,0);
            _loc2_.shapes.at(0).material = _loc4_;
            _loc2_.shapes.at(0).filter.collisionGroup = 1;
            _loc2_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            Skill3277_4(_loc1_).add(_loc2_);
            _loc8_++;
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 73)
         {
            settoNewPOs();
         }
         super.onAnimationPlayComplete();
      }
      
      private function settoNewPOs() : void
      {
         var _loc2_:Array = P1;
         if(_nowP == 2)
         {
            _loc2_ = P2;
         }
         var _loc3_:int = int(_loc2_[int(_loc2_.length * Math.random())]);
         var _loc1_:Point = new Point(_loc3_);
         if(this.body)
         {
            this.bodyPosition.setxy(_loc1_.x + this.screenRange.x,this.bodyPosition.y);
         }
         _nowP = _nowP + 1;
         if(_nowP > 2)
         {
            _nowP = 1;
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
   }
}

