package modules.antiAddiction
{
   import modules.ModuleBasic;
   import modules.antiAddiction.view.AABasic;
   import modules.antiAddiction.view.EighteenPanel;
   import modules.antiAddiction.view.HomePanel;
   import modules.antiAddiction.view.InputPanel;
   import modules.antiAddiction.view.RewardPanel;
   import modules.antiAddiction.view.WarnPanel;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class AntiAddictionModule extends ModuleBasic
   {
      
      private var viewer:AABasic;
      
      private var cancelNum:int = 0;
      
      private var isTwoInput:Boolean = false;
      
      public function AntiAddictionModule()
      {
         super();
      }
      
      public function initView(param1:String) : void
      {
         if(viewer)
         {
            viewer.removeFromParent(true);
            viewer = null;
         }
         viewer = this.create(param1);
         this.addChild(viewer);
      }
      
      protected function create(param1:String) : AABasic
      {
         EighteenPanel;
         HomePanel;
         InputPanel;
         RewardPanel;
         WarnPanel;
         var _loc2_:Class = Unify.getClassByName("modules.antiAddiction.view." + param1);
         viewer = new _loc2_() as AABasic;
         viewer.initView(param1);
         viewer.newAddEventListener("event-click",this.onClick);
         return viewer;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(viewer is HomePanel)
         {
            this.initView("InputPanel");
         }
         else if(viewer is InputPanel)
         {
            if(param1.data == "btnSure")
            {
               this.newDispatchEvent("event-click",viewer.param,"complete");
            }
            else
            {
               cancelNum = cancelNum + 1;
               if(cancelNum == 2)
               {
                  this.newDispatchEvent("event-click",null,"over");
                  return;
               }
               this.initView("WarnPanel");
            }
            if(isTwoInput)
            {
               this.initView("RewardPanel");
            }
         }
         else if(viewer is WarnPanel)
         {
            if(param1.data == "btnSure")
            {
               this.initView("InputPanel");
            }
            else
            {
               this.newDispatchEvent("event-click",null,"over");
            }
         }
         else if(viewer is RewardPanel)
         {
            if(param1.data == "btnSure")
            {
               this.newDispatchEvent("event-click",null,"add");
            }
            else
            {
               this.newDispatchEvent("event-click",null,"over");
            }
         }
         else if(viewer is EighteenPanel)
         {
            if(param1.data == "btnSure")
            {
               this.initView("RewardPanel");
            }
            else
            {
               this.initView("InputPanel");
               viewer.setChange();
               isTwoInput = true;
            }
         }
      }
      
      public function updateView(param1:Object) : void
      {
         if(param1.reconfirm == 0)
         {
            this.initView("RewardPanel");
         }
         else
         {
            this.initView("EighteenPanel");
         }
      }
   }
}

