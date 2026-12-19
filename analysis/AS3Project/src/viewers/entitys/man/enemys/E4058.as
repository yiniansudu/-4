package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4058 extends MonsterEntity
   {
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_1_1:SkillEntity;
      
      private var _lifeTime:int;
      
      private var checkbuffIds:Object;
      
      public function E4058()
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
               this.checkbuffIds = this.userVo.configVo.param2.checkbuffIds;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         this.userVo.enabled = false;
         this.userVo.isWuDi = true;
         this.Enabled = false;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         toAttack(41);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState == 41)
         {
            goToDie();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc4_:Array = null;
         var _loc5_:BuffVO = null;
         super.attacked2(param1,param2,param3);
         if(this.checkbuffIds)
         {
            if(this.manConfigVo.skills["attack1"].id == param3.id)
            {
               _loc4_ = this.checkbuffIds["attack1"];
               if(_loc4_ && param1)
               {
                  _loc5_ = BuffModelManager.getIns().getManBuffById(param1.userVo.entitieId,_loc4_[0]);
                  if(_loc5_)
                  {
                     BuffModelManager.getIns().createBuff([_loc4_[1]],null,1,param1.userVo);
                  }
               }
            }
         }
      }
   }
}

