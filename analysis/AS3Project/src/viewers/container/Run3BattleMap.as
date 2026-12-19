package viewers.container
{
   import com.game.utils.Vector2D;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class Run3BattleMap extends RunCatch2BattleMap
   {
      
      private var _go:Boolean;
      
      public function Run3BattleMap()
      {
         super();
      }
      
      override protected function createUI() : void
      {
         super.createUI();
         if(_run_tip1)
         {
            _run_tip1.mc.mx.visible = false;
            _run_tip1.mc.mc.visible = false;
            _run_tip1.mc.mc_r1.visible = false;
            _run_tip1.mc.mc_r2.visible = false;
            _run_tip1.mc.mc_r3.visible = true;
            if(_run_tip1.mc.mc_r4)
            {
               _run_tip1.mc.mc_r4.visible = false;
            }
         }
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(param1.configVo is MonsterConfigVO && MonsterConfigVO(param1.configVo).boss == 1)
         {
            _boss = _loc7_;
         }
         return _loc7_;
      }
      
      override protected function createTip3() : void
      {
         if(_runTip3)
         {
            return;
         }
         super.createTip3();
         if(_runTip3)
         {
            _runTip3.mc.visible = false;
            _runTip3.mx.visible = false;
            _runTip3.mc_r1.visible = false;
            _runTip3.mc_r2.visible = false;
            _runTip3.mc_r3.visible = true;
            if(_runTip3.mc_r4)
            {
               _runTip3.mc_r4.visible = false;
            }
         }
      }
      
      override protected function showCatch(param1:int, param2:int, param3:int = 100) : void
      {
      }
      
      override public function goInNextScreen() : void
      {
         if(_go)
         {
            return;
         }
         _go = true;
         super.goInNextScreen();
         ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
         ApplicationFacade.getInstance().sendNotification("cmdSlowPlay");
         clearHurtEntity();
      }
   }
}

