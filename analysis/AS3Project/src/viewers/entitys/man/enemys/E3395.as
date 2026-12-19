package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3395 extends MonsterEntity
   {
      
      private var _pos:Vector2D;
      
      public function E3395()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_pos)
         {
            _pos = this.position.clone();
         }
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _pos.x = _loc1_.position.x;
            _pos.y = _loc1_.position.y;
         }
         if(skillConfigVo)
         {
            skillConfigVo.JiYiaOnFloor = true;
         }
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      override protected function onHurtVelocity2(param1:Vec2, param2:SkillConfigVO) : void
      {
         super.onHurtVelocity2(param1,param2);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         param3.x = _pos.x;
         param3.y = 1400;
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

