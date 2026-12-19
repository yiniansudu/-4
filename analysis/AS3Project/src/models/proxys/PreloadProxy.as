package models.proxys
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.net.vo.AssetVO;
   import models.managers.ResourceManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PreloadProxy extends Proxy
   {
      
      public function PreloadProxy()
      {
         super("PreloadProxy",data);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         loadcg();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      private function loadcg() : void
      {
         var _loc1_:String = AssetsURL.PATH + "assets/data/gameresourcesZm4_20250210_1.xml";
         AssetManager.getIns().loadAsset(_loc1_,"bytes",onc2);
      }
      
      private function onc2(... rest) : void
      {
         var _loc4_:AssetVO = null;
         var _loc6_:AssetItem = rest[0];
         var _loc7_:XML = XML(_loc6_.data);
         _loc6_.destory();
         var _loc8_:Vector.<AssetVO> = new Vector.<AssetVO>();
         for each(var _loc5_ in _loc7_.preload.item)
         {
            _loc4_ = new AssetVO(AssetsURL.PATH + _loc5_.url,_loc5_.type,{"name":_loc5_.name.toString()});
            ResourceManager.getIns().addAssetVo(_loc4_,true,_loc5_.url);
            _loc8_.push(_loc4_);
         }
         for each(var _loc2_ in _loc7_.town.item)
         {
            _loc2_.url = AssetsURL.PATH + _loc2_.url;
            _loc4_ = new AssetVO(_loc2_.url,_loc2_.type,{"name":_loc2_.name.toString()});
            ResourceManager.getIns().addAssetVo(_loc4_,false,null);
         }
         for each(var _loc3_ in _loc7_.other.item)
         {
            _loc3_.url = AssetsURL.PATH + _loc3_.url;
            _loc4_ = new AssetVO(_loc3_.url,_loc3_.type,{"name":_loc3_.name.toString()});
            ResourceManager.getIns().addAssetVo(_loc4_,false,null);
         }
         facade.sendNotification("nfGameResourceLoadComplete");
         facade.sendNotification("loadBundleAssets",_loc8_,"1");
      }
   }
}

