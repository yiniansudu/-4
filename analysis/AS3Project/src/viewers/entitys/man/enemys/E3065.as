package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.utils.setTimeout;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3065 extends MonsterEntity
   {
      
      public function E3065()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,new Vector2D(this.position.x + 20 * this.direction,this.position.y - 37),param4,param5,param6,param7,param8,param9,param10);
         setTimeout(super.addSKillEntity,165,param1,param2,new Vector2D(this.position.x + 3 * this.direction,this.position.y + 5),param4,param5,param6,param7,param8,param9,param10);
         setTimeout(super.addSKillEntity,231,param1,param2,new Vector2D(this.position.x + 40 * this.direction,this.position.y - 54),param4,param5,param6,param7,param8,param9,param10);
         return _loc14_;
      }
   }
}

