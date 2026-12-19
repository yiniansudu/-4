package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.Timer;
   import models.managers.BattleModelManager;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   
   public class HurtIce2Entity extends HurtEntity
   {
      
      private var _in:Boolean;
      
      private var _timer:Timer;
      
      private var _canshoot:Boolean = true;
      
      public function HurtIce2Entity()
      {
         super();
      }
      
      override public function attack(param1:int = 41) : void
      {
         if(_canshoot == false)
         {
            return;
         }
         if(_skillConfigVo)
         {
            if(_skillConfigVo.nowCD > 0)
            {
               return;
            }
            param1 = 41;
            super.attack(param1);
            if(_timer)
            {
               _timer.destroy();
            }
            _timer = null;
            _timer = new Timer(cdOK,skillConfigVo.cd);
            _timer.start();
            return;
         }
      }
      
      override public function destory() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         super.destory();
         if(_timer)
         {
            _timer.destroy();
         }
         _timer = null;
      }
      
      override protected function onNormalTextureReady() : void
      {
         GameFrame.juggler.add(this);
      }
      
      private function cdOK() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Entity = null;
         if(_skillConfigVo)
         {
            _skillConfigVo.nowCD = 0;
         }
         if(properties.properties.hasOwnProperty("dieByMonsterId"))
         {
            _loc1_ = Number(properties.properties.dieByMonsterId);
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc1_);
            if(_loc2_ && _canshoot == true)
            {
               _canshoot = false;
               destory();
               return;
            }
         }
         attack();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         toIdle();
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         if(_actionState != 41)
         {
            return null;
         }
         if(!_skillConfigVo)
         {
            _skillConfigVo = SkillModelManager.getIns().getSkillConfigVOByID(properties.properties.skillId).clone();
         }
         return _skillConfigVo;
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
      }
      
      override public function trigger(param1:Entity) : void
      {
         attack();
      }
      
      override public function draw() : void
      {
         super.draw();
         if(!_skillConfigVo)
         {
            _skillConfigVo = SkillModelManager.getIns().getSkillConfigVOByID(properties.properties.skillId).clone();
            _skillConfigVo.nowCD = _skillConfigVo.cd;
         }
         if(_timer)
         {
            _timer.destroy();
         }
         _timer = new Timer(cdOK,_skillConfigVo.cd);
         _timer.start();
         _in = true;
      }
   }
}

