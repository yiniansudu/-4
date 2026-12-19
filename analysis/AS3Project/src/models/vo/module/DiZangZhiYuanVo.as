package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class DiZangZhiYuanVo extends VoBasic
   {
      
      public var id:int;
      
      public var dungeonId:int;
      
      public var score:Array;
      
      public var xinYuanBi:Array;
      
      public var activityId:int;
      
      public var buffScore:int;
      
      public var buffSceneId:int;
      
      public function DiZangZhiYuanVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         this.score = this.score[0].split(";");
         this.xinYuanBi = this.xinYuanBi[0].split(";");
      }
   }
}

