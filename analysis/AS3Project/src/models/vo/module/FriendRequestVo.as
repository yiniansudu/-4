package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class FriendRequestVo extends VoBasic
   {
      
      public var id:int;
      
      public var newRewardId:int;
      
      public var newLevel:int;
      
      public var newDescribe:String;
      
      public var oldRewardId:String;
      
      public var oldFriendNum:String;
      
      public var oldDescribe:String;
      
      public var shelfTime:int;
      
      public var underTime:int;
      
      public var oldRewardIds:Array;
      
      public var oldFriendNums:Array;
      
      public var url:String;
      
      public function FriendRequestVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         oldRewardIds = oldRewardId.split(";");
         oldFriendNums = oldFriendNum.split(";");
      }
   }
}

