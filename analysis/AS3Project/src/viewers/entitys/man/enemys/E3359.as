package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3359 extends E3271
   {
      
      private var _xis:Vector.<Object> = new Vector.<Object>();
      
      private var _xi:Boolean;
      
      private var _fan:Boolean;
      
      public function E3359()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill5() : void
      {
         _xis.length = 0;
         _xi = false;
         _fan = false;
         super.skill5();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:Vec2 = null;
         var _loc5_:SkillConfigVO = null;
         var _loc8_:PlayerEntity = null;
         super.advanceTime(param1);
         if(currentActionState == 75)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 29 && _xi == false)
            {
               for each(var _loc7_:Object in _xis)
               {
                  _loc7_.man.display.visible = false;
                  resetHurtmanVel(_loc7_.man);
               }
               _xi = true;
            }
            else if(nowAnimation && nowAnimation.currentFrame >= 146 && _fan == false && _xi)
            {
               for each(var _loc3_:Object in _xis)
               {
                  _loc3_.man.display.visible = true;
                  _loc4_ = 120;
                  _loc6_ = new Vec2(_loc4_ * this.direction,-40);
                  _loc5_ = new SkillConfigVO();
                  _loc5_.stiff = 800;
                  _loc5_.targetMove = new Point(_loc4_,60);
                  PlayerEntity(_loc3_.man).simHurt(_loc5_);
                  GameFrame.juggler.delayCall(resetHurtman,800,_loc3_.man);
               }
               _fan = true;
            }
            for each(var _loc2_:Object in _xis)
            {
               _loc8_ = PlayerEntity(_loc2_.man);
               if(_loc8_.userVo.hp / _loc8_.userVo.hpMax <= 0.2 && _loc8_.userVo.hp > 0)
               {
                  _loc8_.userVo.updateHP(-_loc8_.userVo.hpMax,false);
               }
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
      
      override protected function onDie() : void
      {
         super.onDie();
         if(_xi && _xis)
         {
            try
            {
               for each(var _loc1_:Object in _xis)
               {
                  _loc1_.man.display.visible = true;
                  resetHurtman(_loc1_.man);
               }
            }
            catch(error:Error)
            {
            }
         }
         _fan = true;
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc6_:Vector2D = null;
         var _loc5_:Number = NaN;
         var _loc4_:int = 0;
         super.attacked(param1,param2,param3);
         if(param3 == this._skillConfigVo5)
         {
            param1.setInDu(true);
            _loc6_ = new Vector2D(this.position.x + this.direction * 50,this.position.y).subtract(param1.position);
            _loc5_ = _loc6_.length / 15 * 33 / 3;
            _loc4_ = _loc6_.x > 0 ? 1 : -1;
            _loc5_ *= _loc4_;
            _xis.push({
               "man":param1,
               "speed":_loc5_
            });
            param1.additionalOtherVelocity.setxy(_loc5_,0);
            param1.setYun(true);
         }
      }
   }
}

