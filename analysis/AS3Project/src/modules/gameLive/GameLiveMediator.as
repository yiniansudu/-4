package modules.gameLive
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import modules.MediatorBasic;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class GameLiveMediator extends MediatorBasic
   {
      
      private var _viewer:GameLiveModule;
      
      public function GameLiveMediator(param1:String = null, param2:Object = null)
      {
         NAME = param1;
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:int = 0;
         _viewer = viewComponent as GameLiveModule;
         super.onRegister();
         _loc1_ = 0;
         while(_loc1_ < _viewer.simpleteButtons.length)
         {
            _viewer.simpleteButtons[_loc1_].addEventListener("click",onSendMessage);
            _loc1_++;
         }
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_qz":
               Unify.openWebByUrl("https://my.4399.com/forums/mtag-82186");
               break;
            case "btn_jr":
               if(_viewer.isTime)
               {
                  Unify.openWebByUrl(_viewer.content);
               }
               else
               {
                  CreateComponent.createAutoWarnBar(_viewer.content,3);
               }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _viewer.simpleteButtons.length)
         {
            _viewer.simpleteButtons[_loc1_].removeEventListener("click",onSendMessage);
            _loc1_++;
         }
         _viewer.destroy();
         super.onRemove();
      }
   }
}

