package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3547 extends MonsterEntity
   {
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      public function E3547()
      {
         super();
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Entity = null;
         var _loc3_:Entity = null;
         var _loc2_:int = -1;
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _sons.length)
         {
            _loc4_ = _sons[_loc6_];
            if(_loc4_.userVo.charID == param1.userVo.charID)
            {
               if(_loc2_ == -1)
               {
                  _loc2_ = _loc6_;
               }
               _loc5_++;
            }
            _loc6_++;
         }
         if(_loc5_ >= 2 && _loc2_ > -1)
         {
            _loc3_ = _sons.splice(_loc2_,1)[0];
            if(_loc3_)
            {
               MonsterEntity(_loc3_).goToDie();
            }
         }
         super.addSon(param1);
         _sons.push(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc18_:PlayerEntity = null;
         var _loc16_:Vector2D = null;
         var _loc15_:Vector2D = null;
         var _loc17_:Vector2D = null;
         if(param1 == "effect1_1")
         {
            param2 = param2.clone();
            _loc18_ = this.getHatredEntity();
            if(_loc18_)
            {
               _loc16_ = _loc18_.position.clone();
               _loc16_.y = _loc16_.y - 40;
               _loc15_ = this.position.clone();
               _loc15_.x = _loc15_.x + param2.x * this.direction;
               _loc15_.y += param2.y;
               _loc17_ = _loc16_.subtract(_loc15_);
               param2.shootSpeedY = Math.sin(_loc17_.angle) * param2.shootSpeedX;
               param2.shootSpeedX = Math.cos(_loc17_.angle) * param2.shootSpeedX;
               param2.shootSpeedX = Math.abs(param2.shootSpeedX);
            }
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

