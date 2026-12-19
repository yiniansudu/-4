package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class ModuleNoticeVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var label:Number;
      
      public var resetType:Number;
      
      public var taskClass:Number;
      
      public var taskType:Number;
      
      public var targetId:Number;
      
      public var targetNum:Number;
      
      public var rewardId:Number;
      
      public var iconId:String;
      
      public var describe1:String;
      
      public var describe2:String;
      
      public var title1:String;
      
      public var title2:String;
      
      public var tip1:String = "描述1";
      
      public var tip2:String = "描述2";
      
      public var order:Number;
      
      public function ModuleNoticeVo()
      {
         super();
      }
   }
}

