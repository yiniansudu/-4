package modules.magicweapon.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MagWashMediator extends Mediator
   {
      
      private var _viewer:MagWashView;
      
      private var container:Sprite;
      
      private var param:Object;
      
      public function MagWashMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new MagWashView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_reset").addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_reset":
               if(_viewer.isCanReset)
               {
                  _viewer.againSure(0,Unify.tip(285,_viewer.lockCountUseItemNum)).backFunction = function():void
                  {
                     param["resetType"] = 4;
                     param["lock"] = _viewer.lock;
                     facade.sendNotification("OPEN_PROPERTY",param);
                  };
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WASH","UPDATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WASH":
               param = param1.getBody();
               container.addChild(_viewer);
               _viewer.initLock();
               _viewer.updateText();
               break;
            case "UPDATE":
               if(_viewer.parent)
               {
                  _viewer.updateText();
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_reset").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

