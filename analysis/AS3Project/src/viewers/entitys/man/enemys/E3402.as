package viewers.entitys.man.enemys
{
   import com.game.engine.display.BitmapSprite;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3402 extends MonsterEntity
   {
      
      private var _effect1_1:SkillEntity;
      
      private var _effect3_1:SkillEntity;
      
      private var speed1:Number;
      
      private var _weapons:Vector.<BitmapSprite> = new Vector.<BitmapSprite>();
      
      private var _skill3SpeedY:Number;
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var __tt:Number = 0;
      
      private var _effect2_11:SkillEntity;
      
      public function E3402()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc16_:Vector2D = null;
         var _loc17_:Vector2D = null;
         var _loc15_:Vector2D = null;
         var _loc18_:PlayerEntity = this.userVo.getHatredEntity();
         if(param1 == "effect1_1")
         {
            _loc17_ = this.position.clone();
            if(_loc18_)
            {
               _loc17_.x = _loc18_.position.x;
               _loc17_.y = _loc18_.position.y - 80;
            }
            _loc16_ = _loc17_.subtract(new Vector2D(this.position.x,this.position.y - 380));
            if(isNaN(speed1))
            {
               speed1 = param2.shootSpeedX;
            }
            param2.shootSpeedX = Math.abs(speed1 * Math.cos(_loc16_.angle));
            param2.shootSpeedY = speed1 * Math.sin(_loc16_.angle);
            skillConfigVo.shootTime = _loc16_.length / speed1 * 1000 / 3;
         }
         else if(param1 == "effect2_1" && param2.gravity == 1)
         {
            _loc15_ = this.position.clone();
            _loc15_.x = _loc15_.x + this.direction * 50;
            if(_loc18_)
            {
               _loc15_ = _loc18_.position.clone();
            }
            _loc16_ = this.position.subtract(_loc15_);
            param2.shootSpeedX = Math.abs(_loc16_.x) / (param2.shootTime / 1000) / 3;
         }
         else if(param1 == "effect3_1")
         {
            if(isNaN(_skill3SpeedY))
            {
               _skill3SpeedY = param2.shootSpeedY;
            }
            param2.shootSpeedY = 0;
            if(_loc18_)
            {
               param3.x = _loc18_.position.x;
            }
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect1_1")
         {
            _effect1_1 = _loc14_;
            _effect1_1.body.shapes.at(0).filter.collisionGroup = 128;
            _effect1_1.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         }
         else if(param1 == "effect2_1" && param2.gravity == 1)
         {
            _effect2_1 = _loc14_;
         }
         else if(param1 == "effect2_1" && param2.gravity == 0)
         {
            _effect2_11 = _loc14_;
         }
         else if(param1 == "effect3_1")
         {
            _effect3_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         __tt = 0;
         super.skill3();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         super.advanceTime(param1);
         if(_effect1_1 && _effect1_1.deleted)
         {
            this.bodyPosition.setxy(_effect1_1.position.x,_effect1_1.position.y);
            _effect1_1 = null;
            toIdle();
         }
         if(_effect2_1 && _effect2_1.deleted)
         {
            _loc3_ = _effect2_1.skillConfigVo.clone();
            _loc3_.gravity = 0;
            _loc3_.shootTime /= 2;
            _loc4_ = _effect2_1.position.clone();
            _loc2_ = this.position.subtract(_loc4_);
            _loc3_.shootSpeedX = Math.abs(_loc2_.x / (_loc3_.shootTime / 1000) / 3);
            _loc3_.shootSpeedY = _loc2_.y / (_loc3_.shootTime / 1000) / 3;
            addSKillEntity("effect2_1",_loc3_,_loc4_,true,0,1,2,2,-1,null,_loc2_.x > 0 ? 1 : -1);
            _effect2_1 = null;
         }
         else if(_effect2_11 && _effect2_11.deleted)
         {
            _effect2_11 = null;
            toIdle();
         }
         if(_effect3_1 && _effect3_1.deleted == false)
         {
            __tt += param1;
            if(__tt >= 100)
            {
               addWeapon();
               __tt = 0;
            }
         }
         if(currentActionState == 73)
         {
         }
      }
      
      private function addWeapon() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:String = "effect3_" + (3 + int(Math.random() * 9));
         var _loc4_:Vector2D = new Vector2D();
         _loc4_.x = _effect3_1.position.x - 185 + 370 * Math.random();
         _loc4_.y = _effect3_1.position.y;
         var _loc2_:SkillConfigVO = this._skillConfigVo3.clone();
         _loc2_.shootSpeedX = 0;
         _loc2_.shootSpeedY = _skill3SpeedY;
         _loc2_.x = _loc2_.y = 0;
         _loc2_.gravity = 1;
         var _loc1_:SkillEntity = addSKillEntity(_loc3_,_loc2_,_loc4_,true,this.userVo.campId);
      }
   }
}

