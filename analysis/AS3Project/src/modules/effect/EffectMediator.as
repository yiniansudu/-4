package modules.effect
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.container.layers.UILayer;
   import viewers.container.layers.UILayerMediator;
   
   public class EffectMediator extends Mediator
   {
      
      private var _viewer:EffectView = new EffectView();
      
      public function EffectMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_EFFECT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:String = param1.getName();
         if("OPEN_EFFECT" === _loc3_)
         {
            _loc2_ = param1.getBody().effect;
            if(_loc2_)
            {
               _viewer.addData(param1.getBody());
               addChild(_viewer);
            }
         }
      }
      
      public function addChild(param1:DisplayObject) : void
      {
         getUILayer().addChild(param1);
      }
      
      public function getUILayer() : UILayer
      {
         var _loc1_:UILayerMediator = facade.retrieveMediator("UILayerMediator") as UILayerMediator;
         return _loc1_.getViewComponent() as UILayer;
      }
   }
}

