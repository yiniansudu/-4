package modules.basic
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import modules.utils.CreateComponent;
   import org.moon.ScrollBar;
   
   public class BasicViewScroll extends BasicView
   {
      
      protected var scrollBar:ScrollBar;
      
      protected var container:Sprite;
      
      public function BasicViewScroll()
      {
         super();
      }
      
      protected function createScroll(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         container = new Sprite();
         container.graphics.drawRect(0,0,param3,param4);
         container.graphics.beginFill(0,0);
         this.addChild(container);
         scrollBar = CreateComponent.createScroll(container,param1,param2,param3,param4);
         this.addChild(scrollBar);
      }
      
      override public function addItem(param1:DisplayObject) : void
      {
         container.addChild(param1);
      }
      
      public function getPosition(param1:Number = 10) : Number
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:Number = 0;
         var _loc2_:int = container.numChildren - 1;
         if(_loc2_ >= 0)
         {
            _loc3_ = container.getChildAt(_loc2_);
            _loc4_ = _loc3_.y + (_loc3_.height + param1);
         }
         return _loc4_;
      }
      
      protected function createBg() : void
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.graphics.beginFill(0,0);
         _loc1_.graphics.drawRect(0,0,container.width,container.height);
         container.addChildAt(_loc1_,0);
      }
      
      protected function createMoveMask(param1:int) : void
      {
         var _loc2_:Sprite = new Sprite();
         _loc2_.graphics.beginFill(0,0);
         _loc2_.graphics.drawRect(0,0,param1,container.height);
         container.addChild(_loc2_);
      }
      
      public function removeAll() : void
      {
         container.removeChildren();
      }
   }
}

