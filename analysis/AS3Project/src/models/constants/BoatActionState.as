package models.constants
{
   import com.game.engine.character.ActionState;
   
   public class BoatActionState
   {
      
      public static const NAMES:Array = ["idle_1","idle_2","idle_3","idle_4","walk_1","walk_2","walk_3","walk_4","attack1_4","attack1_2","attack1_3","attack1_4","hurtStand_1","hurtStand_2","hurtStand_3","hurtStand_4"];
      
      public function BoatActionState()
      {
         super();
      }
      
      public static function getName(param1:int, param2:int) : String
      {
         var _loc3_:String = ActionState.getName(param1);
         return _loc3_ + "_" + param2;
      }
   }
}

