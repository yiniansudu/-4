package models.vo
{
   import com.game.utils.VoBasic;
   import flash.geom.Point;
   
   public class AttackInfoVO extends VoBasic
   {
      
      public var floating:int;
      
      public var parameter:String;
      
      public var direction:int;
      
      public var damageType:int;
      
      public var attUserVo:UserVO;
      
      public var hurUserVo:UserVO;
      
      public var attSkill:SkillConfigVO;
      
      public var damageValue:int;
      
      public var didan:int;
      
      public var pos:Point;
      
      public var isAdd:Boolean;
      
      public var ind:int = 0;
      
      public var from:String;
      
      public var bySuckBlood:int = 1;
      
      public function AttackInfoVO()
      {
         super();
      }
      
      public function clone() : AttackInfoVO
      {
         var _loc1_:AttackInfoVO = new AttackInfoVO();
         _loc1_.floating = this.floating;
         _loc1_.parameter = this.parameter;
         _loc1_.direction = this.direction;
         _loc1_.damageType = this.damageType;
         _loc1_.attUserVo = this.attUserVo;
         _loc1_.hurUserVo = this.hurUserVo;
         _loc1_.attSkill = this.attSkill;
         _loc1_.damageValue = this.damageValue;
         _loc1_.didan = this.didan;
         _loc1_.pos = this.pos;
         _loc1_.isAdd = this.isAdd;
         _loc1_.ind = this.ind;
         _loc1_.from = this.from;
         return _loc1_;
      }
   }
}

