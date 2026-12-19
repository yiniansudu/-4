package modules.systemset.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.constants.Const;
   import modules.systemset.model.SystemVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class DetailSetMediator extends Mediator
   {
      
      private var _viewer:DetailSetView;
      
      private var container:Sprite;
      
      public function DetailSetMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new DetailSetView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_second").addEventListener("click",onClick);
         _viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:SystemVo = GameData.systemData.readSo();
         var _loc2_:Object = param1.data;
         switch(_loc2_.type)
         {
            case "setQuality":
               _loc3_.gameQuality = _loc2_.value;
               GameData.systemData.writeSo(_loc3_);
               facade.sendNotification(Const.CMD_GAME_QUALITY_CHANGE,_loc3_.gameQuality);
               break;
            case "setNew":
               _loc3_.hasNew = _loc2_.value;
               GameData.systemData.writeSo(_loc3_);
               break;
            case "reHP":
            case "reMP":
            case "reduceMp":
            case "didan":
               _loc3_[_loc2_.type] = 1 - _loc2_.value;
               GameData.systemData.writeSo(_loc3_);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_second":
               facade.sendNotification(Const.CLOSE_MODULE);
               facade.sendNotification("CMD_SECOND_PASSWORD",null,"set");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DETAIL_SET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_DETAIL_SET" === _loc2_)
         {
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

