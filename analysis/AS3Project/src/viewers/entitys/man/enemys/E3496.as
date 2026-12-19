package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3496 extends MonsterEntity
   {
      
      private static const ARROW2:String = "arrow2";
      
      private static const ARROW3:String = "arrow3";
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect3_1:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3496()
      {
         super();
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
         GameFrame.juggler.delayCall(addEffect4_2,skillConfigVo.shootFrame * 33 + 500);
         GameFrame.juggler.delayCall(addEffect4_2,skillConfigVo.shootFrame * 33 + 1000);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_effect2_1)
         {
            if(_effect2_1.direction == 1)
            {
               if(_effect2_1.position.x > this.screenRange.x + this.screenRange.width)
               {
                  GameFrame.juggler.delayCall(addEffect2_2,3000);
                  _effect2_1.destory();
                  _effect2_1 = null;
               }
            }
            else if(_effect2_1.direction == -1)
            {
               if(_effect2_1.position.x < this.screenRange.x)
               {
                  GameFrame.juggler.delayCall(addEffect2_2,3000);
                  _effect2_1.destory();
                  _effect2_1 = null;
               }
            }
         }
         if(_effect3_1)
         {
            if(_effect3_1.position.y < this.screenRange.y)
            {
               GameFrame.juggler.delayCall(addEffect3_2,3000);
               _effect3_1.destory();
               _effect3_1 = null;
            }
         }
         super.advanceTime(param1);
      }
      
      private function addEffect3_2() : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc1_:SkillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:PlayerEntity = this.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _skillConfigVo3.clone();
            _loc4_ = new Vector2D(_loc2_.position.x,this.screenRange.y);
            _loc3_.shootSpeedY *= -1;
            _loc1_ = addSKillEntity("arrow3",_loc3_,_loc4_,true,this.userVo.campId);
         }
      }
      
      private function addEffect2_2() : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc1_:SkillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:PlayerEntity = this.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _skillConfigVo2.clone();
            _loc4_ = new Vector2D(this.screenRange.x,_loc2_.position.y - 20);
            if(_loc2_.direction == -1)
            {
               _loc4_.x = this.screenRange.x + this.screenRange.width;
            }
            _loc1_ = addSKillEntity("arrow2",_loc3_,_loc4_,true,this.userVo.campId);
            if(_loc2_.direction == -1)
            {
               _loc1_.updateDirection(-1);
            }
            else
            {
               _loc1_.updateDirection(1);
            }
         }
      }
      
      private function addEffect4_2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo4.clone();
         _loc1_.shootSpeedY = -Math.random() * 40;
         addSKillEntity(_skillConfigVo4.assetLink[0],_loc1_,this.position,true,this.userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "arrow2" && currentActionState == 72)
         {
            _effect2_1 = _loc14_;
            if(this.direction == 1)
            {
               _effect2_1.updateDirection(-1);
            }
            else if(this.direction == -1)
            {
               _effect2_1.updateDirection(1);
            }
         }
         else if(param1 == "arrow3" && currentActionState == 73)
         {
            _effect3_1 = _loc14_;
         }
         return _loc14_;
      }
   }
}

