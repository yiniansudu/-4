package viewers
{
   import com.game.net.AssetManager;
   import flash.text.Font;
   import models.GameData;
   import models.managers.FontBattle;
   import models.managers.MusicManager;
   import modules.utils.Unify;
   import org.moon.AutoWarnBar;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import utils.BrowserInfo;
   
   public class PreloadMediator extends Mediator
   {
      
      public static const NAME:String = "PreloadMediator";
      
      public function PreloadMediator(param1:Object = null)
      {
         super("PreloadMediator",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGameResourceLoadComplete","nfLoadBundleAssetsComplete","NF_ERROR_MESSAGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         trace("handleNotification: " + param1.getName(),param1.getBody());
         switch(param1.getName())
         {
            case "nfGameResourceLoadComplete":
               loadPreloadAssets(param1.getBody);
               break;
            case "nfLoadBundleAssetsComplete":
               loadPreloadAssetsOk(param1.getBody());
               break;
            case "NF_ERROR_MESSAGE":
               this.error(param1.getBody() as String);
         }
      }
      
      private function loadPreloadAssetsOk(param1:Object) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = undefined;
         var _loc6_:* = undefined;
         var _loc3_:Class = AssetManager.getIns().getClass("font","fonthk");
         FontBattle.addGlobal(_loc3_);
         FontBattle.setGlobal();
         var _loc5_:Array = Font.enumerateFonts(false);
         if(param1 == "1")
         {
            _loc4_ = AssetManager.getIns().getAssetByName("serverProtos").data;
            _loc2_ = AssetManager.getIns().getAssetByName("clientProtos").data;
            GameData.protos.server = _loc4_.toString();
            GameData.protos.client = _loc2_.toString();
            _loc6_ = new Main();
            Preload(viewComponent).addChild(_loc6_);
            facade.registerMediator(new MainMediator(_loc6_,onMainReady));
         }
      }

      private function onMainReady() : void
      {
         Preload(viewComponent).addChild(viewComponent.loadingBar);
         MusicManager.getIns().initVom(0,0);
         BrowserInfo.getBrowserInfo();
         Unify.log("BrowserInfo.info=" + BrowserInfo.info);
         LocalHold.showMsg("活动new PlatromActive(Preload(viewComponent));");
      }
      
      private function loadPreloadAssets(param1:*) : void
      {
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      public function hide() : void
      {
         viewComponent.loadingBar.visible = false;
      }
      
      public function show() : void
      {
         viewComponent.loadingBar.visible = true;
      }
      
      public function error(param1:String) : void
      {
         var _loc2_:AutoWarnBar = null;
         if(param1)
         {
            _loc2_ = new AutoWarnBar();
            param1 = "<font color=\'#ffffff\'>" + param1 + "</font>";
            _loc2_.label = param1;
            _loc2_.start(4);
            viewComponent.addChild(_loc2_);
         }
      }
   }
}

