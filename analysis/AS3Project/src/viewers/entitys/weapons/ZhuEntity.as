package viewers.entitys.weapons
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.SkillEntity;
   
   public class ZhuEntity extends MagicWeaponEntity2
   {
      
      public function ZhuEntity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
         this.addEffect1_1();
      }
      
      private function addEffect1_1() : void
      {
         var _loc2_:Vector2D = this.position.clone();
         if(!this._master)
         {
         }
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",skillConfigVo,_loc2_,false,this.userVo.campId);
      }
   }
}

