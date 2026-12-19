package models.vo
{
   import com.game.utils.VoBasic;
   
   public class FightAttributeVO extends VoBasic
   {
      
      public var id:int;
      
      public var xMove:int;
      
      public var yMove:int;
      
      public var xRun:int;
      
      public var jumpSpeed1:int;
      
      public var jumpSpeed2:int;
      
      public function FightAttributeVO()
      {
         super();
      }
      
      public function clone() : FightAttributeVO
      {
         var _loc1_:FightAttributeVO = new FightAttributeVO();
         _loc1_.id = this.id;
         _loc1_.xMove = this.xMove;
         _loc1_.yMove = this.yMove;
         _loc1_.xRun = this.xRun;
         _loc1_.jumpSpeed1 = this.jumpSpeed1;
         _loc1_.jumpSpeed2 = this.jumpSpeed2;
         return _loc1_;
      }
   }
}

