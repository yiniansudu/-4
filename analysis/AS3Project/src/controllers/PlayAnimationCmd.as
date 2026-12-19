package controllers
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.component.AnimationMovieclip;
   
   public class PlayAnimationCmd extends UICommnd
   {
      
      private var _className:String;
      
      private var _xx:Number;
      
      private var _yy:Number;
      
      public function PlayAnimationCmd()
      {
         super();
         "playAnimation";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = param1.getBody().url as String;
         _className = param1.getBody().className;
         _xx = param1.getBody().x;
         _yy = param1.getBody().y;
         AssetManager.getIns().loadAsset(_loc2_,"swf",onC);
      }
      
      private function onC(... rest) : void
      {
         var _loc4_:AssetItem = rest[0];
         var _loc2_:Class = _loc4_.loaderInfo.applicationDomain.getDefinition(_className) as Class;
         var _loc3_:AnimationMovieclip = new AnimationMovieclip(_loc2_,false);
         addChild(_loc3_);
         _loc3_.mouseEnabled = _loc3_.mouseChildren = false;
         _loc3_.x = _xx;
         _loc3_.y = _yy;
      }
   }
}

