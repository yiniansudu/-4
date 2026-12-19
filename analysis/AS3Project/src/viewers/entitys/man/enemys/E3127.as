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
   
   public class E3127 extends MonsterEntity
   {
      
      private var _upDown:int = 1;
      
      private var _line:Sprite;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect2_2:SkillEntity;
      
      private var _son2:MonsterEntity;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3127()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:PlayerEntity = null;
         super.advanceTime(param1);
         if(_actionState == 71)
         {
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
                     _loc3_.x -= 100;
                  }
                  else
                  {
                     _loc3_.x += 100;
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
         if(_actionState == 72)
         {
            if(_line && _effect2_2 && _effect2_2.deleted == false)
            {
               _effect2_2.bodyPosition.setxy(_line.x,_line.y);
               if(_line.y >= 400)
               {
                  _line.visible = false;
               }
            }
         }
         else if(_actionState == 74)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 18)
            {
               if(!_son2)
               {
                  zaoHuan2();
               }
            }
         }
         if(_son2 && _son2.deleted)
         {
            _son2 = null;
         }
      }
      
      private function zaoHuan2() : void
      {
         checkZhaoHuan(_skillConfigVo4);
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
         this.body.gravMass = 0;
      }
      
      override protected function afterBuffYuanXian() : void
      {
         _buff_ba_ti = true;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_line)
         {
            _line = new Sprite();
            _line.graphics.lineStyle(1,16777215);
            _line.graphics.moveTo(0,-500);
            _line.graphics.lineTo(0,0);
            this.display.parent.addChildAt(_line,this.display.parent.getChildIndex(this.display));
         }
         _line.y = 0;
         _line.visible = true;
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
         TweenMax.to(_line,0.363,{"y":350});
         _line.x = this.position.x + _skillConfigVo2.x * this.direction;
         var _loc1_:Vector2D = this.position.clone();
         _loc1_.y = 0;
         _effect2_2 = addSKillEntity("effect2_3",_skillConfigVo2,_loc1_,true,this.userVo.campId,1,2,2,1000);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function skill4() : void
      {
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
      }
      
      override public function addSon(param1:Entity) : void
      {
         if(param1 is E3168)
         {
            _son2 = param1 as MonsterEntity;
         }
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

