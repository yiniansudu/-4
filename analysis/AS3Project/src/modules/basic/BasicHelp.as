package modules.basic
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import modules.utils.TipEvent;
   
   public class BasicHelp extends BasicView
   {
      
      public static const BTN_CZ:String = "btn_recharge";
      
      protected var keyName:String = "btn_help";
      
      protected var tipEvent:TipEvent;
      
      public function BasicHelp(param1:MovieClip)
      {
         this.mainPanel = param1;
         tipEvent = new TipEvent(this.mainPanel);
         super();
      }
      
      public function setHelpTipId(param1:int) : void
      {
         displayEvent(keyName,param1);
      }
      
      public function displayEvent(param1:String, param2:int = 0, param3:String = "") : void
      {
         tipEvent.addDisplayEvent(param1,param2,param3);
      }
      
      public function rectEvent(param1:String, param2:DisplayObject, param3:int = 0, param4:String = "", param5:Number = 0, param6:Function = null) : void
      {
         tipEvent.addRectEvent(param1,TipEvent.getRect(param2),param3,param4);
      }
      
      public function get tip() : TipEvent
      {
         return tipEvent;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         if(mainPanel.getChildByName(keyName))
         {
            mainPanel.getChildByName(keyName).visible = param1;
         }
      }
      
      override public function dispose() : void
      {
         tipEvent.dispose();
         tipEvent = null;
         super.dispose();
      }
   }
}

