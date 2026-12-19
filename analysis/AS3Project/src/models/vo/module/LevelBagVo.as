package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class LevelBagVo extends VoBasic
   {
      
      public var itemId:String;
      
      public var icon:String;
      
      public var id:Number;
      
      public var level:Number;
      
      public var num:String;
      
      public var rolePower:Number;
      
      public var order:Number = 0;
      
      public function LevelBagVo()
      {
         super();
      }
   }
}

