package modules.systemset
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.GameData;
   import modules.ModuleBasic;
   import modules.systemset.model.SystemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class SystemSetModule extends ModuleBasic
   {
      
      private var mcbuttons:Vector.<McButton>;
      
      private var soundBtn:McButton;
      
      private var qualityBtn:McButton;
      
      private var iconSetBtn:McButton;
      
      public function SystemSetModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "systemset";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         createButton();
      }
      
      private function createButton() : void
      {
         var _loc8_:int = 0;
         var _loc3_:McButton = null;
         var _loc2_:MovieClip = null;
         var _loc1_:MovieClip = null;
         mcbuttons = new Vector.<McButton>();
         var _loc4_:Array = [];
         _loc8_ = 1;
         while(_loc8_ <= 6)
         {
            _loc3_ = new McButton();
            _loc2_ = getMovieClip("btn_txt");
            _loc3_.buttonmc = getMovieClip("btn_bg");
            mainContent.addChild(_loc3_.buttonmc);
            _loc3_.buttonmc.x = 372;
            _loc3_.buttonmc.y = 140 + (_loc8_ - 1) * 40;
            _loc3_.addIcon(_loc2_);
            _loc3_.isButtonModel = true;
            _loc3_.addEvent();
            _loc3_.name = "btn_" + _loc8_;
            _loc3_.newAddEventListener("event-up",onClick);
            mcbuttons.push(_loc3_);
            _loc2_.gotoAndStop(_loc8_);
            _loc4_.push(_loc3_.buttonmc);
            _loc8_++;
         }
         var _loc7_:SystemVo = GameData.systemData.readSo();
         var _loc6_:int = 8;
         var _loc5_:int = 145;
         if(Unify.playerIsFight)
         {
            _loc6_ = 14;
            _loc1_ = _loc4_.pop();
            _loc1_.parent.removeChild(_loc1_);
            _loc5_ = 160;
         }
         Unify.displayRank(_loc4_,1,0,_loc6_,372,_loc5_);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         var num:int = int(_loc2_.name.split("_")[1]);
         if(num == 1 && LocalServerMethod.gameConfig.isContinueSave.number == 1)
         {
            LocalHold.saveDataAll();
            CreateComponent.createAutoWarnBar("保存成功");
         }
         backFunction(num);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         for each(var _loc1_ in mcbuttons)
         {
            _loc1_.isButtonModel = false;
            _loc1_.removeEvent();
            _loc1_.newRemoveEventListener("event-up",onClick);
            _loc1_.dispose();
            _loc1_ = null;
         }
         mcbuttons.length = 0;
         mcbuttons = null;
         super.destroy();
      }
      
      public function setSoundBtn(param1:int) : void
      {
         MovieClip(soundBtn.getIcon()).gotoAndStop("sound");
      }
      
      public function setQualityBtn(param1:int) : void
      {
         MovieClip(qualityBtn.getIcon()).gotoAndStop("quality" + param1);
      }
      
      public function setHasNew(param1:int) : void
      {
         MovieClip(iconSetBtn.getIcon()).gotoAndStop(["IconClose","IconOpen"][param1]);
      }
   }
}

