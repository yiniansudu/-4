package controllers
{
   import models.GameData;
   import models.constants.Const;
   import models.managers.MusicManager;
   import modules.systemset.model.SystemVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GameSoundCmd extends SimpleCommand
   {
      
      public function GameSoundCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SystemVo = null;
         Const.CMD_GAME_SOUND_CHANGE;
         switch(param1.getBody())
         {
            case 1:
               _loc2_ = GameData.systemData.readSo();
               MusicManager.getIns().isCloseVom = false;
               MusicManager.getIns().initVom(_loc2_.soundBackground,_loc2_.soundEffect);
               break;
            case 0:
               _loc2_ = GameData.systemData.readSo();
               MusicManager.getIns().initVom(_loc2_.soundBackground,_loc2_.soundEffect);
               MusicManager.getIns().isCloseVom = true;
               break;
            case 2:
               MusicManager.getIns().setEffectVom(Number(param1.getType()));
               break;
            case 3:
               MusicManager.getIns().setBgVom(Number(param1.getType()));
               break;
            case 4:
               if(GameData.playerIsInTown)
               {
                  MusicManager.getIns().loadBgMenu();
               }
         }
      }
   }
}

