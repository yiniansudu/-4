package models.vo.players
{
   import com.game.utils.VoBasic;
   
   public class UpdateVo extends VoBasic
   {
      
      public var type:int;
      
      public var pNum:int;
      
      public var key:String;
      
      public var isAddKey:Boolean = true;
      
      public var num:int;
      
      public var fightSkillVo:FightSkillVo;
      
      public var itemId:int;
      
      public var itemVo:ItemVo;
      
      public var entityId:String;
      
      public var data:Object = {};
      
      public function UpdateVo()
      {
         super();
      }
      
      public function setItemId(param1:int, param2:int, param3:int) : void
      {
         this.itemId = param1;
         this.num = param2;
         this.type = param3;
      }
      
      public function setEntityIdId(param1:String, param2:int) : void
      {
         this.entityId = param1;
         this.num = param2;
         this.type = 1;
      }
      
      public function destory() : void
      {
         fightSkillVo = null;
         itemVo = null;
         data = null;
      }
   }
}

