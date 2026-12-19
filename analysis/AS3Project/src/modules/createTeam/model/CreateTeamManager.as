package modules.createTeam.model
{
   import com.game.utils.Singleton;
   import models.vo.module.TeamHorseHelpVo;
   import models.vo.module.TeamHorseVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.utils.Unify;
   
   public class CreateTeamManager extends Singleton
   {
      
      private var _helpVo:TeamHorseHelpVo;
      
      private var _p1Fight:Number;
      
      public function CreateTeamManager()
      {
         super();
      }
      
      public static function getIns() : CreateTeamManager
      {
         return Singleton.getIns(CreateTeamManager);
      }
      
      public function initData() : void
      {
         BackpackModelManager.getIns().requestFight({"pNum":1},function(param1:Object):void
         {
            _p1Fight = param1.atkpoint;
         });
      }
      
      private function initHelp() : void
      {
         if(!_helpVo)
         {
            _helpVo = Unify.vo(1,"TeamHorseHelp.xml");
         }
      }
      
      public function get helpVo() : TeamHorseHelpVo
      {
         this.initHelp();
         return _helpVo;
      }
      
      public function get p1Fight() : Number
      {
         return _p1Fight;
      }
      
      public function get teamHorseVo() : TeamHorseVo
      {
         return Unify.vo(_helpVo.teamHorseId,"TeamHorse.xml");
      }
   }
}

