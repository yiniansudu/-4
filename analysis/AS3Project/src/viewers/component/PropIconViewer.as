package viewers.component
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import modules.utils.prop.Prop;
   import org.moon.TipsManager;
   
   public class PropIconViewer extends Prop
   {
      
      private var uiClass:Class;
      
      public function PropIconViewer(param1:int, param2:Class)
      {
         this.uiClass = param2;
         super(param1);
      }
      
      override protected function init(param1:Event) : void
      {
         super.init(param1);
         this.addEventListener("mouseOver",onMouseOver);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().ShowPropTips(this,this,"backpack");
      }
      
      override protected function addIcon() : void
      {
         super.addIcon();
         if(!icon)
         {
         }
         addChildAt(new uiClass(),0);
      }
   }
}

