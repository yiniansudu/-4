package com.game.engine.tile.utils
{
   import com.game.engine.tile.model.ObjectLayerVO;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   
   public class TMXTileMap extends EventDispatcher
   {
      
      private var _XML:XML;
      
      private var _mapWidth:Object;
      
      private var _tileHeight:Object;
      
      private var _tileWidth:Object;
      
      private var _layers:Vector.<TMXLayer>;
      
      protected var _tilesets:Vector.<Tileset>;
      
      protected var _path:String;
      
      private var _tileInd:int;
      
      protected var _imgTotal:uint = 0;
      
      protected var _imgInd:uint = 0;
      
      protected var _deleted:Boolean;
      
      private var _assetItem:AssetItem;
      
      public function TMXTileMap()
      {
         super();
         _layers = new Vector.<TMXLayer>();
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function load(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = param1.split("/");
         _path = "";
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length - 1)
         {
            _path += _loc3_[_loc2_] + "/";
            _loc2_++;
         }
         AssetManager.getIns().loadAsset(param1,"bytes",onC,onP);
      }
      
      private function onP(... rest) : void
      {
      }
      
      private function onC(param1:AssetItem, param2:Number) : void
      {
         var _loc3_:ByteArray = param1.data;
         parse(XML(_loc3_.toString()));
         param1.destory();
      }
      
      public function parse(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:TMXLayer = null;
         var _loc2_:Class = null;
         _XML = param1;
         _mapWidth = _XML.@width;
         _tileHeight = _XML.@tileheight;
         _tileWidth = _XML.@tilewidth;
         buildTileset(_XML);
         for each(_loc3_ in _XML.objectgroup)
         {
            parseObjectLayer(_loc3_);
         }
         for each(var _loc5_:XML in _XML.imagelayer)
         {
            _loc2_ = getImageLayerClass(_loc5_);
            _loc4_ = new _loc2_();
            _loc4_.initXML(_loc5_,"image",_path);
            _layers.push(_loc4_);
         }
         for each(var _loc6_:XML in _XML.layer)
         {
            _loc2_ = getDataLayerClass(_loc6_);
            _loc4_ = new _loc2_();
            _loc4_.name = _loc6_.@name;
            _loc4_.initXML(_loc6_,"",_path);
            _loc4_.buildData(_loc6_.data);
            _loc6_.data = null;
            _layers.push(_loc4_);
         }
         dispatchEvent(new Event("open"));
         startDraw(_assetItem);
         dispatchEvent(new Event("complete"));
      }
      
      protected function getDataLayerClass(param1:XML) : Class
      {
         return TMXLayer;
      }
      
      protected function getImageLayerClass(param1:XML) : Class
      {
         return TMXLayer;
      }
      
      protected function getObjectLayerClass() : Class
      {
         return TMXLayer;
      }
      
      public function startDraw(param1:AssetItem) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _layers.length)
         {
            if(_layers[_loc2_].type != "image")
            {
               _layers[_loc2_].drawTileset(_tilesets);
            }
            else
            {
               _layers[_loc2_].assetItem = param1;
               _layers[_loc2_].drawImage();
            }
            _loc2_++;
         }
      }
      
      private function buildTileset(param1:XML) : void
      {
         var _loc2_:Tileset = null;
         _tilesets = new Vector.<Tileset>();
         for each(var _loc3_:XML in param1.tileset)
         {
            _loc2_ = new Tileset();
            _loc2_.buildFormXMLAttr(_loc3_);
            _loc2_.path = _path;
            _tilesets.push(_loc2_);
         }
      }
      
      public function get layers() : Vector.<TMXLayer>
      {
         return _layers;
      }
      
      public function get imageLayers() : Vector.<TMXLayer>
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<TMXLayer> = new Vector.<TMXLayer>();
         _loc2_ = 0;
         while(_loc2_ < _layers.length)
         {
            if(_layers[_loc2_].type == "image")
            {
               _loc1_.push(_layers[_loc2_]);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function get objectLayers() : Vector.<TMXLayer>
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<TMXLayer> = new Vector.<TMXLayer>();
         if(!_layers)
         {
            return _loc1_;
         }
         _loc2_ = 0;
         while(_loc2_ < _layers.length)
         {
            if(_layers[_loc2_].type == "objectgroup")
            {
               _loc1_.push(_layers[_loc2_]);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getTotalLayers() : int
      {
         return _layers.length;
      }
      
      public function get mapItems() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < _layers.length)
         {
            if(_layers[_loc2_].type != "image")
            {
               _loc1_ = _loc1_.concat(_layers[_loc2_].itemIds);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function parseObjectLayer(param1:XML) : void
      {
         var _loc2_:ObjectLayerVO = new ObjectLayerVO();
         _loc2_.buildFormXMLAttr(param1);
         _loc2_.type = "objectgroup";
         var _loc3_:Class = getObjectLayerClass();
         var _loc4_:TMXLayer = new _loc3_();
         _loc4_.initXML(param1,"objectgroup","",_loc2_);
         _layers.push(_loc4_);
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         _deleted = true;
         _loc1_ = 0;
         while(_loc1_ < _layers.length)
         {
            _layers[_loc1_].destroy();
            _loc1_++;
         }
         _layers.splice(0,_layers.length);
         _layers = null;
         _XML = null;
         _tilesets.splice(0,_tilesets.length - 1);
         _tilesets = null;
      }
      
      public function setAssetItem(param1:AssetItem) : void
      {
         _assetItem = param1;
      }
   }
}

