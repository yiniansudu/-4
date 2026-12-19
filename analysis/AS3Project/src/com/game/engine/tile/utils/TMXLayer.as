package com.game.engine.tile.utils
{
   import com.game.engine.animation.IArmature;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.BitmapUtils;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Base64;
   import com.game.view.component.Component;
   import com.greensock.TweenMax;
   import dragonBones.Armature;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import models.DragonParamLoader;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.DragonResourceManager;
   import models.proxys.LevelConfigProxy;
   
   public class TMXLayer extends Component
   {
      
      public static const ADDED_DECOR:String = "addedDecor";
      
      private var _type:String;
      
      private var _imgSource:String;
      
      private var _grid:Array;
      
      private var _layerWidth:int;
      
      private var _layerHeight:int;
      
      private var _path:String;
      
      private var _tilesets:Vector.<Tileset>;
      
      private var _onImageLoadComplete:Function;
      
      private var _properties:Dictionary;
      
      private var _itemIds:Array;
      
      private var _assetItem:AssetItem;
      
      private var _deleted:Boolean = false;
      
      private var b1:Bitmap;
      
      private var b2:Bitmap;
      
      private var iar:IArmature;
      
      private var _aniPath:Array;
      
      public function TMXLayer()
      {
         super();
         _itemIds = [];
      }
      
      public function get tilesets() : Vector.<Tileset>
      {
         return _tilesets;
      }
      
      public function get assetItem() : AssetItem
      {
         return _assetItem;
      }
      
      public function set assetItem(param1:AssetItem) : void
      {
         _assetItem = param1;
      }
      
      public function get ar() : Armature
      {
         if(iar)
         {
            return iar.ar;
         }
         return null;
      }
      
      public function get grid() : Array
      {
         return _grid;
      }
      
      public function initXML(param1:XML, param2:String, param3:String = "", param4:* = null) : void
      {
         _properties = new Dictionary();
         _type = param2;
         name = param1.@name;
         _path = param3;
         if(param2 == "image")
         {
            _imgSource = param1.image[0].@source;
         }
         _layerWidth = param1.@width;
         _layerHeight = param1.@height;
         this.visible = String(param1.@visible) == "0" ? false : true;
         for each(var _loc5_:XML in param1.properties.property)
         {
            _properties[String(_loc5_.@name)] = String(_loc5_.@value);
         }
         _path += _imgSource;
         if(_properties.hasOwnProperty("aniPath"))
         {
            _aniPath = _properties.aniPath.split(",");
         }
      }
      
      public function get type() : String
      {
         return _type;
      }
      
      public function get imgSource() : Object
      {
         return _imgSource;
      }
      
      public function get properties() : Dictionary
      {
         return _properties;
      }
      
      public function get itemIds() : Array
      {
         return _itemIds;
      }
      
      public function get path() : String
      {
         return _path;
      }
      
      public function buildData(param1:String) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ByteArray = Base64.decodeToByteArray(param1);
         _loc3_.uncompress();
         _loc3_.endian = "littleEndian";
         _grid = [];
         _itemIds = [];
         _loc5_ = 0;
         while(_loc5_ < _layerHeight)
         {
            _grid[_loc5_] = [];
            _loc4_ = 0;
            while(_loc4_ < _layerWidth)
            {
               _loc2_ = _loc3_.readInt();
               if(_loc2_ > 0)
               {
                  _itemIds.push(_loc2_);
               }
               _grid[_loc5_][_loc4_] = _loc2_;
               _loc4_++;
            }
            _loc5_++;
         }
         _loc3_.clear();
         _loc3_ = null;
      }
      
      public function drawTileset(param1:Vector.<Tileset>) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:DisplayObject = null;
         var _loc3_:Tileset = null;
         _tilesets = param1;
         _loc6_ = 0;
         while(_loc6_ < _layerHeight)
         {
            _loc5_ = 0;
            while(_loc5_ < _layerWidth)
            {
               _loc2_ = int(_grid[_loc6_][_loc5_]);
               if(_loc2_ != 0)
               {
                  _loc4_ = drawTile(_loc2_);
                  if(_loc4_)
                  {
                     _loc3_ = getTileset(_loc2_);
                     _loc4_.x = _loc5_ * _loc3_.tilewidth;
                     _loc4_.y = _loc6_ * _loc3_.tileheight;
                     addChild(_loc4_);
                     afterDrawTile(_loc4_);
                  }
               }
               _loc5_++;
            }
            _loc6_++;
         }
      }
      
      public function drawImage() : void
      {
         var c:*;
         var lec:LevelConfigVO;
         var j:int;
         var m:String;
         var ma:Array;
         var url:String;
         var ass:AssetItem;
         var len:int;
         var i:int;
         var d:*;
         var b:Bitmap;
         var lab:TextField;
         var tf:TextFormat;
         try
         {
            c = _assetItem.loaderInfo.applicationDomain.getDefinition(name) as Class;
         }
         catch(error:Error)
         {
            lec = BattleModelManager.getIns().levelInfo;
            if(lec && lec.manhua && lec.manhua.length > 0)
            {
               j = 1;
               while(j < lec.manhua.length)
               {
                  m = lec.manhua[j];
                  ma = m.split("-");
                  if(ma[1] == name)
                  {
                     url = AssetsURL.getMapCartoonURL(m);
                     ass = AssetManager.getIns().getAsset(url);
                     if(ass && ass.bitmap)
                     {
                        c = ass.bitmap.bitmapData;
                     }
                  }
                  j = j + 1;
               }
            }
         }
         if(!c)
         {
            c = BitmapUtils.EMPTY;
         }
         if(c && c is BitmapData)
         {
            try
            {
               BitmapData(c).width;
            }
            catch(error:Error)
            {
               return;
            }
         }
         if(this.properties.hasOwnProperty("aniPath"))
         {
            buildDragon(this._aniPath[0]);
            return;
         }
         len = 1;
         if(properties["repeat"])
         {
            len = int(properties["repeat"]);
         }
         i = 0;
         while(i < len)
         {
            if(c is Class)
            {
               d = new c();
            }
            else if(c is BitmapData)
            {
               d = c;
            }
            if(d is BitmapData)
            {
               b = new Bitmap(d);
               addChild(b);
               b.x = i * d.width;
            }
            else
            {
               addChild(d);
               d.x = i * d.width;
               if(false && BattleModelManager.getIns().levelInfo && LevelConfigProxy.canFlashIds.indexOf(BattleModelManager.getIns().levelInfo.id) == -1)
               {
                  lab = new TextField();
                  tf = new TextFormat();
                  tf.color = 16777215;
                  lab.defaultTextFormat = tf;
                  lab.autoSize = "left";
                  lab.text = "2024.7.22后新建地图不再支持fla影片动画，请改骨骼aniPath:url,骨架名";
                  lab.filters = [new GlowFilter(0,1,2,2,4)];
                  addChild(lab);
                  setTimeout(function():void
                  {
                     if(lab.parent && lab.parent.contains(lab))
                     {
                        lab.parent.removeChild(lab);
                     }
                  },10000);
               }
            }
            SimpleTextLog.getIns().DebugMem(name,d);
            i = i + 1;
         }
      }
      
      protected function afterDrawTile(param1:DisplayObject) : void
      {
      }
      
      protected function drawTile(param1:int) : DisplayObject
      {
         return null;
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         super.destroy();
         if(_grid)
         {
            _loc2_ = 0;
            while(_loc2_ < _grid.length)
            {
               _grid[_loc2_].splice(0,_grid[_loc2_].length);
               _loc2_++;
            }
            _grid.splice(0,_grid.length);
         }
         _grid = null;
         _itemIds.splice(0,_itemIds.length);
         _itemIds = null;
         _type = null;
         _imgSource = null;
         _layerWidth = NaN;
         _layerHeight = NaN;
         _path = null;
         if(_tilesets)
         {
            _tilesets.splice(0,_tilesets.length);
         }
         _tilesets = null;
         _onImageLoadComplete = null;
         if(!this._assetItem)
         {
         }
         this._assetItem = null;
         if(this.iar)
         {
            if(GameFrame.juggler)
            {
               GameFrame.juggler.remove(this.iar);
            }
            this.iar.destroy();
         }
         _properties;
         for(var _loc1_:String in _properties)
         {
            delete _properties[_loc1_];
         }
         _properties = null;
      }
      
      private function getTileset(param1:int) : Tileset
      {
         var _loc3_:int = 0;
         var _loc2_:Tileset = null;
         _loc3_ = 0;
         while(_loc3_ < _tilesets.length)
         {
            _loc2_ = _tilesets[_loc3_];
            if(int(_loc2_.firstgid) >= param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return _tilesets[0];
      }
      
      public function change(param1:AssetItem) : void
      {
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:* = undefined;
         var _loc4_:Bitmap = null;
         var _loc9_:int = 0;
         _assetItem = param1;
         var _loc5_:Class = _assetItem.loaderInfo.applicationDomain.getDefinition(name) as Class;
         var _loc7_:int = 1;
         if(properties["repeat"])
         {
            _loc7_ = int(properties["repeat"]);
         }
         var _loc3_:Array = [];
         var _loc6_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < this.numChildren)
         {
            _loc3_.push(this.getChildAt(_loc8_));
            _loc8_++;
         }
         _loc10_ = 0;
         while(_loc10_ < _loc3_.length)
         {
            _loc10_++;
         }
         _loc11_ = 0;
         while(_loc11_ < _loc7_)
         {
            _loc2_ = new _loc5_();
            if(_loc2_ is BitmapData)
            {
               _loc4_ = new Bitmap(_loc2_);
               addChild(_loc4_);
               _loc4_.x = _loc11_ * _loc2_.width;
               _loc6_.push(_loc4_);
            }
            else
            {
               addChild(_loc2_);
               _loc2_.x = _loc11_ * _loc2_.width;
               _loc6_.push(_loc2_);
            }
            _loc11_++;
         }
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc6_[_loc9_].alpha = 0;
            TweenMax.to(_loc6_[_loc9_],2,{
               "alpha":1,
               "onComplete":onChange2,
               "onCompleteParams":[_loc3_]
            });
            _loc9_++;
         }
      }
      
      private function onChange2(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(_deleted)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            removeChild(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function moveX() : void
      {
         var _loc1_:Number = NaN;
         if(!b1)
         {
            b1 = this.getChildAt(0) as Bitmap;
         }
         if(!b2)
         {
            b2 = this.getChildAt(1) as Bitmap;
         }
         if(b1 && b2)
         {
            _loc1_ = Number(this.properties.moveXSpeed);
            b1.x += _loc1_;
            b2.x += _loc1_;
            if(_loc1_ < 0 && b2.x <= 0)
            {
               b1.x = b2.x;
               b2.x = b1.x + b1.width;
            }
            else if(_loc1_ > 0 && b2.x >= b2.width)
            {
               b2.x = b1.x;
               b1.x = b2.x - b2.width;
            }
         }
      }
      
      private function buildDragon(param1:String) : void
      {
         new DragonParamLoader(AssetsURL.getMapURL(param1),this.onccc1,3);
         param1;
      }
      
      private function onccc1(param1:Object) : void
      {
         var _loc2_:Armature = null;
         if(_deleted)
         {
            return;
         }
         var _loc3_:String = param1[0];
         if(_loc3_ == AssetsURL.getMapURL(this._aniPath[0]))
         {
            DragonResourceManager.getIns().addBattleDisposeUrl(AssetsURL.getMapURL(this._aniPath[0]));
            _loc2_ = DragonResourceManager.getIns().getArmature(_loc3_,this._aniPath[1]);
            if(_loc2_)
            {
               this.addChild(_loc2_.display as DisplayObject);
               _loc2_.animation.gotoAndPlay("idle");
               this.iar = new IArmature(_loc2_);
            }
         }
      }
   }
}

