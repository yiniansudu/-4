package com.ywxgame.controllers
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ResourceManager;
   import modules.moduleNotice.ModuleNoticeMediator;
   import modules.moduleNotice.ModuleNoticeModule;
   import modules.moduleNotice.model.MNProxy;
   import modules.moduleNotice.utils.MNConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CheckModuleNoticeCmd extends UICommnd
   {
      
      private var assetName:String;
      
      public function CheckModuleNoticeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CHECK_MODULE_NOTICE";
         assetName = "moduleNotice";
         if(MNProxy.isOpen)
         {
            if(facade.hasMediator(assetName) == false)
            {
               AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("moduleNotice"),"swf",onLoadC,onProgree);
            }
            else
            {
               facade.sendNotification(MNConst.UPDATE_MAIN);
            }
         }
         else
         {
            facade.sendNotification(MNConst.CLOSE_MAIN);
         }
      }
      
      override protected function onProgree(... rest) : void
      {
      }
      
      private function onLoadC(... rest) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:ModuleNoticeModule = new ModuleNoticeModule();
         var _loc4_:ModuleNoticeMediator = new ModuleNoticeMediator(assetName,_loc2_);
         facade.registerMediator(_loc4_);
         if(facade.hasMediator("RightBarMediator"))
         {
            _loc3_ = facade.retrieveMediator("RightBarMediator").getViewComponent();
            _loc3_.addChild(_loc2_);
         }
      }
   }
}

