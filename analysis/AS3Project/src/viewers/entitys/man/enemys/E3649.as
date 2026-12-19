package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3649 extends MonsterEntity
   {
      
      public function E3649()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(BattleModelManager.getIns().isTeam)
         {
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         GameFrame.juggler.delayCall(addeff51,891);
         GameFrame.juggler.delayCall(addeff52,1551);
      }
      
      private function addeff51() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector2D = null;
         var _loc1_:SkillConfigVO = _skillConfigVo5;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc2_ = new Vector2D(this.screenRange.x + _loc3_ * 250,this.position.y);
            addSKillEntity("effect5_1",_loc1_,_loc2_,true,0);
            _loc3_++;
         }
      }
      
      private function addeff52() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector2D = null;
         var _loc1_:SkillConfigVO = _skillConfigVo5;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc2_ = new Vector2D(this.screenRange.x + _loc3_ * 250,this.position.y);
            addSKillEntity("effect5_2",_loc1_,_loc2_,true,this.userVo.campId);
            _loc3_++;
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc2_:SkillConfigVO = null;
         super.checkZhaoHuan(param1);
         if(this.dieSkillConfigVo && param1.id == this.dieSkillConfigVo.id)
         {
            _loc2_ = param1.clone();
            _loc2_.summonMonster = 3651;
            super.checkZhaoHuan(_loc2_);
         }
      }
   }
}

