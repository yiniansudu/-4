package controllers.battle.pk
{
   import models.managers.BattleModelManager;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PKBossSendDamageCmd extends SimpleCommand
   {
      
      public function PKBossSendDamageCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         "CMD_PK_BOSS_DAMAGE";
         var _loc2_:Object = BattleModelManager.getIns().GetpkBossAttInfo();
         var _loc4_:Boolean = false;
         var _loc7_:int = 0;
         var _loc6_:Object = _loc2_;
         for(var _loc5_:String in _loc6_)
         {
            _loc4_ = true;
         }
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:RequestVO = new RequestVO(BattleModelManager.getLeagueBossRoute("scene.leagueBossHandler.calDamage","scene.leagueBossNewHandler.attackLeagueBoss"),_loc2_);
         _loc3_.callBackFunc = onC;
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onC(param1:Object) : void
      {
         if(param1.code == 200)
         {
         }
      }
   }
}

