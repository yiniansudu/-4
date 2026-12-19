package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class UnionDevoteVo extends VoBasic
   {
      
      public var id:int;
      
      public var itemId:String;
      
      public var value:String;
      
      public var unionExpAdd:String;
      
      public var roleDevoteAdd:String;
      
      public var itemIds:Array;
      
      public var values:Array;
      
      public var unionExpAdds:Array;
      
      public var roleDevoteAdds:Array;
      
      public function UnionDevoteVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         itemIds = itemId.split(";");
         values = value.split(";");
         unionExpAdds = unionExpAdd.split(";");
         roleDevoteAdds = roleDevoteAdd.split(";");
      }
   }
}

