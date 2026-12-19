package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class UnionBossNewVo extends VoBasic
   {
      
      public var id:Number;
      
      public var monsterId:String;
      
      public var level:String;
      
      public var downTime:Number;
      
      public var upTime:Number;
      
      public var unionLevel:Number;
      
      public var week:Number;
      
      public var name:String;
      
      public var buffIds:String;
      
      public function UnionBossNewVo()
      {
         super();
      }
   }
}

