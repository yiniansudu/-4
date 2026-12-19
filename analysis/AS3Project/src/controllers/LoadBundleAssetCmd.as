package controllers
{
   import com.game.net.BundleLoader;
   import com.game.net.vo.AssetVO;
   import flash.events.Event;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.PreloadMediator;
   
   public class LoadBundleAssetCmd extends SimpleCommand
   {
      
      private var _pm:PreloadMediator;
      
      private var _type:String;
      
      private var _bun:BundleLoader;
      
      public function LoadBundleAssetCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc3_:AssetVO = null;
         _type = param1.getType();
         _pm = facade.retrieveMediator("PreloadMediator") as PreloadMediator;
         _pm.show();
         var _loc2_:Vector.<AssetVO> = param1.getBody() as Vector.<AssetVO>;
         _bun = new BundleLoader();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            _bun.add(_loc3_.url,_loc3_.type);
            _loc4_++;
         }
         _bun.addEventListener("loadcomplete",onc);
         _bun.start();
      }
      
      protected function onc(param1:Event) : void
      {
         _bun.destroy();
         _bun = null;
         facade.sendNotification("nfLoadBundleAssetsComplete",_type);
      }
   }
}

