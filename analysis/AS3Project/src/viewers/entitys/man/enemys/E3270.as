package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import flash.display.Sprite;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3270 extends MonsterEntity
   {
      
      private var _upDown:int = 1;
      
      private var _line:Sprite;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect2_2:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skill3:Boolean;
      
      public function E3270()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _buff_ba_ti = false;
         _skill3 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:PlayerEntity = null;
         super.advanceTime(param1);
         if(_actionState == 71)
         {
            _buff_ba_ti = true;
            if(_upDown == 1 && _nowAnimation.currentFrame >= 12)
            {
               _upDown = 2;
               TweenMax.to(_line,0.33,{"y":0});
            }
            else if(_upDown == 2 && _nowAnimation.currentFrame >= 30)
            {
               _loc3_ = this.position.clone();
               _loc3_.x += this.direction * 100;
               _loc2_ = this.userVo.getHatredEntity();
               if(_loc2_)
               {
                  _loc3_ = _loc2_.position.clone();
                  if(_loc3_.x > this.position.x)
                  {
                     _loc3_.x -= 60;
                  }
                  else
                  {
                     _loc3_.x += 60;
                  }
               }
               if(_loc3_.x > screenRange.x + screenRange.width - 50)
               {
                  _loc3_.x = screenRange.x + screenRange.width - 50;
               }
               if(_loc3_.x < screenRange.x + 50)
               {
                  _loc3_.x = screenRange.x + 50;
               }
               _line.x = _loc3_.x;
               this.bodyPosition.x = _loc3_.x;
               this.bodyPosition.y = -100;
               _upDown = 0;
               TweenMax.to(_line,0.33,{"y":400});
               isUnbeatable = false;
            }
            else if(_upDown == 0 && _nowAnimation.currentFrame >= 41)
            {
               _upDown = -1;
               _line.y = 0;
               _body.gravMass = _gravity;
            }
            if(_upDown == 2)
            {
               _body.position.y -= 50;
            }
            if(_upDown == 0)
            {
               _body.position.y += 50;
            }
         }
         if(_actionState != 72)
         {
            if(_actionState == 73)
            {
               if(_nowAnimation && _nowAnimation.currentFrame >= 22)
               {
                  zaoHuan3();
               }
            }
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(!_skill3)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      private function zaoHuan3() : void
      {
         if(_skill3)
         {
            return;
         }
         _skill3 = true;
         checkZhaoHuan(_skillConfigVo3);
         checkZhaoHuan(_skillConfigVo3);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.x = this.position.x + this.direction * (Math.random() * 400 + 100);
         if(param1.x > this.screenRange.x + this.screenRange.width - 100)
         {
            param1.x = this.screenRange.x + this.screenRange.width - 100;
         }
         else if(param1.x < 50)
         {
            param1.x = 50;
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_line)
         {
            _line = new Sprite();
            _line.graphics.lineStyle(1,16777215);
            _line.graphics.moveTo(0,-500);
            _line.graphics.lineTo(0,0);
            this.display.parent.addChildAt(_line,this.display.parent.getChildIndex(this.display));
         }
         _line.x = this.position.x;
         _line.y = 0;
         _line.visible = true;
         TweenMax.to(_line,0.363,{"y":400});
         isUnbeatable = true;
         _upDown = 1;
         GameFrame.juggler.delayCall(checkDown,2000);
         this.body.gravMass = 0;
      }
      
      private function checkDown() : void
      {
         if(this.body && this.body.gravMass == 0 && _upDown != -1)
         {
            _upDown = -1;
            _body.gravMass = _gravity;
         }
      }
      
      override protected function afterBuffYuanXian() : void
      {
         _buff_ba_ti = true;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(eff2,363);
      }
      
      private function eff2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x += this.direction * 100;
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         _loc2_.y -= 100;
         var _loc3_:Vector2D = _loc2_.clone();
         _loc3_.x += 200;
         _effect2_2 = addSKillEntity("effect2_3",_skillConfigVo2,_loc3_,true,this.userVo.campId,1,2,2,1000,null,-1);
         _loc3_ = _loc2_.clone();
         _loc3_.x -= 200;
         _effect2_2 = addSKillEntity("effect2_3",_skillConfigVo2,_loc3_,true,this.userVo.campId,1,2,2,1000,null,1);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
      }
      
      override public function destory() : void
      {
         if(_line && _line.parent)
         {
            _line.parent.removeChild(_line);
         }
         _line = null;
         super.destory();
      }
   }
}

