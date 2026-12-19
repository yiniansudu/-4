package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3125 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function E3125()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.birthId = 1;
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         var _loc2_:UserVO = this.userVo;
         var _loc3_:int = param1.userVo.hp + this.userVo.hpMax * 0.25;
         _loc2_.updateHP(-(this.userVo.hpMax - _loc3_),false);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo.clone();
         }
         GameFrame.juggler.delayCall(s1,(_skillConfigVo1.shootFrame + 2) * 33,40);
         GameFrame.juggler.delayCall(s1,(_skillConfigVo1.shootFrame + 4) * 33,80);
         GameFrame.juggler.delayCall(s1,(_skillConfigVo1.shootFrame + 6) * 33,120);
      }
      
      private function s1(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = _skillConfigVo1.clone();
         _loc2_.shootSpeedY += param1;
         var _loc3_:Vector2D = this.position.clone();
         addSKillEntity(_loc2_.assetLink[0],_loc2_,_loc3_,true,this.userVo.campId);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 73)
         {
            isReadyCanAI = true;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,param1.id,0,this.userVo.type,this.userVo.campId);
            this.userVo.nowSkillHit = 0;
            isReadyCanAI = false;
            this.clearStiff();
            this.toIdle();
            toSkill(73);
            GameFrame.juggler.delayCall(show,660);
         }
      }
      
      private function show() : void
      {
         isReadyCanAI = true;
      }
   }
}

