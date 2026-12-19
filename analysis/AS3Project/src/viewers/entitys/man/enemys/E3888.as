package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import dragonBones.Bone;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3888 extends MonsterEntity
   {
      
      private var ef_hurtStandBone:Bone;
      
      private var _delay:DelayedCall;
      
      private var ef_hurtStandBone1:Bone;
      
      public function E3888()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Bone = null;
         super.onNormalTextureReady();
         if(this._armature)
         {
            _loc1_ = this._armature.getBone("ef_hurtStand");
            if(_loc1_)
            {
               _loc1_.visible = false;
               ef_hurtStandBone = _loc1_;
            }
            _loc1_ = this._armature.getBone("ef_hurtStand1");
            if(_loc1_)
            {
               _loc1_.visible = false;
               ef_hurtStandBone1 = _loc1_;
            }
         }
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
         if(ef_hurtStandBone)
         {
            ef_hurtStandBone.visible = true;
            if(_delay)
            {
               GameFrame.juggler.remove(_delay);
            }
            this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
         }
         if(ef_hurtStandBone1)
         {
            ef_hurtStandBone1.visible = true;
         }
      }
      
      private function hideef_hurtStandBone() : void
      {
         if(ef_hurtStandBone)
         {
            ef_hurtStandBone.visible = false;
         }
         if(ef_hurtStandBone1)
         {
            ef_hurtStandBone1.visible = false;
         }
      }
   }
}

