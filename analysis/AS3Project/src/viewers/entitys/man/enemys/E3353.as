package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3353 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3353()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         var _loc4_:Vector2D = null;
         var _loc3_:int = 0;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
         var _loc2_:Array = [18,27,37,38,43,48];
         var _loc1_:Array = [100,300,500,700,900,1100];
         MathUtil.randArr(_loc1_);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = new Vector2D(_loc1_[_loc3_] + this.screenRange.x,this.position.y - 550);
            GameFrame.juggler.delayCall(addeff3_1,_loc2_[_loc3_] * 33,_loc4_);
            _loc3_++;
         }
      }
      
      private function addeff3_1(param1:Vector2D) : void
      {
         if(this.deleted || this.isDie)
         {
            return;
         }
         var _loc3_:SkillConfigVO = this._skillConfigVo3.clone();
         var _loc2_:SkillEntity = addSKillEntity("effect3_1",_loc3_,param1,true,this.userVo.campId);
         _loc2_.display.rotation = BattleModelManager.getIns().getRandom() * 360;
      }
      
      override protected function skill4() : void
      {
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
         GameFrame.juggler.delayCall(super.checkZhaoHuan,462,this._skillConfigVo4);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         GameFrame.juggler.delayCall(super.checkZhaoHuan,990,this._skillConfigVo5);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
   }
}

