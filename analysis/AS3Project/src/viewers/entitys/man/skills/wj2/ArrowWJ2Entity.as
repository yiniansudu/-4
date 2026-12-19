package viewers.entitys.man.skills.wj2
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.textures.Texture;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class ArrowWJ2Entity extends SkillEntity
   {
      
      private var _arrow:SkillEntity;
      
      public function ArrowWJ2Entity(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function onHit(param1:ICollide, param2:ICollide) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc5_:Vector.<Texture> = undefined;
         var _loc4_:ArrowStay = null;
         var _loc7_:PlayerEntity = null;
         super.onHit(param1,param2);
         if(this.userVo.getHaveStayBuff() && param2 is RoleEntity)
         {
            _loc6_ = this.direction;
            if(_loc6_ == 1)
            {
               if(PlayerEntity(param2).direction == 1)
               {
                  _loc6_ = 1;
               }
               else if(PlayerEntity(param2).direction == -1)
               {
                  _loc6_ = -1;
               }
            }
            else if(_loc6_ == -1)
            {
               if(PlayerEntity(param2).direction == 1)
               {
                  _loc6_ = -1;
               }
               else if(PlayerEntity(param2).direction == -1)
               {
                  _loc6_ = 1;
               }
            }
            _loc3_ = Boolean(PlayerEntity(param2).CanStayItem(_loc6_.toString()));
            if(!_loc3_)
            {
               return;
            }
            _loc5_ = this.assetDict["ac"]["effect5_1"];
            _loc4_ = new ArrowStay(_loc5_);
            _loc4_.play();
            _loc4_.name = _loc6_.toString();
            _loc4_.x = 0;
            _loc4_.y = -PlayerEntity(param2).nowAnimation.height / 2;
            try
            {
               if(PlayerEntity(param2).assetDict["ac"]["idle"])
               {
                  _loc4_.y = PlayerEntity(param2).assetDict["ac"]["idle"][0].pivot.y / 2;
               }
            }
            catch(error:Error)
            {
               trace(error);
            }
            _loc4_.setArrowStay(PlayerEntity(param2),this.skillConfigVo.x,-PlayerEntity(param2).nowAnimation.height / 2);
            PlayerEntity(param2).addStayItem(_loc4_);
            _loc7_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.entitieId) as PlayerEntity;
            if(_loc7_)
            {
               _loc7_.addArrow(_loc4_);
            }
         }
      }
   }
}

