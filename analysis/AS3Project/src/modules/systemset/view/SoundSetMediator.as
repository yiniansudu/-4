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
   
   public class SoundSetMediator extends Mediator
   {
      
      private var _viewer:SoundSetView;
      
      private var container:Sprite;
      
      public function SoundSetMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new SoundSetView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("change",onSendMessage);
         _viewer.newAddEventListener("event-up",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:SystemVo = GameData.systemData.readSo();
         var _loc2_:Object = param1.data;
         switch(_loc2_.type)
         {
            case "openClose":
               _loc3_.setGameSound();
               facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,_loc3_.gameSound);
               GameData.systemData.writeSo(_loc3_);
               break;
            case "openSound":
               _loc3_.setGameSound(_loc2_.value);
               facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,_loc3_.gameSound);
               GameData.systemData.writeSo(_loc3_);
               break;
            case "effect":
               _loc3_.setSoundEffect(_loc2_.value);
               facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,2,_loc2_.value);
               if(param1.type == "event-up")
               {
                  GameData.systemData.writeSo(_loc3_);
               }
               break;
            case "background":
               _loc3_.setSoundBackground(_loc2_.value);
               facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,3,_loc2_.value);
               if(param1.type == "event-up")
               {
                  GameData.systemData.writeSo(_loc3_);
               }
               break;
            case "setNewOldSound":
               _loc3_.setGameSoundNewOld(_loc2_.value);
               GameData.systemData.writeSo(_loc3_);
               facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,4,_loc2_.value);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SOUND_SET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SOUND_SET" === _loc2_)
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

