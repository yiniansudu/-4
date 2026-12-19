package viewers.entitys.weapons
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class XianEntity extends MagicWeaponEntity2
   {
      
      public function XianEntity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
         this.addEffect1_1();
      }
      
      private function addEffect1_1() : void
      {
         var _loc2_:Vector2D = null;
         _loc2_ = this.getPos();
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",skillConfigVo,_loc2_,false,this.userVo.campId);
      }
      
      private function getPos() : Vector2D
      {
         var _loc3_:Entity = null;
         var _loc2_:* = null;
         var _loc1_:* = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc3_ = _loc5_[_loc6_] as Entity;
            if(_loc3_ is RoleEntity)
            {
               if(!(_loc3_.isDie || _loc3_.Enabled == false || _loc3_.isHide))
               {
                  if(_loc3_.userVo.boss == 1)
                  {
                     return _loc3_.position.clone();
                  }
               }
            }
            _loc6_++;
         }
         _loc3_ = BattleModelManager.getIns().getManInNearView(this,[]);
         if(_loc3_)
         {
            return _loc3_.position.clone();
         }
         return this.position.clone();
      }
   }
}

