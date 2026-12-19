package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class AccountInfoVo extends VoBasic
   {
      
      public var apprenticeCnt:int = 0;
      
      public var atkPoint:int;
      
      public var charID:int;
      
      public var lastApprenticeTime:Number;
      
      public var level:int;
      
      public var masterDesc:String;
      
      public var prenticeDesc:String;
      
      public var updateTime:Number;
      
      public var rid:String;
      
      public var teacherVo:FriendVo;
      
      public var gift:Object = {};
      
      public var noGetGiftFriend:Object = {};
      
      public var learnSkill:Object;
      
      public function AccountInfoVo()
      {
         super();
      }
   }
}

