package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4110 extends MonsterEntity
   {
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      public function E4110()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
               this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
               this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         GameFrame.juggler.delayCall(addBuff1,33);
         this._isHide = true;
         this.display.visible = false;
         BattleModelManager.getIns().removeFromCamp(this.userVo.entitieId);
      }
      
      private function addBuff1() : void
      {
         if(!isNaN(birthAddBuffId))
         {
            BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
         }
      }
   }
}

