package org.moon
{
   import flash.text.TextField;
   
   public class SimpleTips extends BasicTips
   {
      
      private var simpleText:TextField;
      
      private var str:String;
      
      public function SimpleTips(param1:String)
      {
         super();
         this.str = param1;
      }
      
      override protected function render() : void
      {
         simpleText = setTextField("",0,0,0,15,false);
         simpleText.htmlText = this.str;
         this.addChild(background);
         this.addChild(simpleText);
         background.width = simpleText.width + 40;
         background.height = simpleText.height + 40;
         simpleText.x = background.width - simpleText.width >> 1;
         simpleText.y = background.height - simpleText.height >> 1;
      }
      
      override public function dispose() : void
      {
         this.removeChildAll(0,-1,true);
         background = null;
         simpleText = null;
         super.dispose();
      }
   }
}

