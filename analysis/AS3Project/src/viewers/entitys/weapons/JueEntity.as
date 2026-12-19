package viewers.entitys.weapons
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import viewers.entitys.man.SkillEntity;
   
   public class JueEntity extends MagicWeaponEntity2
   {
      
      public function JueEntity()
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
         if(this._master)
         {
            _loc2_ = this._master.position.clone();
            GameFrame.juggler.delayCall(this.onFreen,10000);
         }
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",skillConfigVo,_loc2_,false,this.userVo.campId);
      }
      
      private function onFreen() : void
      {
      }
   }
}

