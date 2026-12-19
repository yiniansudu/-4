package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000810 extends PetEntity
   {
      
      public function P2000810()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:* = null;
         var _loc16_:Vector2D = null;
         var _loc15_:Array = null;
         var _loc17_:PlayerEntity = null;
         if(param1 == "effect2_1")
         {
            _loc15_ = BattleModelManager.getIns().getManInNearViewByX(this,[]);
            if(_loc15_.length > 0)
            {
               _loc17_ = _loc15_[0];
            }
            if(_loc17_)
            {
               _loc16_ = _loc17_.position.clone();
               param3.x = _loc16_.x;
               param3.y = _loc16_.y;
            }
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

