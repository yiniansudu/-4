package modules.mall.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class SeekItemView extends BasicView
   {
      
      private var txtInput:TextField;
      
      private var btnSeek:SimpleButton;
      
      private var btnAllShow:SimpleButton;
      
      private var prevName:String = "";
      
      public var clickType:int = 0;
      
      public function SeekItemView(param1:MovieClip)
      {
         super();
         this.mainPanel = param1;
         txtInput = TextManager.createInputTextField(3,0,82,25,"none",18,16777119,true);
         txtInput.maxChars = 4;
         mainPanel.addChild(txtInput);
         btnSeek = mainPanel["btn_seek"];
         btnAllShow = mainPanel["btn_allShow"];
         btnSeek.addEventListener("click",onClick);
         btnAllShow.addEventListener("click",onClick);
      }
      
      public function seek(param1:String, param2:Array) : Array
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc3_:RegExp = null;
         var _loc4_:Array = null;
         var _loc6_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            _loc5_ = param2[_loc7_].name;
            _loc3_ = new RegExp(param1,"g");
            _loc4_ = _loc5_.match(_loc3_);
            if(_loc4_.length > 0)
            {
               _loc6_.push(param2[_loc7_]);
            }
            _loc7_++;
         }
         return _loc6_;
      }
      
      private function checkCallBack(param1:Boolean) : void
      {
         if(param1)
         {
            if(prevName != txtInput.text)
            {
               prevName = txtInput.text;
            }
            else
            {
               alert(0,"此名字已经搜索过");
            }
            clickType = 0;
         }
         else
         {
            this.alert(865,"内容包含敏感字");
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:String = txtInput.text;
         if(param1.currentTarget == btnSeek)
         {
            if(_loc2_ == "")
            {
               return;
            }
            clickType = 0;
         }
         else
         {
            clickType = 1;
         }
         this.newDispatchEvent("complete",{
            "name":_loc2_,
            "type":clickType
         });
      }
      
      override public function dispose() : void
      {
         btnSeek.removeEventListener("click",onClick);
         btnAllShow.removeEventListener("click",onClick);
      }
   }
}

