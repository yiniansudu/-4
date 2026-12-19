package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3497 extends MonsterEntity
   {
      
      public function E3497()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         if(currentActionState == 72)
         {
            _loc2_ = this.getHatredEntity();
            _loc3_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc2_)
            {
               _loc3_ = _loc2_.position.clone();
            }
            _loc1_ = new Vector2D(this.position.x - this.direction * skillConfigVo.x,this.position.y + skillConfigVo.y).subtract(_loc3_);
            skillConfigVo.shootSpeedX = Math.abs(_loc1_.x) / (skillConfigVo.shootTime / 1000) / 3;
         }
         super.onBeginSkil();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

