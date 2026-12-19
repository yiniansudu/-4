package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000710 extends PetEntity
   {
      
      public function P2000710()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = null;
         var _loc23_:Number = NaN;
         var _loc15_:int = 0;
         var _loc22_:Number = NaN;
         var _loc17_:Array = null;
         var _loc20_:Vector2D = null;
         var _loc18_:int = 0;
         var _loc16_:SkillConfigVO = null;
         var _loc19_:Vector2D = null;
         var _loc21_:Vector2D = null;
         if(param1 == "effect2_1")
         {
            _loc23_ = 10;
            _loc15_ = 3 * _loc23_;
            _loc22_ = -_loc15_ / 2;
            _loc17_ = [-86,-55,-22,10];
            _loc20_ = new Vector2D(this.position.x + param2.shootSpeedX * param2.shootTime * 3 / 1000,this.position.y - 48);
            _loc18_ = 0;
            while(_loc18_ < 4)
            {
               _loc16_ = param2.clone();
               _loc19_ = param3.clone();
               _loc19_.y = _loc19_.y + _loc17_[_loc18_];
               _loc21_ = _loc19_.clone();
               _loc21_ = _loc20_.subtract(_loc21_);
               _loc16_.shootSpeedY = param2.shootSpeedX * Math.sin(_loc21_.angle);
               _loc16_.shootSpeedX = param2.shootSpeedX * Math.cos(_loc21_.angle);
               _loc16_.shootSpeedX = Math.abs(_loc16_.shootSpeedX);
               _loc14_ = super.addSKillEntity(param1,_loc16_,_loc19_,param4,param5,param6,param7,param8,param9,param10,param11,param12);
               _loc22_ += _loc23_;
               _loc18_++;
            }
         }
         else
         {
            _loc14_ = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         }
         return _loc14_;
      }
   }
}

