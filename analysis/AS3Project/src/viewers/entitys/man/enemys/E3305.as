package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3305 extends MonsterEntity
   {
      
      private var _eff3:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect4_1:SkillEntity;
      
      protected var pss4:Array = [new Vector2D(270,480),new Vector2D(2100,480)];
      
      public function E3305()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff3 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_effect4_1 && _effect4_1.deleted)
         {
            this.position = _effect4_1.position;
            this.body.position.setxy(_effect4_1.position.x,_effect4_1.position.y - 60);
            toIdle();
            _effect4_1 = null;
         }
         try
         {
            updateDisplay();
         }
         catch(error:Error)
         {
         }
         super.advanceTime(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 10, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:PlayerEntity = null;
         if(param1 == "effect2_1")
         {
            _loc15_ = this.userVo.getHatredEntity();
            if(_loc15_)
            {
               param3.x = _loc15_.position.x;
            }
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         if(param1 == "effect4_1")
         {
            _effect4_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc1_:int = 0;
         if(currentActionState != 73)
         {
            if(currentActionState == 74)
            {
               skillConfigVo.arrow = 0;
               skillConfigVo.assetLink = ["effect4_1"];
               skillConfigVo.shootFrame = 1;
               skillConfigVo.shootSpeedY = -200;
               skillConfigVo.shootSpeedX = 0;
               skillConfigVo.shootTime = 1000;
               skillConfigVo.gravity = 1;
               pss4;
               _loc1_ = 0;
               if(this.position.x < 1200)
               {
                  _loc1_ = 1;
                  this.updateDirection(1);
               }
               else
               {
                  this.updateDirection(-1);
               }
               _loc3_ = pss4[_loc1_];
               _loc2_ = _loc3_.subtract(this.position);
               skillConfigVo.shootSpeedX = _loc2_.x / (skillConfigVo.shootTime / 1000) / 3;
               skillConfigVo.shootSpeedX = Math.abs(skillConfigVo.shootSpeedX);
            }
         }
         super.onBeginSkil();
      }
      
      override protected function onHurt() : void
      {
         if(currentActionState == 73)
         {
            BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_skillConfigVo3.myBuff[0]);
         }
         super.onHurt();
      }
      
      override protected function skill2() : void
      {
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
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         if(param3 && _skillConfigVo3)
         {
            if(param3.id == _skillConfigVo3.id)
            {
               createMyBuffBySkillConfigVo(_skillConfigVo3);
            }
         }
      }
      
      override public function createMyBuff() : void
      {
         if(this.skillConfigVo && this.skillConfigVo.myBuff)
         {
            if(currentActionState == 72)
            {
               return;
            }
         }
         super.createMyBuff();
      }
   }
}

