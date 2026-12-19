package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import models.managers.BuffModelManager;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3660 extends MonsterEntity
   {
      
      public function E3660()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,15000);
      }
      
      override protected function hide(param1:Number) : void
      {
         if(isKillBySelf)
         {
            this.destory();
         }
         else
         {
            super.hide(param1);
         }
      }
      
      override public function toDie() : void
      {
         var _loc1_:Array = null;
         super.toDie();
         if(!isKillBySelf)
         {
            _loc1_ = [41000901,41001001,41001101];
            MathUtil.randArr(_loc1_);
            BuffModelManager.getIns().createBuff([_loc1_[0]],[],1,this.userVo);
         }
      }
   }
}

