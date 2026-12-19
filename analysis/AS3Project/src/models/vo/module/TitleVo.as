package models.vo.module
{
   public class TitleVo extends EquipmentVo
   {
      
      public var series:int;
      
      public var nextTitle:int;
      
      public var wayDescribe:String;
      
      public var status:int = 0;
      
      public var type:int;
      
      public var order:int;
      
      public var buffSceneId:String;
      
      public var buffSceneIds:Array;
      
      public var vipForBuffId:String;
      
      public var vipForBuffIds:Array;
      
      public var lv:int;
      
      public var replace:int;
      
      public var originalTitleId:int;
      
      public var is2pShow:int;
      
      public var jumpSpeed1:Number;
      
      public var jumpSpeed2:Number;
      
      public var walkSpeed:Number;
      
      public var isShowBuff:Number;
      
      public var param:String;
      
      public function TitleVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         buffSceneIds = [];
         if(buffSceneId != "-1")
         {
            buffSceneIds = buffSceneId.split(";");
         }
         vipForBuffIds = [];
         if(vipForBuffId != "-1")
         {
            vipForBuffIds = vipForBuffId.split(";");
         }
      }
      
      public function get buffSceneId0() : int
      {
         return buffSceneIds[0];
      }
   }
}

