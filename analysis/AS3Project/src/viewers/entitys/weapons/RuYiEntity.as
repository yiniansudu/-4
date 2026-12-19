package viewers.entitys.weapons
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import viewers.entitys.man.SkillEntity;
   
   public class RuYiEntity extends MagicWeaponEntity
   {
      
      private var _using:Boolean;
      
      public function RuYiEntity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
         _using = true;
         GameFrame.juggler.delayCall(toIdle,10000);
         GameFrame.juggler.delayCall(addEffect1_1,100);
      }
      
      override public function toIdle() : void
      {
         super.toIdle();
         _using = false;
      }
      
      private function addEffect1_1() : void
      {
         if(_using == false)
         {
            return;
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",skillConfigVo,_loc2_,true,this.userVo.campId);
         GameFrame.juggler.delayCall(addEffect1_1,200);
      }
   }
}

