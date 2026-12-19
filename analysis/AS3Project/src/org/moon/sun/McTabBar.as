package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import org.moon.TabBar;
   import org.moon.TextManager;
   import org.moon.basic.BasicButton;
   
   public class McTabBar extends TabBar
   {
      
      private var btnWidth:int = 0;
      
      public var mcButtons:Array = [];
      
      public function McTabBar()
      {
         super();
      }
      
      public function addMcItem(param1:McButton) : void
      {
         var _loc2_:int = int(buttons.length);
         param1.name = "index-" + _loc2_;
         param1.newAddEventListener("event-up",onHandlerEvent);
         mcButtons.push(param1.buttonmc);
         buttons.push(param1);
      }
      
      public function addClassItem(param1:Class, param2:Class, param3:int = 2) : void
      {
         var _loc8_:int = 0;
         var _loc5_:McButton = null;
         var _loc6_:MovieClip = null;
         var _loc7_:TextField = null;
         var _loc4_:int = 0;
         if(param3 > 1)
         {
            _loc8_ = 0;
            while(_loc8_ < param3)
            {
               _loc5_ = new McButton();
               _loc6_ = new param1();
               _loc5_.buttonmc = _loc6_;
               btnWidth = _loc6_.width + gad;
               _loc6_.x = btnWidth * _loc8_;
               _loc5_.name = "index-" + _loc8_;
               _loc7_ = TextManager.createTextField(0,0,31,25,"center",20,16777215,true);
               _loc7_.text = String(_loc8_ + 1);
               _loc4_ = _loc8_ < 9 ? 8 : 4;
               _loc5_.addIcon(_loc7_,_loc4_,3);
               _loc5_.newAddEventListener("event-up",onHandlerEvent);
               buttons.push(_loc5_);
               this.addChild(_loc6_);
               _loc8_++;
            }
         }
      }
      
      public function removeBtnEvent(param1:int) : void
      {
         var _loc2_:McButton = getMcButtonByIndex(param1);
         _loc2_.newRemoveEventListener("event-up",onHandlerEvent);
      }
      
      public function setCenterMove(param1:int, param2:int) : void
      {
         var _loc3_:int = btnWidth * buttons.length;
         this.x = param1 - (_loc3_ >> 1);
         this.y = param2;
      }
      
      public function getButtons() : Vector.<BasicButton>
      {
         return buttons;
      }
      
      public function getMcButtonByIndex(param1:int) : McButton
      {
         return buttons[param1] as McButton;
      }
      
      public function get totalPage() : int
      {
         return buttons.length;
      }
   }
}

