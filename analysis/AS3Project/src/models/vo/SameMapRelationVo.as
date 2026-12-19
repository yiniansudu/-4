package models.vo
{
   import com.game.utils.VoBasic;
   
   public class SameMapRelationVo extends VoBasic
   {
      
      public var leagueId:String;
      
      public var masterId:Number;
      
      public var uid:Number;
      
      public function SameMapRelationVo(param1:Object)
      {
         super();
         buildFromObject(param1);
      }
   }
}

