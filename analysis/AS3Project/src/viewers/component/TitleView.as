package viewers.component
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.view.component.Component;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.module.ItemVoManager;
   
   public class TitleView extends Component
   {
      
      private var _ID:int;
      
      private var rvo:ResourceVO;
      
      private var mc:MovieClip;
      
      public function TitleView(param1:int)
      {
         _ID = param1;
         rvo = ResourceManager.getIns().getResourcesByID(ItemVoManager.getIns().getResourceIdById(ID));
         super();
      }
      
      public function get ID() : int
      {
         return _ID;
      }
      
      override protected function init() : void
      {
         super.init();
         if(!rvo)
         {
            throw new Error("找不到 resouce=" + ID);
         }
         var _loc1_:String = rvo.normal;
         if(rvo.resourceType == 41)
         {
            _loc1_ = rvo.battle;
            AssetManager.getIns().loadAsset(AssetsURL.getPropUrl(_loc1_),"swf",onComplete);
         }
         else
         {
            AssetManager.getIns().loadAsset(AssetsURL.getPropUrl(_loc1_),"pic",onComplete);
         }
      }
      
      protected function onComplete(... rest) : void
      {
         var _loc2_:Class = null;
         var _loc3_:AssetItem = rest[0];
         if(rvo.resourceType == 41)
         {
            _loc2_ = _loc3_.loaderInfo.applicationDomain.getDefinition("idle") as Class;
            mc = new _loc2_();
            this.addChild(mc);
         }
         else if(_loc3_.bitmap && _loc3_.bitmap.bitmapData)
         {
            addChild(new Bitmap(_loc3_.bitmap.bitmapData));
         }
      }
      
      public function getOffsetX() : int
      {
         if(rvo.resourceType == 41)
         {
            return 0;
         }
         return -56;
      }
   }
}

