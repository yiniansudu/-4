package models.configs
{
   import com.game.net.AssetsURL;
   import com.game.utils.VoBasic;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   
   public class DecorConfigVO extends VoBasic
   {
      
      public var url:String;
      
      public var layer:int = 0;
      
      public var replace:int;
      
      public var type:int;
      
      public var id:int;
      
      public var quality:int;
      
      public var name:String;
      
      public var targetNum:int;
      
      public var instruction:String;
      
      public var pos:Vector.<Point>;
      
      public var resourceId:Number;
      
      public var describe:String = "加描述";
      
      private var rvo:ResourceVO;
      
      public var index:int = 0;
      
      public function DecorConfigVO()
      {
         super();
      }
      
      public static function Test() : DecorConfigVO
      {
         var _loc1_:DecorConfigVO = new DecorConfigVO();
         _loc1_.targetNum = 3;
         _loc1_.pos = new Vector.<Point>();
         _loc1_.pos.push(new Point(200,500));
         _loc1_.pos.push(new Point(300,500));
         _loc1_.pos.push(new Point(400,500));
         _loc1_.url = AssetsURL.getAssetsUrl("decortest.swf");
         return _loc1_;
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Point = null;
         super.buildFormXML(param1);
         pos = new Vector.<Point>();
         var _loc4_:Array = String(param1.coord).split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = String(_loc4_[_loc5_]).split(",");
            _loc2_ = new Point();
            _loc2_.x = _loc3_[0];
            _loc2_.y = _loc3_[1];
            pos.push(_loc2_);
            _loc5_++;
         }
         rvo = ResourceManager.getIns().getResourcesByID(resourceId);
         url = AssetsURL.getAssetsUrl("decor/" + rvo.battle);
      }
   }
}

