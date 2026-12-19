package modules.backPack.view
{
   import modules.backPack.model.BackpackModelManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McCheckBox;
   
   public class AKeySaleView extends BasicView
   {
      
      private var buttons:Vector.<McCheckBox> = new Vector.<McCheckBox>();
      
      private var num:int = 5;
      
      public function AKeySaleView()
      {
         super();
         this.moduleName = "backpack";
      }
      
      override protected function render() : void
      {
         var _loc1_:int = 0;
         mainPanel = getMovieClip("sale_panel");
         this.addChild(mainPanel);
         createMcButton("btn_sure");
         createMcButton("btn_cancel");
         _loc1_ = 0;
         while(_loc1_ < num)
         {
            buttons.push(getMcCheckBox("checkbox_" + _loc1_));
            _loc1_++;
         }
         buttons[0].index = 1;
      }
      
      private function getMcCheckBox(param1:String) : McCheckBox
      {
         var _loc2_:McCheckBox = new McCheckBox();
         _loc2_.buttonmc = mainPanel[param1];
         _loc2_.addEvent();
         _loc2_.isButtonModel = true;
         _loc2_.newAddEventListener("event-down",onMoonHandler);
         return _loc2_;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var data:Array;
         var isWarn:Boolean;
         var isSecondTip:Boolean;
         var box:McCheckBox;
         var quality:int;
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         var button:BasicButton = e.currentTarget as BasicButton;
         var param:Object = {};
         if(button.name.split("_")[0] == "btn")
         {
            if(button.name.split("_")[1] == "sure")
            {
               data = [];
               for each(box in buttons)
               {
                  if(box.index == 1)
                  {
                     quality = int(box.name.split("_")[1]);
                     data.push(quality);
                     if(quality >= 3)
                     {
                        isWarn = true;
                     }
                     if(BackpackModelManager.getIns().isHaveInlayInfo(quality))
                     {
                        CreateComponent.createAutoWarnBar("",3,89);
                        return;
                     }
                     if(BackpackModelManager.getIns().isHaveHeightLevel(quality))
                     {
                        Unify.alert(402);
                        return;
                     }
                  }
               }
               param.data = data;
               param.isWarn = false;
               if(isSecondTip == true)
               {
                  warnBar = CreateComponent.createWarnBar("你确定卖出有收藏价值的装备吗？",103);
                  warnBar.newAddEventListener("sure",(function():*
                  {
                     var onWarn:Function;
                     return onWarn = function(param1:MoonEvent):void
                     {
                        if(isWarn == false)
                        {
                           newDispatchEvent("change",param);
                        }
                        else
                        {
                           saleHeightQualy(param);
                        }
                     };
                  })());
                  this.removeFromParent();
                  return;
               }
               if(isWarn == true)
               {
                  saleHeightQualy(param);
                  this.removeFromParent();
                  return;
               }
               this.newDispatchEvent("change",param);
            }
            this.removeFromParent();
         }
      }
      
      protected function saleHeightQualy(param1:Object) : void
      {
         var param:Object = param1;
         var warnBar:WarnBar = CreateComponent.createWarnBar("你确定要出售紫色品质以上的装备吗？");
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarnBar:Function;
            return onWarnBar = function(param1:MoonEvent):void
            {
               param.isWarn = true;
               newDispatchEvent("change",param);
            };
         })());
      }
      
      override public function dispose() : void
      {
         if(buttons)
         {
            for each(var _loc1_:McCheckBox in buttons)
            {
               _loc1_.newRemoveEventListener("event-down",onMoonHandler);
            }
            buttons.length = 0;
            buttons = null;
         }
         super.dispose();
      }
   }
}

