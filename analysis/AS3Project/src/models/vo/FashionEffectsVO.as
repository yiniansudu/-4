package models.vo
{
   import com.game.utils.VoBasic;
   
   public class FashionEffectsVO extends VoBasic
   {
      
      public var id:int;
      
      public var originalFashionId:String;
      
      public var url:String;
      
      public var quality_4_url:String;
      
      public function FashionEffectsVO()
      {
         super();
      }
      
      public function getUrlByQuality(param1:int) : String
      {
         var _loc2_:String = null;
         if(this.hasOwnProperty("quality_" + param1 + "_url"))
         {
            _loc2_ = this["quality_" + param1 + "_url"];
         }
         return _loc2_ ? _loc2_ : this.url;
      }
   }
}

