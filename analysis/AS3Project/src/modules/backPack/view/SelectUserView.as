package modules.backPack.view
{
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class SelectUserView extends BasicView
   {
      
      private var buttons:Vector.<McButton> = new Vector.<McButton>();
      
      public function SelectUserView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = MaterialManager.getIns().getMovieClip("select_panel");
         this.addChild(mainPanel);
         buttons.push(createMcButton("btn_p1"));
         buttons.push(createMcButton("btn_p2"));
         buttons.push(createMcButton("btn_close"));
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         switch(_loc2_.name)
         {
            case "btn_p1":
               this.newDispatchEvent("change",1);
               break;
            case "btn_p2":
               this.newDispatchEvent("change",2);
         }
         this.removeFromParent();
      }
      
      override public function dispose() : void
      {
         if(buttons)
         {
            for each(var _loc1_:McButton in buttons)
            {
               _loc1_.removeEvent();
               _loc1_.newRemoveEventListener("event-down",onMoonHandler);
               _loc1_.dispose();
               _loc1_ = null;
            }
            buttons.length = 0;
            buttons = null;
         }
         this.removeFromParent(false);
         super.dispose();
      }
   }
}

