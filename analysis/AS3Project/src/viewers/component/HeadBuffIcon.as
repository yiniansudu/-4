package viewers.component
{
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.BuffVO;
   import models.vo.ResourceVO;
   import modules.utils.buff.IconBasic;
   
   public class HeadBuffIcon
   {
      
      private var _box:Sprite;
      
      private var mcs:Object;
      
      private var gap:Number = 0;
      
      public function HeadBuffIcon(param1:DisplayObjectContainer)
      {
         super();
         _box = new Sprite();
         param1.addChild(_box);
         mcs = {};
      }
      
      public function add(param1:BuffVO) : void
      {
         var _loc4_:ResourceVO = null;
         var _loc3_:Class = null;
         var _loc2_:MovieClip = mcs[param1.config.type];
         if(!_loc2_)
         {
            _loc4_ = ResourceManager.getIns().getResourcesByID(param1.config.resourcesId);
            _loc3_ = AssetManager.getIns().getClass("mission","buff_51");
            _loc2_ = new _loc3_();
            _loc2_.cacheAsBitmap = true;
            _loc2_.mouseChildren = _loc2_.mouseEnabled = false;
            _box.addChild(_loc2_);
            mcs[param1.config.type] = _loc2_;
            if(_loc4_.icon2)
            {
               _loc2_.mc_icon.removeChildren();
               _loc2_.mc_icon.addChild(new IconBasic(AssetsURL.getBuffUrl(_loc4_.icon2),0.5,0.5));
            }
         }
         else
         {
            _box.addChild(_loc2_);
         }
         updateMcNum(param1);
      }
      
      public function remove(param1:BuffVO) : void
      {
         updateMcNum(param1);
      }
      
      private function updateMcNum(param1:BuffVO) : void
      {
         var _loc2_:MovieClip = mcs[param1.config.type];
         var _loc3_:int = 1;
         if(param1.parent)
         {
            _loc3_ += param1.parent.children.length;
         }
         else
         {
            _loc3_ += param1.children.length;
            if(param1.deleted)
            {
               _loc3_ = 0;
               if(_loc2_.parent && _loc2_.parent.contains(_loc2_))
               {
                  _loc2_.parent.removeChild(_loc2_);
               }
            }
         }
         _loc2_["txt_num"].text = _loc3_;
      }
      
      public function setY(param1:int) : void
      {
         if(_box.y != param1)
         {
            _box.y = param1;
         }
      }
      
      public function setX() : void
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:Number = (_box.numChildren - 1) * 40 + (_box.numChildren - 1) * gap;
         var _loc4_:Number = -_loc2_ / 2;
         var _loc3_:int = 0;
         while(_loc3_ < _box.numChildren)
         {
            _loc1_ = _box.getChildAt(_loc3_);
            if(_loc1_)
            {
               if(_loc1_.x != _loc4_)
               {
                  _loc1_.x = _loc4_;
               }
               _loc4_ += 40 + gap;
            }
            _loc3_++;
         }
      }
   }
}

