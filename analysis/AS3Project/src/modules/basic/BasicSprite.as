package modules.basic
{
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.filters.ColorMatrixFilter;
   import org.moon.basic.BasicContent;
   
   public class BasicSprite extends BasicContent
   {
      
      public function BasicSprite()
      {
         super();
      }
      
      public function imageIsGray(param1:DisplayObject, param2:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc4_:ColorMatrixFilter = null;
         if(param2 == false)
         {
            param1.filters.length = 0;
            param1.filters = null;
         }
         else
         {
            _loc3_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc4_ = new ColorMatrixFilter(_loc3_);
            param1.filters = [_loc4_];
         }
      }
      
      public function buttonIsGray(param1:DisplayObject, param2:Boolean) : void
      {
         imageIsGray(param1,param2);
         SimpleButton(param1).mouseEnabled = !param2;
      }
   }
}

