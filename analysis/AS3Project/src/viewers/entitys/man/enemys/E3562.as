package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3562 extends MonsterEntity
   {
      
      private var _zaoHuan2:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _sons2:Vector.<Entity> = new Vector.<Entity>();
      
      private var _skill3:Boolean;
      
      private var _zaoHuan4:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3562()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         super.advanceTime(param1);
         _loc2_ = 0;
         while(_loc2_ < _sons2.length)
         {
            if(_sons2[_loc2_].isDie || _sons2[_loc2_].deleted)
            {
               _sons2.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         if(currentActionState == 72 && nowAnimation)
         {
            if(nowAnimation.currentFrame >= 16 && _zaoHuan2 == false)
            {
               _zaoHuan2 = true;
               checkZhaoHuan2(_skillConfigVo2);
            }
         }
         else if(currentActionState == 73 && nowAnimation)
         {
            if(nowAnimation.currentFrame >= 15 && _skill3 == false)
            {
               _skill3 = true;
               _loc3_ = 0;
               while(_loc3_ < _sons2.length)
               {
                  MonsterEntity(_sons2[_loc3_]).skill(71);
                  _loc3_++;
               }
            }
         }
         else if(currentActionState == 74 && nowAnimation)
         {
            if(nowAnimation.currentFrame >= 37 && _zaoHuan4 == false)
            {
               _zaoHuan4 = true;
               checkZhaoHuan2(_skillConfigVo4);
            }
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         _zaoHuan2 = false;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _skill3 = false;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         this.isUnbeatable = true;
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      protected function checkZhaoHuan2(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 74)
         {
            goToDie();
            this.display.visible = false;
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 is E3564)
         {
            _sons2.push(param1);
         }
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         if(_skillConfigVo2 && param2.id == _skillConfigVo2.id)
         {
            param1.x = this.screenRange.x + Math.random() * (this.screenRange.width - 200);
            param1.y = this.position.y - 100;
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         param1.setHP(this.userVo.hp);
         super.onCreateUVOAtZhaoHuan(param1);
      }
   }
}

