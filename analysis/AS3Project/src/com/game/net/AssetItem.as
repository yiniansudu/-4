package com.game.net
{
   import com.game.engine.textures.TextureAtlas;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.vo.QueueVO;
   import flash.display.Bitmap;
   import flash.display.LoaderInfo;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   public class AssetItem extends QueueVO
   {
      
      private var _xml:XML;
      
      public var type:String;
      
      public var id:int;
      
      private var _loaderInfo:LoaderInfo;
      
      private var _bitmap:Bitmap;
      
      private var _fzDict:Dictionary;
      
      private var _fzDictXmlObj:Dictionary;
      
      public var containComm:Array;
      
      public var param:Object;

      public var onErrorFunc:Function;
      
      private var _textureAltasVec:Vector.<TextureAtlas>;
      
      private var _classLink:Array;
      
      public function AssetItem()
      {
         super();
         _textureAltasVec = new Vector.<TextureAtlas>();
      }
      
      public function get classLink() : Array
      {
         return _classLink;
      }
      
      public function get fzDict() : Dictionary
      {
         return _fzDict;
      }
      
      public function get fzDictXmlObj() : Dictionary
      {
         return _fzDictXmlObj;
      }
      
      public function buildTextureAltas() : void
      {
         var _loc1_:TextureAtlas = null;
         if(isRemove)
         {
            if(data)
            {
               Bitmap(data).bitmapData.dispose();
               data = null;
            }
            return;
         }
         try
         {
            _loc1_ = new TextureAtlas(Bitmap(data).bitmapData,_xml);
         }
         catch(error:Error)
         {
            throw new Error(error.message + "url=" + this.url);
         }
         _textureAltasVec.push(_loc1_);
         Bitmap(data).bitmapData.dispose();
         data = null;
         _xml = null;
      }
      
      public function buildSwf(param1:LoaderInfo) : void
      {
         _loaderInfo = param1;
      }
      
      public function buildPic() : void
      {
         _bitmap = Bitmap(data);
      }
      
      public function get loaderInfo() : LoaderInfo
      {
         return _loaderInfo;
      }
      
      public function set loaderInfo(param1:LoaderInfo) : void
      {
         _loaderInfo = param1;
      }
      
      public function get bitmap() : Bitmap
      {
         return _bitmap;
      }
      
      public function set bitmap(param1:Bitmap) : void
      {
         _bitmap = param1;
      }
      
      override public function destory() : void
      {
         SimpleTextLog.getIns().log2("销毁素材->",this.url);
         if(_loaderInfo)
         {
            _loaderInfo.loader.unloadAndStop(true);
         }
         if(data is ByteArray)
         {
            ByteArray(data).clear();
         }
         super.destory();
         if(parent)
         {
            parent.destory();
         }
         parent = null;
         param = null;
         onCompleteFunc = null;
         onErrorFunc = null;
         this.type = null;
      }
      
      public function buildFZItem(param1:String, param2:*, param3:Boolean = false) : void
      {
         if(!_fzDict)
         {
            _fzDict = new Dictionary();
         }
         _fzDict[param1] = param2;
         if(!_fzDictXmlObj)
         {
            _fzDictXmlObj = new Dictionary();
         }
         _fzDictXmlObj[param1] = param3;
      }
      
      public function addXml(param1:String) : void
      {
         _xml = new XML(param1);
      }
      
      public function setClassLink(param1:Array) : void
      {
         _classLink = param1 || [];
      }
   }
}

