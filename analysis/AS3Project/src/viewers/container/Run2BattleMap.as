package viewers.container
{
   public class Run2BattleMap extends Run1BattleMap
   {
      
      public function Run2BattleMap()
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
            _run_tip1.mc.mc_r2.visible = true;
            _run_tip1.mc.mc_r3.visible = false;
            if(_run_tip1.mc.mc_r4)
            {
               _run_tip1.mc.mc_r4.visible = false;
            }
         }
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
            _runTip3.mc_r2.visible = true;
            _runTip3.mc_r3.visible = false;
            if(_runTip3.mc_r4)
            {
               _runTip3.mc_r4.visible = false;
            }
         }
      }
   }
}

