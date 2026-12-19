package models.vo.players
{
   import com.game.utils.VoBasic;
   
   public class FightSkillVo extends VoBasic
   {
      
      public var level:int;
      
      public var skillId:int;
      
      public var type:String;
      
      public var skillSeat:int;
      
      public var keyCode:int;
      
      public var awakeSkId:int;
      
      public var awakeSkLev:uint;
      
      public function FightSkillVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = 0;
         super.buildFromObject(param1);
         if(param1["skillId"])
         {
            _loc3_ = param1["skillId"];
            _loc2_ = int(_loc3_.substr(5,1));
            skillSeat = 71 + _loc2_ - 1;
         }
         if(param1.hasOwnProperty("awaken") && param1.awaken != null)
         {
            this.awakeSkId = param1.awaken.skillId;
            this.awakeSkLev = param1.awaken.level;
         }
      }
   }
}

