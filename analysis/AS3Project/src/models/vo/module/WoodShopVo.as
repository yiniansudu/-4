package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class WoodShopVo extends VoBasic
   {
      
      public var id:int;
      
      public var itemId:int;
      
      public var name:String;
      
      public var unionLevel:int;
      
      public var unionCamp:int;
      
      public var type:int;
      
      public var needDevote:int;
      
      public var onceNeedDevote:int;
      
      public var sort:int = 0;
      
      public var devoteType:int;
      
      public var needItemNum:int;
      
      public var devoteItem:int;
      
      public var onceNeedItemNum:int;
      
      public var needItemName:String;
      
      public function WoodShopVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         needItemName = ItemVoManager.getIns().getPropName(devoteItem);
      }
      
      public function get total() : int
      {
         return devoteType == 1 ? needDevote : needItemNum;
      }
      
      public function get totalShow() : String
      {
         if(devoteType == 1)
         {
            return "总共需要贡献：" + needDevote;
         }
         return "总共需要" + needItemName + "：" + needItemNum;
      }
      
      public function get once() : int
      {
         return devoteType == 1 ? onceNeedDevote : onceNeedItemNum;
      }
      
      public function get onceShow() : String
      {
         if(devoteType == 1)
         {
            return "发起需要贡献：" + onceNeedDevote;
         }
         return "发起需要" + needItemName + "：" + onceNeedItemNum;
      }
      
      public function get onceTip() : String
      {
         if(devoteType == 1)
         {
            return onceNeedDevote + "点贡献";
         }
         return needItemName + "x" + onceNeedItemNum;
      }
      
      public function get removeItem() : Object
      {
         return {
            "id":devoteItem,
            "num":onceNeedItemNum
         };
      }
   }
}

