package viewers.entitys.man.enemys
{
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3415 extends MonsterEntity
   {
      
      private var _eff1Offest:Vector2D = new Vector2D(947,-223);
      
      private var _line:Sprite;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      protected var _eff2EndPos:Vector2D = new Vector2D(144,286);
      
      private var _mc1:MovieClip;
      
      private var _pos1:Vector2D;
      
      private var _realPos:Vector2D = new Vector2D();
      
      public function E3415()
      {
         super();
         setEff2Endpos();
      }
      
      override protected function onAttacking() : void
      {
         if(currentActionState == 72)
         {
         }
         super.onAttacking();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Class = null;
         super.onNormalTextureReady();
         getRes();
         try
         {
            _loc1_ = AssetManager.getIns().getClass(_normalUrl,"mc_effect1");
            _mc1 = new _loc1_();
         }
         catch(error:Error)
         {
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
      
      protected function setEff2Endpos() : void
      {
      }
      
      override public function toAttack(param1:int) : void
      {
         _realPos.x = 0;
         _realPos.y = 0;
         _pos1 = null;
         if(_line)
         {
            _line.graphics.clear();
            _line.visible = false;
         }
         resetDir(param1);
         super.toAttack(param1);
      }
      
      protected function resetDir(param1:int) : void
      {
         if(param1 == 71)
         {
            updateDirection(1);
         }
         else if(param1 == 72)
         {
         }
      }
      
      override public function attack(param1:int = 41) : void
      {
         this._buff_ba_ti = false;
         super.attack(param1);
      }
      
      override protected function onDie() : void
      {
         if(_mc1 && this.display.parent && this.display.parent.contains(_mc1))
         {
            this.display.parent.removeChild(_mc1);
         }
         super.onDie();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(currentActionState != 71)
         {
            if(_mc1 && this.display.parent && this.display.parent.contains(_mc1))
            {
               this.display.parent.removeChild(_mc1);
            }
         }
         if(currentActionState == 71)
         {
            this._buff_ba_ti = true;
            setPosAfterEff1();
         }
         else if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= skillConfigVo.shootFrame)
            {
               moveTo();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function onGetabbPOS(param1:Bitmap, param2:Point) : void
      {
         if(_mc1 && currentActionState == 71)
         {
            param1.x = param2.x;
            param1.y = param2.y;
            if(!_pos1)
            {
               _pos1 = this.position.clone();
            }
            param1.x += _pos1.x;
            param1.y += _pos1.y;
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            setPosAfterEff1();
         }
         super.onAnimationPlayComplete();
      }
      
      protected function setPosAfterEff1() : void
      {
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:int = 0;
         var _loc1_:Vector2D = null;
         if(deleted || isDie)
         {
            return;
         }
         if(_mc1 && _mc1.mc)
         {
            _mc1.gotoAndStop(_nowAnimation.currentFrame + 1);
            _loc2_ = Number(_mc1.mc.x);
            _loc4_ = Number(_mc1.mc.y);
            _mc1.scaleX = this.direction;
         }
         if(_mc1 && this.display.parent && this.display.parent.contains(_mc1) == false)
         {
            _loc3_ = this.display.parent.getChildIndex(this.display);
            this.display.parent.addChildAt(_mc1,_loc3_);
            _mc1.x = this.position.x;
            _mc1.y = this.position.y;
         }
         if(this.body)
         {
            if(!_pos1)
            {
               _pos1 = this.position.clone();
            }
            _loc1_ = _pos1.clone();
            _loc1_.x = _loc2_;
            _loc1_.y = _loc4_;
            _realPos = _loc1_;
            _loc1_.x = _loc2_ * this.direction + _pos1.x;
            _loc1_.y = _loc4_ + _pos1.y - 20;
            this.bodyPosition.setxy(_loc1_.x,_loc1_.y);
         }
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         if(_mc1 && param1 == 71)
         {
            param1 = 1;
         }
         return super.getHBTextureByActionState(param1);
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo.clone();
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
      
      private function moveTo() : void
      {
         if(!_line)
         {
            _line = new Sprite();
            this.display.parent.addChildAt(_line,this.display.parent.getChildIndex(this.display));
         }
         else
         {
            _line.graphics.clear();
         }
         _line.graphics.lineStyle(1,16777215);
         _line.graphics.moveTo(this.position.x + this.direction * 35,this.position.y - 60);
         _line.graphics.lineTo(_eff2EndPos.x,_eff2EndPos.y - 60);
      }
      
      override public function destory() : void
      {
         if(_line)
         {
            _line.graphics.clear();
            _line.visible = false;
            _line = null;
         }
         if(_mc1 && this.display.parent && this.display.parent.contains(_mc1))
         {
            this.display.parent.removeChild(_mc1);
         }
         super.destory();
      }
   }
}

