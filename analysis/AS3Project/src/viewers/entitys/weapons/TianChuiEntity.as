package viewers.entitys.weapons
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.SkillEntity;
   
   public class TianChuiEntity extends MagicWeaponEntity
   {
      
      public function TianChuiEntity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
         var _loc2_:Vector2D = this.position.clone();
         if(this._master)
         {
            _loc2_ = this._master.position.clone();
            _loc2_.x += this._master.direction * 76;
            _loc2_.y -= 43;
         }
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",_skillConfigVo,_loc2_,false,this.userVo.campId,1,125,16,this.layerIndex,SwordSkillEntity);
      }
   }
}

