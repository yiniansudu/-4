package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.ai.acs.WalkBackAI;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3392 extends MonsterEntity
   {
      
      private var _xis:Vector.<Object> = new Vector.<Object>();
      
      private var _xi:Boolean;
      
      private var _fan:Boolean;
      
      public function E3392()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         gogo();
      }
      
      private function gogo() : void
      {
         _AI = new WalkBackAI(this,null);
         this.toWalk();
      }
      
      override protected function onHurt() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_AI)
         {
            _AI.destroy();
            _AI = null;
            this.setVelocity(0,0);
         }
         super.onHurt();
      }
      
      override protected function buildIdle() : void
      {
         super.buildIdle();
         toWalk();
      }
      
      override public function clearStiff() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc6_:int = 0;
         var _loc1_:PlayerEntity = null;
         var _loc4_:Number = NaN;
         super.clearStiff();
         var _loc5_:Vector.<ICollide> = BattleModelManager.getIns().getCamp1();
         var _loc3_:int = 10000;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc1_ = _loc5_[_loc6_] as PlayerEntity;
            if(_loc1_)
            {
               _loc4_ = this.position.dist(_loc1_.position);
               if(_loc4_ < _loc3_)
               {
                  _loc3_ = _loc4_;
                  _loc2_ = _loc1_;
               }
            }
            _loc6_++;
         }
         if(_loc2_.position.x > this.position.x)
         {
            this.updateDirection(1);
         }
         else if(_loc2_.position.x < this.position.x)
         {
            this.updateDirection(-1);
         }
         toSkill(71);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 71)
         {
            gogo();
         }
      }
      
      override protected function skill1() : void
      {
         _xis.length = 0;
         _xi = false;
         _fan = false;
         super.skill1();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:PlayerEntity = null;
         var _loc4_:Vector2D = null;
         var _loc3_:SkillConfigVO = null;
         super.advanceTime(param1);
         if(currentActionState == 71)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 30 && _xis.length != 0 && _xi == false)
            {
               for each(var _loc2_:Object in _xis)
               {
                  _loc7_ = _loc2_.man;
                  _loc4_ = new Vector2D(this.position.x + this.direction * 50,this.position.y).subtract(_loc7_.position);
                  _loc7_.additionalOtherVelocity.setxy(_loc4_.x,0);
               }
            }
            if(nowAnimation && nowAnimation.currentFrame >= 35 && _xi == false)
            {
               for each(var _loc5_:Object in _xis)
               {
                  _loc5_.man.display.visible = false;
                  resetHurtmanVel(_loc5_.man);
               }
               _xi = true;
            }
            else if(nowAnimation && nowAnimation.currentFrame >= 90 && _fan == false && _xi)
            {
               for each(var _loc6_:Object in _xis)
               {
                  _loc6_.man.display.visible = true;
                  _loc3_ = new SkillConfigVO();
                  _loc3_.stiff = 800;
                  _loc3_.targetMove = new Point(Math.abs(200),60);
                  PlayerEntity(_loc6_.man).simHurt(_loc3_);
                  GameFrame.juggler.delayCall(resetHurtman,800,_loc6_.man);
               }
               for(var _loc8_:String in _xis)
               {
                  delete _xis[_loc8_];
               }
               _fan = true;
            }
         }
      }
      
      private function resetHurtmanVel(param1:PlayerEntity) : void
      {
         param1.additionalOtherVelocity.setxy(0,0);
      }
      
      private function resetHurtman(param1:PlayerEntity) : void
      {
         resetHurtmanVel(param1);
         param1.setYun(false);
         param1.setInDu(false);
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         param1.setInDu(true);
         var _loc6_:Vector2D = new Vector2D(this.position.x + this.direction * 50,this.position.y).subtract(param1.position);
         var _loc5_:Number = _loc6_.length / 1 * 33 / 3;
         var _loc4_:int = _loc6_.x > 0 ? 1 : -1;
         _loc5_ *= _loc4_;
         _xis.push({
            "man":param1,
            "speed":_loc5_
         });
         param1.additionalOtherVelocity.setxy(_loc5_,0);
         param1.setYun(true);
      }
      
      override public function destory() : void
      {
         if(!_fan)
         {
            _xi = false;
            for each(var _loc1_:Object in _xis)
            {
               _loc1_.man.display.visible = true;
               resetHurtman(_loc1_.man);
            }
            _fan = true;
         }
         super.destory();
      }
   }
}

