package org.moon.basic
{
   import flash.utils.Dictionary;
   import org.moon.utils.Scale9Image;
   
   public class BasicBar extends BasicContent
   {
      
      protected var buttonDic:Dictionary = new Dictionary();
      
      protected var buttons:Vector.<BasicButton> = new Vector.<BasicButton>();
      
      protected var _gad:int = 5;
      
      protected var modelType:String = "";
      
      protected var _barIndex:int;
      
      protected var background:Scale9Image;
      
      protected var _data:Array;
      
      public var dataObj:Object = {};
      
      public function BasicBar()
      {
         _width = 80;
         _height = 20;
         super();
      }
      
      public function get gad() : int
      {
         return _gad;
      }
      
      public function set gad(param1:int) : void
      {
         _gad = param1;
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         var _loc7_:Array = param1.split("-");
         var _loc5_:String = _loc7_[1];
         var _loc4_:String = _loc7_[2];
         var _loc6_:BasicButton = buttonDic[_loc5_];
         if(_loc7_[0] == modelType)
         {
            if(_loc4_ == "up")
            {
               _loc6_.setSkin("button-up",param2,param3);
            }
            else if(_loc4_ == "down")
            {
               _loc6_.setSkin("button-down",param2,param3);
            }
            else if(_loc4_ == "over")
            {
               _loc6_.setSkin("button-over",param2,param3);
            }
            else if(_loc4_ == "movieclip")
            {
               _loc6_.setSkin("button-movieclip",param2,param3);
            }
         }
      }
      
      protected function setBackground(param1:Object, param2:Object) : void
      {
         if(!background)
         {
            background = new Scale9Image(param1.clone());
            if(param2)
            {
               if(param2["rect"])
               {
                  background.scale9Grid = param2["rect"];
               }
            }
         }
      }
      
      public function get data() : Array
      {
         return _data;
      }
      
      public function set data(param1:Array) : void
      {
         _data = param1;
      }
      
      public function get barIndex() : int
      {
         return _barIndex;
      }
      
      public function get buttonmcs() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < buttons.length)
         {
            _loc1_.push(buttons[_loc2_].buttonmc);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function set barIndex(param1:int) : void
      {
         _barIndex = param1;
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         if(buttons)
         {
            _loc1_ = 0;
            while(_loc1_ < buttons.length)
            {
               buttons[_loc1_].dispose();
               buttons[_loc1_] = null;
               _loc1_++;
            }
            buttons.length = 0;
            buttons = null;
         }
         if(_data)
         {
            _data.length = 0;
            _data = null;
         }
         buttonDic = null;
         dataObj = null;
         super.dispose();
      }
   }
}

