package modules.systemset.view
{
   import flash.display.MovieClip;
   import models.GameData;
   import modules.basic.BasicView;
   import modules.systemset.model.SystemVo;
   import org.moon.SliderBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McSliderBar;
   import org.moon.sun.McTabBar;
   
   public class SoundSetView extends BasicView
   {
      
      private var btnSound:McMoreButton;
      
      private var tabbarSound:McTabBar;
      
      private var effect:McSliderBar;
      
      private var background:McSliderBar;
      
      public function SoundSetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "systemset";
         mainPanel = getMovieClip("soundSet");
         btnSound = createMcMoreButton("btn_sound");
         tabbarSound = this.getMcTabBar(["btn_sound_new","btn_sound_old"],mainPanel);
         effect = createSliderBar(mainPanel.effect);
         background = createSliderBar(mainPanel.background);
         var _loc1_:SystemVo = GameData.systemData.readSo();
         changeButtonSound(_loc1_.gameSound);
         changeSoundEffect(_loc1_.soundEffect);
         changeSoundBackground(_loc1_.soundBackground);
         tabbarSound.tabbarIndex = 1 - _loc1_.gameSoundNewOld;
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
      
      private function changeSoundBackground(param1:Number) : void
      {
         background.value = param1;
         background.resetBar();
      }
      
      private function changeSoundEffect(param1:Number) : void
      {
         effect.value = param1;
         effect.resetBar();
      }
      
      private function createSliderBar(param1:MovieClip) : McSliderBar
      {
         var _loc2_:McSliderBar = new McSliderBar();
         _loc2_.barmc = param1.bar;
         _loc2_.progressmc = param1.progress;
         _loc2_.newAddEventListener("change",soundControl);
         _loc2_.newAddEventListener("event-up",soundControl);
         _loc2_.name = param1.name;
         return _loc2_;
      }
      
      private function soundControl(param1:MoonEvent) : void
      {
         if(this.parent == null)
         {
            trace("没有加载到舞台上不能控制");
            return;
         }
         var _loc3_:SliderBar = param1.currentTarget as SliderBar;
         var _loc2_:Object = {
            "type":_loc3_.name,
            "value":_loc3_.value
         };
         if(param1.type == "change")
         {
            this.newDispatchEvent("change",_loc2_);
         }
         else
         {
            this.newDispatchEvent("event-up",_loc2_);
            if(btnSound.currentPage == 0)
            {
               this.openSound();
            }
         }
      }
      
      protected function openSound() : void
      {
         changeButtonSound(1);
         this.newDispatchEvent("change",{
            "type":"openSound",
            "value":1
         });
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         changeButtonSound(1 - btnSound.currentPage);
         this.newDispatchEvent("change",{"type":"openClose"});
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         if(this.parent)
         {
            _loc2_ = 1 - tabbarSound.tabbarIndex;
            this.newDispatchEvent("change",{
               "type":"setNewOldSound",
               "value":_loc2_
            });
         }
      }
      
      private function changeButtonSound(param1:int) : void
      {
         btnSound.setCurrentFame(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

