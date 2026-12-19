package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3200 extends MonsterEntity
   {
      
      private var _sons:Vector.<Entity>;
      
      private var _releaseSon:Boolean;
      
      private var _hided:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect4_2:SkillEntity;
      
      private var _eff4:Boolean;
      
      public function E3200()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(_effect4_2)
         {
            if(_effect4_2.deleted == false)
            {
               if(_effect4_2 && _effect4_2.nowAnimation && _effect4_2.nowAnimation.currentFrame >= 35)
               {
                  addEff4();
               }
            }
            else
            {
               show();
               _effect4_2 = null;
            }
         }
         if(_sons && _sons.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _sons.length)
            {
               if(_sons[_loc2_])
               {
                  if(_sons[_loc2_].isDie || _sons[_loc2_].deleted)
                  {
                     _sons.splice(_loc2_,1);
                     break;
                  }
               }
               _loc2_++;
            }
         }
         if(_sons && _sons.length == 0)
         {
            show();
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff4 = false;
         super.toAttack(param1);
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
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo.clone();
         }
         var _loc4_:Vector2D = this.position.clone();
         _loc4_.x = _loc4_.x + direction * 100;
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc4_ = _loc3_.position.clone();
         }
         var _loc2_:Vector2D = _loc4_.subtract(this.position);
         _loc2_ = _loc2_.normalize();
         var _loc1_:Number = _skillConfigVo3.shootSpeedX;
         _loc2_ = _loc2_.multiply(_loc1_);
         skillConfigVo.shootSpeedX = Math.abs(_loc2_.x);
         skillConfigVo.shootSpeedY = _loc2_.y;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         _eff4 = true;
         isReadyCanAI = false;
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         _releaseSon = false;
         _hided = false;
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = _skillConfigVo4.clone();
         _loc1_.summonMonster = -1;
         _effect4_2 = addSKillEntity("effect4_2",_loc1_,_loc2_,false,0);
         _effect4_2.body.shapes.at(0).filter.collisionGroup = 128;
         isReadyCanAI = false;
         display.visible = false;
      }
      
      private function show() : void
      {
         if(_hided)
         {
            _hided = false;
            toIdle();
            _sons = null;
            isReadyCanAI = true;
            _releaseSon = false;
            BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
            this._body.gravMass = 0;
            display.visible = true;
            if(_effect4_2)
            {
               if(this._body)
               {
                  this.bodyPosition.setxy(_effect4_2.position.x,_effect4_2.position.y - 90);
               }
               _effect4_2.destory();
               _effect4_2 = null;
            }
         }
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         super.handOnFloor(param1);
         if(_eff4)
         {
            isReadyCanAI = false;
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Point = null;
         if(!param1)
         {
            return;
         }
         if(currentActionState != 74)
         {
            super.checkZhaoHuan(param1);
         }
         if(currentActionState == 74 && _releaseSon == true)
         {
            _loc2_ = 100;
            _loc3_ = param1.summonCoord.clone();
            super.checkZhaoHuan(param1);
            param1 = param1.clone();
            param1.summonCoord = new Point(_loc3_.x,_loc3_.y - 100);
            super.checkZhaoHuan(param1);
            param1 = param1.clone();
            param1.summonCoord = new Point(_loc3_.x * -1,_loc3_.y);
            super.checkZhaoHuan(param1);
            param1 = param1.clone();
            param1.summonCoord = new Point(_loc3_.x * -1,_loc3_.y - 100);
            super.checkZhaoHuan(param1);
         }
      }
      
      private function addEff4() : void
      {
         if(_hided)
         {
            return;
         }
         _hided = true;
         _releaseSon = true;
         _nowAnimation.pause();
         if(_effect4_2.body)
         {
            _effect4_2.body.gravMass = _effect4_2.gravMass * 10;
         }
         _sons = new Vector.<Entity>();
         checkZhaoHuan(_skillConfigVo4);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _sons.push(param1);
      }
   }
}

