package modules.utils.buff
{
   import flash.display.MovieClip;
   import modules.basic.BasicSprite;
   
   public class PropBodyBuff extends BasicSprite
   {
      
      private var propBg:MovieClip;
      
      private var _prop:PropBuff;
      
      public var data:Object = {};
      
      public function PropBodyBuff(param1:MovieClip)
      {
         super();
         this.propBg = param1;
         this.addChild(param1);
      }
      
      public function addProp(param1:PropBuff, param2:int = 3, param3:int = 3) : void
      {
         removeProp();
         _prop = param1;
         _prop.x = param2;
         _prop.y = param3;
         this.addChild(_prop);
      }
      
      public function get prop() : PropBuff
      {
         return _prop;
      }
      
      public function removeProp() : void
      {
         if(_prop)
         {
            _prop.removeFromParent(true);
            _prop = null;
         }
      }
   }
}

