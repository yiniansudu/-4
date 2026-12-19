package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3033 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _effect3_2:SkillEntity;
      
      private var _effect4_1:SkillEntity;
      
      protected var pss4:Array = [new Vector2D(4145,415),new Vector2D(4283,415),new Vector2D(4421,415),new Vector2D(4740,315)];
      
      public function E3033()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_actionState == 73)
         {
            if(_nowAnimation.currentFrame >= 31)
            {
               if(!_effect3_2)
               {
                  addEffect3_2();
               }
            }
         }
         else if(_actionState == 74)
         {
            if(_effect4_1 && _effect4_1.deleted)
            {
               this.position = _effect4_1.position;
               this.body.position.setxy(_effect4_1.position.x,_effect4_1.position.y);
               toIdle();
               _effect4_1 = null;
            }
         }
         super.advanceTime(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 10, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         if(param1 == "effect4_1")
         {
            _loc14_.updateDirection(1);
            _effect4_1 = _loc14_;
         }
         return _loc14_;
      }
      
      protected function onC(param1:Event) : void
      {
      }
      
      private function addEffect3_2() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         _effect3_2 = addSKillEntity("arrow1",skillConfigVo,_loc1_,true,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(_effect3_2)
         {
            _effect3_2.destory();
            _effect3_2 = null;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         var _loc2_:PlayerEntity = null;
         if(_actionState == 73)
         {
            _loc2_ = this.userVo.getHatredEntity();
            if(!_loc2_)
            {
               _loc3_ = this.position;
            }
            else
            {
               _loc3_ = _loc2_.position;
            }
            _loc1_ = this.position.subtract(_loc3_);
            skillConfigVo.shootSpeedX = Math.abs(_loc1_.x) / (skillConfigVo.shootTime / 1000) / 3;
         }
         else if(_actionState == 74)
         {
            pss4;
            _loc3_ = pss4[int(Math.random() * pss4.length)];
            _loc1_ = _loc3_.subtract(this.position);
            skillConfigVo.shootSpeedX = _loc1_.x / (skillConfigVo.shootTime / 1000) / 3;
            skillConfigVo.shootSpeedY = _loc1_.y / (skillConfigVo.shootTime / 1000) / 3;
         }
         super.onBeginSkil();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
   }
}

