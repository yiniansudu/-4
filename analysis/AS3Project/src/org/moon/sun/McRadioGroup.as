package org.moon.sun
{
   import org.moon.basic.BasicBar;
   import org.moon.event.MoonEvent;
   
   public class McRadioGroup extends BasicBar
   {
      
      private var mcCheckBoxs:Vector.<McCheckBox> = new Vector.<McCheckBox>();
      
      public function McRadioGroup()
      {
         super();
      }
      
      public function addMcCheckBox(param1:McCheckBox) : void
      {
         mcCheckBoxs.push(param1);
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McCheckBox = null;
         _loc2_ = 0;
         while(_loc2_ < mcCheckBoxs.length)
         {
            _loc1_ = mcCheckBoxs[_loc2_];
            _loc1_.buttonmc.y = (_loc1_.buttonmc.height + gad) * _loc2_;
            _loc1_.addEvent();
            _loc1_.isButtonModel = true;
            _loc1_.newAddEventListener("event-down",onMoonHandler);
            this.addChild(_loc1_.buttonmc);
            _loc2_++;
         }
      }
      
      private function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:McCheckBox = param1.currentTarget as McCheckBox;
         _loc3_ = 0;
         while(_loc3_ < mcCheckBoxs.length)
         {
            mcCheckBoxs[_loc3_].index = 0;
            mcCheckBoxs[_loc3_].setStatc();
            if(mcCheckBoxs[_loc3_] == _loc2_)
            {
               _barIndex = _loc3_;
            }
            _loc3_++;
         }
         _loc2_.index = 1;
         _loc2_.setStatc();
         this.newDispatchEvent("change",barIndex);
      }
      
      public function devRadioInit() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < mcCheckBoxs.length)
         {
            mcCheckBoxs[_loc1_].index = 0;
            mcCheckBoxs[_loc1_].setStatc();
            _loc1_++;
         }
      }
      
      override public function set barIndex(param1:int) : void
      {
         _barIndex = param1;
         mcCheckBoxs[param1].index = 1;
         mcCheckBoxs[param1].setStatc();
      }
      
      public function getMcCheckBoxByIndex(param1:int) : McCheckBox
      {
         return mcCheckBoxs[param1];
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McCheckBox = null;
         _loc2_ = 0;
         while(_loc2_ < mcCheckBoxs.length)
         {
            _loc1_ = mcCheckBoxs[_loc2_];
            _loc1_.removeEvent();
            _loc1_.newRemoveEventListener("event-down",onMoonHandler);
            _loc1_.removeFromParent(true);
            _loc2_++;
         }
         mcCheckBoxs.length = 0;
         mcCheckBoxs = null;
         super.dispose();
      }
   }
}

