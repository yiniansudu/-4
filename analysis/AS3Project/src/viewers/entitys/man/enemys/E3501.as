package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3501 extends MonsterEntity
   {
      
      public function E3501()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         GameFrame.juggler.delayCall(checkMyBuff1,2145);
      }
      
      private function checkMyBuff1() : void
      {
         if(currentActionState == 71)
         {
            super.checkMyBuff();
         }
      }
      
      override protected function checkMyBuff() : void
      {
         if(currentActionState == 71)
         {
            return;
         }
         super.checkMyBuff();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:PlayerEntity = null;
         var _loc15_:Vector2D = null;
         var _loc16_:Vector2D = null;
         if(param1 == "effect2_1")
         {
            param2 = param2.clone();
            _loc17_ = this.getHatredEntity();
            _loc15_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc17_)
            {
               _loc15_ = _loc17_.position.clone();
               _loc15_.y = _loc15_.y - 40;
            }
            _loc16_ = _loc15_.subtract(new Vector2D(this.position.x - this.direction * param2.x,this.position.y + param2.y));
            param2.shootSpeedY = Math.sin(_loc16_.angle) * param2.shootSpeedX;
            param2.shootSpeedX = Math.abs(Math.cos(_loc16_.angle) * param2.shootSpeedX);
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect2_1")
         {
         }
         return _loc14_;
      }
   }
}

