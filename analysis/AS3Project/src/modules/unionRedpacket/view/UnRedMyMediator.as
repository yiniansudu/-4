package modules.unionRedpacket.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnRedMyMediator extends Mediator
   {
      
      private var _viewer:UnRedMyView;
      
      private var container:Sprite;
      
      public function UnRedMyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnRedMyView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      private function requestData() : void
      {
         _viewer.visible = false;
         var _loc1_:RequestVO = new RequestVO("scene.playerThirdHandler.getRedPacketInfo",{},onBackList);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function onBackList(param1:Object) : void
      {
         _viewer.visible = true;
         _viewer.setData(param1);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UN_RED_MY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_UN_RED_MY" === _loc2_)
         {
            requestData();
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

