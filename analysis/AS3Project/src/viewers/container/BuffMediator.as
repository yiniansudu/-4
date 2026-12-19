package viewers.container
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.BuffSceneVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BuffMediator extends Mediator
   {
      
      public static const NAME:String = "BuffMediator";
      
      private var _viewer:BuffViewer;
      
      public function BuffMediator(param1:Object = null)
      {
         super("BuffMediator",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _viewer = viewComponent as BuffViewer;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfShowGameMenu","nfGoToTown","NF_START_BATTLE","NF_DEL_SCENE_BUFF","NF_UPDATE_BUFF_SCENE","NF_BUFF_SHOWHIDE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case "nfShowGameMenu":
               _viewer.visible = false;
               break;
            case "nfGoToTown":
               if(UserModelManager.getIns().townID == 0)
               {
                  _viewer.visible = false;
               }
               else
               {
                  _viewer.visible = true;
                  _viewer.buffInTown();
               }
               break;
            case "NF_START_BATTLE":
               _viewer.visible = true;
               _viewer.buffInBattle();
               setTimeout((function():*
               {
                  var delay:Function;
                  return delay = function():void
                  {
                     var _loc1_:Sprite = _viewer.parent as Sprite;
                     if(_loc1_)
                     {
                        _loc1_.setChildIndex(_viewer,_loc1_.numChildren - 1);
                     }
                  };
               })(),100);
               break;
            case "NF_DEL_SCENE_BUFF":
               _viewer.delBuff(notification.getBody() as BuffSceneVo);
               break;
            case "NF_ADD_SCENE_BUFF":
               _viewer.addBuff();
               break;
            case "NF_UPDATE_BUFF_SCENE":
               if(GameData.playerIsInTown)
               {
                  _viewer.buffInTown();
               }
               else
               {
                  _viewer.buffInBattle();
               }
               break;
            case "NF_BUFF_SHOWHIDE":
               _viewer.visible = notification.getBody() as Boolean;
         }
      }
   }
}

