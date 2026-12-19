package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3038 extends MonsterEntity
   {
      
      public function E3038()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 10, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:Vector2D = new Vector2D(this.position.x + this.direction * 300,this.position.y - 100);
         var _loc17_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc17_)
         {
            _loc17_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         }
         if(_loc17_)
         {
            _loc14_ = _loc17_.position.clone();
         }
         var _loc16_:Vector2D = _loc14_.subtract(this.position);
         param2.shootSpeedX = Math.abs(_loc16_.x) / (param2.shootTime / 1000) / 3;
         param2.shootSpeedY = _loc16_.y / (param2.shootTime / 1000) / 3;
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
   }
}

