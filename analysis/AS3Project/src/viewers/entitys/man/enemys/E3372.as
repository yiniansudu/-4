package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3372 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect2_2:SkillEntity;
      
      public function E3372()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         if(_effect2_1)
         {
            if(_effect2_1.deleted && !_effect2_2)
            {
               _loc4_ = _skillConfigVo2.clone();
               _loc4_.gravity = 0;
               _loc4_.shootSpeedX = 100;
               _loc4_.shootTime = 660;
               _loc2_ = new Vector2D(_effect2_1.position.x,_effect2_1.position.y);
               _loc3_ = new Vector2D(this.position.x,this.position.y - 40).subtract(_loc2_);
               _loc4_.shootSpeedX = _loc3_.x / (_loc4_.shootTime / 1000) / 3;
               _loc4_.shootSpeedY = _loc3_.y / (_loc4_.shootTime / 1000) / 3;
               _loc4_.arrow = 1;
               _loc4_.x = _loc4_.y = 0;
               _effect2_2 = addSKillEntity("effect2_1",_loc4_,_effect2_1.position,true,this.userVo.campId);
               _effect2_2.updateDirection(1);
            }
         }
         if(_effect2_2 && _effect2_2.deleted)
         {
            _effect2_1 = null;
            _effect2_2 = null;
         }
         super.advanceTime(param1);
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
         skillConfigVo.level = -2;
         super.skill3();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:PlayerEntity = null;
         var _loc15_:Vector2D = null;
         var _loc16_:Vector2D = null;
         var _loc14_:SkillEntity = null;
         if(param1 == "effect3_1")
         {
            if(this.direction == 1)
            {
               param3.x = this.screenRange.x + this.screenRange.width;
            }
            else if(this.direction == -1)
            {
               param3.x = this.screenRange.x;
            }
         }
         if(param1 == "effect2_1")
         {
            if(!_effect2_1)
            {
               _loc17_ = this.userVo.getHatredEntity();
               _loc15_ = new Vector2D(this.position.x + direction * 100,this.position.y);
               if(_loc17_)
               {
                  _loc15_ = _loc17_.position.clone();
               }
               _loc16_ = new Vector2D(this.position.x - this.direction * param2.x,this.position.y).subtract(_loc15_);
               param2.shootSpeedX = Math.abs(_loc16_.x) / (param2.shootTime / 1000) / 3;
            }
         }
         _loc14_ = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect2_1")
         {
            if(!_effect2_1)
            {
               _effect2_1 = _loc14_;
            }
         }
         return _loc14_;
      }
   }
}

