package models.managers
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Singleton;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.utils.Dictionary;
   import models.GameData;
   import modules.systemset.model.SystemVo;
   
   public class MusicManager extends Singleton
   {
      
      private var curBg:Sound;
      
      private var curBgChannel:SoundChannel;
      
      private var curBgVom:Number = 0.5;
      
      private var curEffect:Sound;
      
      private var curEffectChannel:SoundChannel;
      
      private var curEffectVom:Number;
      
      private var _isCloseVom:Boolean = false;
      
      private var _soundEffectDict:Dictionary = new Dictionary();
      
      private var _currentUrl:String;
      
      public function MusicManager()
      {
         super();
      }
      
      public static function getIns() : MusicManager
      {
         return Singleton.getIns(MusicManager);
      }
      
      public function loadBgXinshou() : void
      {
         AssetManager.getIns().loadAsset(AssetsURL.getAssetsUrl("music/bg/0.swf"),"sound",onBgComplete);
      }
      
      private function onBgComplete(... rest) : void
      {
         LocalHold.showMsg("音乐加载完成");
         if(curBgChannel)
         {
            curBgChannel.stop();
         }
         var _loc2_:AssetItem = rest[0];
         var _loc4_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition("music") as Class;
         curBg = new _loc4_() as Sound;
         curBgChannel = curBg.play(0,9999,new SoundTransform(backgroundVolume));
         this.setBgVom(this.curBgVom);
         _currentUrl = _loc2_.url;
      }
      
      public function loadBgMenu() : void
      {
         var _loc3_:String = null;
         var _loc2_:SystemVo = null;
         var _loc1_:int = 1;
         if(GameData.systemData)
         {
            _loc2_ = GameData.systemData.readSo();
            _loc1_ = _loc2_.gameSoundNewOld;
         }
         if(_loc1_ == 0)
         {
            _loc3_ = AssetsURL.getAssetsUrl("music/bg/menu.swf");
         }
         else
         {
            _loc3_ = AssetsURL.getAssetsUrl("music/bg/menuv2.swf");
         }
         if(_currentUrl == _loc3_)
         {
            return;
         }
         AssetManager.getIns().loadAsset(_loc3_,"sound",onBgComplete);
      }
      
      public function stopBg() : void
      {
         if(curBgChannel)
         {
            curBgChannel.stop();
         }
      }
      
      public function loadBgByStageName(param1:String) : void
      {
         AssetManager.getIns().loadAsset(AssetsURL.getAssetsUrl("music/bg/" + param1 + ".swf"),"sound",onBgComplete);
      }
      
      public function initVom(param1:Number, param2:Number) : void
      {
         this.curBgVom = param1;
         this.curEffectVom = param2;
         setBgVom(param1);
         setEffectVom(param2);
      }
      
      public function setBgVom(param1:Number) : void
      {
         if(_isCloseVom)
         {
            if(param1 > 0)
            {
               this.curBgVom = param1;
               this.setVom(curBgChannel,0);
               return;
            }
         }
         this.curBgVom = param1;
         this.setVom(curBgChannel,param1);
      }
      
      public function setEffectVom(param1:Number) : void
      {
         if(_isCloseVom)
         {
            if(param1 > 0)
            {
               this.curEffectVom = param1;
               this.setVom(curEffectChannel,0);
               return;
            }
         }
         this.curEffectVom = param1;
         this.setVom(curEffectChannel,param1);
      }
      
      private function setVom(param1:SoundChannel, param2:Number) : void
      {
         var _loc3_:SoundTransform = null;
         if(param1)
         {
            _loc3_ = param1.soundTransform;
            if(_loc3_)
            {
               _loc3_.volume = param2;
               param1.soundTransform = _loc3_;
            }
         }
      }
      
      public function get backgroundVolume() : Number
      {
         return _isCloseVom ? 0 : curBgVom;
      }

      public function get effectVolume() : Number
      {
         return _isCloseVom ? 0 : curEffectVom;
      }

      public function get isCloseVom() : Boolean
      {
         return _isCloseVom;
      }
      
      public function set isCloseVom(param1:Boolean) : void
      {
         if(_isCloseVom == param1)
         {
            return;
         }
         _isCloseVom = param1;
         if(param1)
         {
            this.setVom(curBgChannel,0);
            this.setVom(curEffectChannel,0);
         }
         else
         {
            this.setVom(curBgChannel,this.curBgVom);
            this.setVom(curEffectChannel,this.curEffectVom);
         }
      }
      
      public function removeSoud(param1:String) : void
      {
         if(_soundEffectDict[param1])
         {
            _soundEffectDict[param1] = null;
         }
      }
      
      public function playSoundEffect(param1:String, param2:String) : SoundChannel
      {
         var _loc3_:AssetItem = null;
         var _loc4_:Class = null;
         if(param1 == null)
         {
            return null;
         }
         if(_soundEffectDict[param1])
         {
            _loc3_ = _soundEffectDict[param1];
            try
            {
               _loc4_ = _loc3_.loaderInfo.applicationDomain.getDefinition(param2) as Class;
            }
            catch(error:Error)
            {
               return null;
            }
            curEffect = new _loc4_() as Sound;
            curEffectChannel = curEffect.play(0,0,new SoundTransform(effectVolume));
            this.setEffectVom(this.curEffectVom);
            return curEffectChannel;
         }
         AssetManager.getIns().loadAsset(param1,"sound",onEfComplete,null,0,0,{"url":param1});
         return null;
      }
      
      private function onEfComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _soundEffectDict[_loc2_.param.url] = _loc2_;
      }
   }
}

