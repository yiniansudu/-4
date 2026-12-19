package models.vo
{
   import com.game.utils.VoBasic;
   
   public class RecordVO extends VoBasic
   {
      
      public var active:int;
      
      public var areaId:int;
      
      public var p1:UserVO;
      
      public var p2:UserVO;
      
      public var pMode:int;
      
      public var rank:int;
      
      public var skillPoint:int;
      
      public var _id:String;
      
      public var rid:int;
      
      public var logoutTime:Number;
      
      public var status:Object = {"endTime":100};
      
      public function RecordVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         for(var _loc2_:String in param1.data)
         {
            try
            {
               this[_loc2_] = param1.data[_loc2_];
            }
            catch(error:Error)
            {
            }
         }
         if(this.active != 0)
         {
            p1 = new UserVO();
            p1.buildFromObject(param1.data.p1);
            if(param1.data.p2 != null)
            {
               p2 = new UserVO();
               p2.buildFromObject(param1.data.p2);
            }
         }
      }
   }
}

