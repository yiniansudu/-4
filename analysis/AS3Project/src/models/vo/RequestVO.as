package models.vo
{
   public class RequestVO
   {
      
      public var route:String;

      public var passiveLevel:int = -1;
      
      public var param:Object;
      
      public var allwayCallBack:Function;
      
      public var loading:Boolean;
      
      public var noShowError:Boolean;
      
      public var callBackFunc:Function;
      
      public var callBackTakeParam:Function;
      
      public function RequestVO(param1:String, param2:Object, param3:Function = null, param4:Function = null)
      {
         super();
         route = param1;
         this.param = param2;
         this.callBackFunc = param3;
         this.callBackTakeParam = param4;
      }
   }
}

