package models.managers
{
   import com.game.utils.Singleton;
   import flash.system.System;
   
   public class SkillDebugModelManager extends Singleton
   {
      
      public static var average:Boolean = false;
      
      private var _skillcds:Array = [];
      
      public function SkillDebugModelManager()
      {
         super();
      }
      
      public static function getIns() : SkillDebugModelManager
      {
         return Singleton.getIns(SkillDebugModelManager);
      }
      
      public function exportSkillCdData() : void
      {
         System.setClipboard(JSON.stringify(this._skillcds));
      }
      
      public function addSkillCdLog(param1:Object) : void
      {
         this._skillcds.push(param1);
      }
      
      public function clear() : void
      {
         this._skillcds.length = 0;
      }
   }
}

