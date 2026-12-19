package viewers.container.uis
{
   import com.bit101.components.Window;
   import edit.SkillEdit;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   
   public class DebugWindow extends Window
   {
      
      public var skillEdit:SkillEdit;
      
      public function DebugWindow(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:String = "Window")
      {
         super(param1,param2,param3,param4);
      }
      
      public function destroy() : void
      {
         if(skillEdit)
         {
            skillEdit.destroy();
         }
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
      
      override protected function onMinimize(param1:MouseEvent) : void
      {
         super.onMinimize(param1);
         if(stage)
         {
            stage.focus = null;
         }
      }
   }
}

