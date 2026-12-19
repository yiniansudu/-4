package modules.activity.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class XsrqMediator extends Mediator
   {
      
      protected var _viewer:XsrqView;
      
      protected var container:Sprite;
      
      public function XsrqMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         init();
      }
      
      protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new XsrqView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_.name == "btn_close")
         {
            facade.sendNotification("CLOSE_MAIN");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_XSRQ"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_XSRQ" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         super.onRemove();
      }
   }
}

