package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class PropVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var propType:int;
      
      public var itemType:String;
      
      public var roleConditions:int;
      
      public var quality:int;
      
      public var userLevel:int;
      
      public var rewardId:String;
      
      public var buffId:int;
      
      public var makeId:int;
      
      public var taskId:int;
      
      public var attributeT1:String;
      
      public var attributV1:Number;
      
      public var attributeT2:String;
      
      public var attributV2:Number;
      
      public var attributeT3:String;
      
      public var attributV3:Number;
      
      public var attributeT4:String;
      
      public var attributV4:String;
      
      public var describe:String;
      
      public var price:Number;
      
      public var resourceId:int;
      
      public var isUse:int;
      
      public var isSell:int;
      
      public var shipEquId:Number;
      
      public var composeTargetId:Number;
      
      public var isAutoPickup:int;
      
      public var batch:int;
      
      public var resolveId:Number;
      
      public var isResolve:Number;
      
      public var openPackType:Number;
      
      public var openModule:String;
      
      public var openModuleParam:String;
      
      public function PropVo()
      {
         super();
      }
   }
}

