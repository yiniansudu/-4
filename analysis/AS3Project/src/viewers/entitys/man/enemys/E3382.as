package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3382 extends MonsterEntity
   {
      
      private var _canz2:Boolean = false;
      
      private var _sons3:Vector.<Entity> = new Vector.<Entity>();
      
      private var _sons4:Vector.<Entity> = new Vector.<Entity>();
      
      private var _sons5:Vector.<Entity> = new Vector.<Entity>();
      
      public function E3382()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         check(_sons3);
         check(_sons4);
         check(_sons5);
      }
      
      private function check(param1:Vector.<Entity>) : void
      {
         var _loc2_:Entity = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(_loc2_.isDie)
            {
               param1.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         GameFrame.juggler.delayCall(checkZhaoHuan2,1320);
      }
      
      private function checkZhaoHuan2() : void
      {
         _canz2 = true;
         checkZhaoHuan(this.manConfigVo.skills["effect2"]);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(param1.id == this.manConfigVo.skills["effect2"].id)
         {
            if(_canz2 == false)
            {
               return;
            }
         }
         super.checkZhaoHuan(param1);
         _canz2 = false;
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         if(param2.id == this.manConfigVo.skills["effect3"].id || param2.id == this.manConfigVo.skills["effect4"].id)
         {
            param1.x = this.screenRange.x + 100 + (this.screenRange.width - 200) * BattleModelManager.getIns().getRandom();
            param1.y = 300 + 100 * BattleModelManager.getIns().getRandom();
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:MonsterEntity = null;
         super.addSon(param1);
         if(param1 is E3383)
         {
            _sons3.push(param1);
         }
         else if(param1 is E3384)
         {
            _sons4.push(param1);
         }
         else if(param1 is E3385)
         {
            _sons5.push(param1);
         }
         if(_sons3.length > 3)
         {
            _loc2_ = _sons3.shift() as MonsterEntity;
            _loc2_.goToDie();
         }
         if(_sons4.length > 2)
         {
            _loc2_ = _sons4.shift() as MonsterEntity;
            _loc2_.goToDie();
         }
         if(_sons5.length > 3)
         {
            _loc2_ = _sons5.shift() as MonsterEntity;
            _loc2_.goToDie();
         }
      }
   }
}

