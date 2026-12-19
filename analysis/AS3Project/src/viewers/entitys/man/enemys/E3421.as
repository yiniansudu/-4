package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3421 extends MonsterEntity
   {
      
      private var _eff2:Boolean;
      
      private var _line:Sprite;
      
      private var _eff2EndPos:Vector2D = new Vector2D(603,160);
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3421()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(_line)
         {
            _line.graphics.clear();
            _line.visible = false;
         }
         super.toAttack(param1);
      }
      
      override protected function skill2() : void
      {
         _eff2 = false;
         super.skill2();
      }
      
      override protected function skill4() : void
      {
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo.clone();
         }
         super.skill2();
         var _loc1_:Vector2D = _eff2EndPos.subtract(this.position);
         if(_loc1_.x < 0)
         {
            this.updateDirection(-1);
         }
         else if(_loc1_.x > 0)
         {
            this.updateDirection(1);
         }
         skillConfigVo.shootSpeedX = Math.abs(_loc1_.x) / (skillConfigVo.shootTime / 1000) / 3;
         skillConfigVo.shootSpeedY = _loc1_.y / (skillConfigVo.shootTime / 1000) / 3;
         if(_line)
         {
            _line.visible = true;
         }
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         if(_line)
         {
            _line.graphics.clear();
            _line.visible = false;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 20)
            {
               reSetPos();
            }
         }
         else if(currentActionState == 74)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 12)
            {
               moveTo();
            }
         }
         super.advanceTime(param1);
      }
      
      private function moveTo() : void
      {
         if(!_line)
         {
            _line = new Sprite();
            this.display.parent.addChildAt(_line,this.display.parent.getChildIndex(this.display));
         }
         _line.graphics.clear();
         _line.graphics.lineStyle(1,16777215);
         _line.graphics.moveTo(this.position.x + this.direction * 35,this.position.y - 80);
         _line.graphics.lineTo(_eff2EndPos.x,_eff2EndPos.y);
      }
      
      private function reSetPos() : void
      {
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
            if(body)
            {
               this.bodyPosition.x = _loc2_.x;
            }
         }
      }
      
      override public function destory() : void
      {
         if(_line)
         {
            _line.graphics.clear();
            _line.visible = false;
            _line = null;
         }
         super.destory();
      }
   }
}

