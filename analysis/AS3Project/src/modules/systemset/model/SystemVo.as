package modules.systemset.model
{
   import com.game.utils.VoBasic;
   
   public class SystemVo extends VoBasic
   {
      
      public var gameSound:int = 1;
      
      public var gameSoundNewOld:int = 1;
      
      public var hasNew:int = 1;
      
      public var gameQuality:int = 1;
      
      public var soundEffect:Number = 1;
      
      public var soundBackground:Number = 1;
      
      public var toolTopVisible:int = 1;
      
      public var saveData:Object = {};
      
      public var reHP:int = 1;
      
      public var reMP:int = 1;
      
      public var reduceMp:int = 1;
      
      public var didan:int = 1;
      
      public var openXiongShou:int = 1;
      
      public var guideStep:int = 0;
      
      public function SystemVo()
      {
         super();
      }
      
      public function setGameSound(param1:int = -1) : void
      {
         if(param1 == -1)
         {
            gameSound = 1 - gameSound;
         }
         else
         {
            gameSound = param1;
         }
      }
      
      public function setGameSoundNewOld(param1:int = -1) : void
      {
         if(param1 == -1)
         {
            gameSoundNewOld = 1 - gameSoundNewOld;
         }
         else
         {
            gameSoundNewOld = param1;
         }
      }
      
      public function setSoundEffect(param1:Number) : void
      {
         soundEffect = param1;
      }
      
      public function setHasNew() : void
      {
         hasNew = 1 - hasNew;
      }
      
      public function setSoundBackground(param1:Number) : void
      {
         soundBackground = param1;
      }
      
      public function setToolTopVisible() : void
      {
         toolTopVisible = 1 - toolTopVisible;
      }
   }
}

