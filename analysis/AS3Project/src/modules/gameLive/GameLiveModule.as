package modules.gameLive
{
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class GameLiveModule extends ModuleBasic
   {
      
      public var gameLiveVo:ActivityVo;
      
      public var isTime:Boolean;
      
      public var content:String;
      
      public function GameLiveModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "gameLive";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         var _loc1_:TextField = CreateComponent.createTextMultiline(380,265,286,78,"none",20);
         _loc1_.htmlText = ItemVoManager.getIns().getTipsContentById(127);
         this.addChild(_loc1_);
         checkGameLive();
      }
      
      private function checkGameLive() : void
      {
         isTime = false;
         gameLiveVo = ItemVoManager.getIns().getActivityById(229);
         if(isOpen(gameLiveVo))
         {
            isTime = true;
         }
         else
         {
            gameLiveVo = ItemVoManager.getIns().getActivityById(230);
            if(isOpen(gameLiveVo))
            {
               isTime = true;
            }
            else
            {
               gameLiveVo = ItemVoManager.getIns().getActivityById(234);
               if(isOpen(gameLiveVo))
               {
                  isTime = true;
               }
            }
         }
         if(isTime)
         {
            content = gameLiveVo.url;
         }
         else
         {
            content = ItemVoManager.getIns().getTipsContentById(126);
         }
      }
      
      private function isOpen(param1:ActivityVo) : Boolean
      {
         return Unify.isTimeWithin(param1.shelfTime,param1.underTime);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

