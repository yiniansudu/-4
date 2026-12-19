package modules.activity.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ShouyouMediator extends Mediator
   {
      
      protected var _viewer:ShouyouView;
      
      protected var container:Sprite;
      
      public function ShouyouMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         init();
      }
      
      protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new ShouyouView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_1").addEventListener("click",onClick);
         _viewer.getBtn("btn_2").addEventListener("click",onClick);
         _viewer.getBtn("btn_3").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_.name == "btn_close")
         {
            facade.sendNotification("CLOSE_MAIN");
         }
         else if(_loc2_.name == "btn_1")
         {
            Unify.openWebByUrl("https://news.4399.com/zmxyol2/");
         }
         else if(_loc2_.name == "btn_2")
         {
            Unify.openWebByUrl("http://a.4399.cn/game-id-96569.html");
         }
         else if(_loc2_.name == "btn_3")
         {
            Unify.openWebByUrl("http://a.4399.cn/game-id-96465.html");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOUYOU"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SHOUYOU" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_1").removeEventListener("click",onClick);
         _viewer.getBtn("btn_2").removeEventListener("click",onClick);
         _viewer.getBtn("btn_3").removeEventListener("click",onClick);
         super.onRemove();
      }
   }
}

