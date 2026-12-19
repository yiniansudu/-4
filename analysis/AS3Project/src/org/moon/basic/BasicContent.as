package org.moon.basic
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import org.moon.event.MoonEvent;
   import org.moon.utils.Scale9Image;
   
   public class BasicContent extends Sprite
   {
      
      private var dataEvent:Dictionary = new Dictionary();
      
      protected var dataSkin:Dictionary = new Dictionary();
      
      protected var _width:Number = -1;
      
      protected var _height:Number = -1;
      
      public function BasicContent()
      {
         super();
         initialization();
         this.addEventListener("addedToStage",init);
      }
      
      protected function initialization() : void
      {
      }
      
      protected function init(param1:Event) : void
      {
         this.removeEventListener("addedToStage",init);
         render();
      }
      
      protected function render() : void
      {
      }
      
      public function move(param1:Number, param2:Number) : void
      {
         this.x = param1;
         this.y = param2;
      }
      
      public function setSize(param1:Number = -1, param2:Number = -1) : void
      {
         _width = param1;
         _height = param2;
      }
      
      public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         var _loc4_:Scale9Image = null;
         if(param2 is BitmapData)
         {
            _loc4_ = new Scale9Image(param2.clone());
            if(param3)
            {
               if(param3["rect"])
               {
                  _loc4_.scale9Grid = param3["rect"];
               }
            }
            dataSkin[param1] = _loc4_;
         }
         else if(param2 is Class)
         {
            dataSkin[param1] = new param2();
         }
         else
         {
            dataSkin[param1] = param2;
         }
         var _loc5_:Array = param1.split("-");
         if(_loc5_[_loc5_.length - 1] == "up")
         {
            this.addChildAt(dataSkin[param1],0);
         }
         else if(_loc5_[_loc5_.length - 1] == "movieclip")
         {
            if(param3 == null)
            {
               dataSkin[param1].x = dataSkin[param1].y = 0;
               this.addChild(dataSkin[param1]);
            }
         }
      }
      
      public function newDispatchEvent(param1:String, param2:Object = null, param3:Object = null) : void
      {
         var _loc5_:Function = null;
         var _loc4_:MoonEvent = null;
         if(dataEvent)
         {
            _loc5_ = dataEvent[param1] as Function;
            if(_loc5_ != null)
            {
               _loc4_ = new MoonEvent();
               _loc4_.currentTarget = this;
               _loc4_.data = param2;
               _loc4_.type = param1;
               _loc4_.dataType = param3;
               _loc5_(_loc4_);
            }
         }
      }
      
      public function newAddEventListener(param1:String, param2:Function) : void
      {
         newRemoveEventListener(param1,param2);
         if(dataEvent && dataEvent[param1] == null)
         {
            dataEvent[param1] = param2;
         }
      }
      
      public function newRemoveEventListener(param1:String, param2:Function) : void
      {
         if(dataEvent && dataEvent[param1])
         {
            delete dataEvent[param1];
         }
      }
      
      public function removeFromParent(param1:Boolean = false) : void
      {
         var _loc2_:DisplayObjectContainer = this.parent as DisplayObjectContainer;
         if(param1)
         {
            this.dispose();
         }
         if(_loc2_)
         {
            _loc2_.removeChild(this);
         }
         _loc2_ = null;
      }
      
      public function removeChildAll(param1:int = 0, param2:int = 2147483647, param3:Boolean = false) : void
      {
         var _loc4_:int = 0;
         if(param2 < 0 || param2 >= numChildren)
         {
            param2 = numChildren - 1;
         }
         _loc4_ = param1;
         while(_loc4_ <= param2)
         {
            removeChildIndex(param1,param3);
            _loc4_++;
         }
      }
      
      public function removeChildIndex(param1:int, param2:Boolean) : void
      {
         var _loc3_:BasicContent = null;
         var _loc4_:DisplayObject = null;
         if(param1 >= 0 || param1 < numChildren)
         {
            _loc3_ = this.getChildAt(param1) as BasicContent;
            if(_loc3_)
            {
               _loc3_.removeFromParent(param2);
            }
            else
            {
               _loc4_ = this.getChildAt(param1) as DisplayObject;
               if(_loc4_.parent)
               {
                  _loc4_.parent.removeChild(_loc4_);
               }
            }
         }
      }
      
      public function dispose() : void
      {
         this.removeChildAll(0,-1,true);
         dataEvent = null;
         dataSkin = null;
      }
      
      public function get hasSkinData() : Boolean
      {
         var _loc2_:int = 0;
         for each(var _loc1_:String in dataSkin)
         {
            _loc2_++;
         }
         return _loc2_ > 0;
      }
   }
}

