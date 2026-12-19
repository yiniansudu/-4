package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E3791 extends MonsterEntity
   {
      
      public function E3791()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(currentActionState == 72)
         {
            this._armature.getBone("yincang1").visible = false;
            this._armature.getBone("yincang2").visible = false;
         }
         else if(currentActionState == 73)
         {
            this._armature.getBone("yincang1").visible = true;
            this._armature.getBone("yincang2").visible = true;
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
   }
}

