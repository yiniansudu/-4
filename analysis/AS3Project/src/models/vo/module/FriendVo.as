package models.vo.module
{
   import com.game.utils.VoBasic;
   import models.GameData;
   
   public class FriendVo extends VoBasic
   {
      
      public var uid:Number;
      
      public var type:uint;
      
      public var name:String;
      
      public var level:uint;
      
      public var atkPoint:uint;
      
      public var prenticeDesc:String;
      
      public var online:Boolean;
      
      public var charID:uint;
      
      public var status:uint;
      
      public var createTime:Number;
      
      public var rid:String;
      
      public var prenticeCnt:int = 0;
      
      public function FriendVo()
      {
         super();
      }
      
      public function getDay() : int
      {
         var _loc1_:Number = GameData.time - createTime;
         return _loc1_ < 0 ? 0 : _loc1_ / 86400000;
      }
   }
}

