package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3487 extends MonsterEntity
   {
      
      public function E3487()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:Vector2D = null;
         var _loc18_:PlayerEntity = null;
         var _loc15_:Number = NaN;
         var _loc16_:Vector2D = null;
         if(param1 == "attack1_1")
         {
            _loc17_ = this.position.clone();
            _loc18_ = this.userVo.getHatredEntity();
            if(!_loc18_)
            {
               _loc18_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
               if(!_loc18_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
               {
                  _loc18_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
               }
            }
            if(_loc18_)
            {
               _loc17_.x = _loc18_.position.x;
               _loc17_.y = _loc18_.position.y;
            }
            param2 = param2.clone();
            param2.arrow = 1;
            _loc15_ = param2.shootSpeedX;
            _loc16_ = _loc17_.subtract(this.position);
            param2.shootSpeedY = _loc15_ * Math.sin(_loc16_.angle);
            param2.shootSpeedX = Math.abs(_loc15_ * Math.cos(_loc16_.angle));
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

