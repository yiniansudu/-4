package viewers.entitys.man.skills.szs
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.net.BundleLoader;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import models.managers.DragonResourceManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ZhouYinVo;
   
   public class ZhouYinRes
   {
      
      private static var nextResourceKey:int = -1000000000;
      
      private static var resourceKeys:Dictionary = new Dictionary();
      
      private var resvo:ResourceVO;
      
      private var cb:Function;
      
      private var zyid:int;
      
      private var resourceKey:int;
      
      public function ZhouYinRes(param1:int, param2:Function)
      {
         super();
         this.zyid = param1;
         this.cb = param2;
         var _loc3_:ZhouYinVo = ItemVoManager.getIns().getConfigVoById(this.zyid,"ZhouYin.xml") as ZhouYinVo;
         if(_loc3_)
         {
            this.resvo = ResourceManager.getIns().getResourcesByID(_loc3_.resourceId);
         }
         var _loc4_:String = this.resvo ? AssetsURL.getAssetsUrl("man/" + this.resvo.battle) : null;
         var _loc6_:int = int(resourceKeys[this.zyid]);
         var _loc7_:Dictionary = _loc6_ != 0 ? ManResourceManager.getIns().getResourceByManId(_loc6_) : null;
         if(_loc7_ && _loc7_["ac"] && _loc7_["ab"] && _loc4_ && DragonResourceManager.getIns().getFactoryReady(_loc4_))
         {
            this.resourceKey = _loc6_;
            start();
            this.resvo = null;
            return;
         }
         this.resourceKey = nextResourceKey--;
         resourceKeys[this.zyid] = this.resourceKey;
         var _loc5_:AssetItem = _loc4_ ? AssetManager.getIns().getAsset(_loc4_) : null;
         if(!_loc5_ && this.resvo && this.resvo.normal)
         {
            _loc5_ = AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("man/" + this.resvo.normal));
         }
         if(_loc5_ && _loc4_ && DragonResourceManager.getIns().getFactoryReady(_loc4_))
         {
            onFacComplete();
         }
         else
         {
            load();
         }
      }
      
      private function start() : void
      {
         cb && cb(ManResourceManager.getIns().getResourceByManId(resourceKey),resourceKey);
      }
      
      private function load() : void
      {
         var _loc1_:BundleLoader = null;
         var _loc2_:Object = null;
         var _loc3_:ZhouYinVo = null;
         if(!resvo)
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(this.zyid,"ZhouYin.xml") as ZhouYinVo;
            if(_loc3_)
            {
               resvo = ResourceManager.getIns().getResourcesByID(_loc3_.resourceId);
            }
         }
         if(resvo)
         {
            if(resvo.resourceType == 13)
            {
               _loc1_ = new BundleLoader();
               if(resvo.battle)
               {
                  _loc1_.add(resvo.getManBattleURL() + ".swf","bytes");
                  AssetManager.getIns().addBattleByUrl(resvo.getManBattleURL() + ".swf");
               }
               if(resvo.normal)
               {
                  _loc1_.add(AssetsURL.getAssetsUrl("man/" + resvo.normal),"swf");
                  AssetManager.getIns().addBattleByUrl(AssetsURL.getAssetsUrl("man/" + resvo.normal));
               }
               _loc2_ = resvo.getManBattle2URL();
               if(_loc2_)
               {
                  for each(var _loc4_ in _loc2_)
                  {
                     _loc1_.add(_loc4_ + ".swf","bytes");
                     AssetManager.getIns().addBattleByUrl(_loc4_ + ".swf");
                  }
               }
               _loc1_.addEventListener("loadcomplete",onLoadC);
               _loc1_.start();
            }
         }
      }
      
      protected function onLoadC(param1:Event) : void
      {
         var self:ZhouYinRes;
         var url2:String;
         var event:Event = param1;
         var url:String = AssetsURL.getAssetsUrl("man/" + resvo.battle);
         var bar2:Object = this.resvo.getManBattle2URL();
         var t:int = 1;
         if(bar2)
         {
            t += bar2.length;
         }
         self = this;
         DragonResourceManager.getIns().addBattleDisposeUrl(url);
         DragonResourceManager.getIns().build13(url,function():void
         {
            var _loc2_:int = int(t - 1);
            t = _loc2_;
            SimpleTextLog.getIns().log2("t2=",t);
            if(t == 0)
            {
               self.onFacComplete(null);
            }
         });
         if(bar2)
         {
            for each(url2 in bar2)
            {
               DragonResourceManager.getIns().addBattleDisposeUrl(url2);
               DragonResourceManager.getIns().build13(url2,function():void
               {
                  var _loc2_:int = int(t - 1);
                  t = _loc2_;
                  SimpleTextLog.getIns().log2("t2=",t);
                  if(t == 0)
                  {
                     self.onFacComplete(null);
                  }
               });
            }
         }
      }
      
      private function onFacComplete(param1:Event = null) : void
      {
         var _loc2_:AssetItem = null;
         var _loc4_:Dictionary = null;
         var _loc3_:String = AssetsURL.getAssetsUrl("man/" + resvo.battle);
         _loc2_ = AssetManager.getIns().getAsset(_loc3_);
         if(!_loc2_)
         {
            _loc3_ = AssetsURL.getAssetsUrl("man/" + resvo.normal);
            _loc2_ = AssetManager.getIns().getAsset(_loc3_);
         }
         ManResourceManager.getIns().buildResourceByMan(this.resourceKey,_loc2_,true,1,false,false,false,null,this.resvo);
         _loc4_ = ManResourceManager.getIns().getResourceByManId(this.resourceKey);
         if(_loc4_)
         {
            _loc4_["armature"] = AssetsURL.getAssetsUrl("man/" + resvo.battle);
            SimpleTextLog.getIns().log("ZhouYin resource ready: " + this.zyid + " key=" + this.resourceKey + " armature=" + _loc4_["armature"]);
         }
         start();
         resvo = null;
      }
   }
}

