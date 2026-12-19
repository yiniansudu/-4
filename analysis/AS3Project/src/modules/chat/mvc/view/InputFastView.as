package modules.chat.mvc.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class InputFastView extends BasicView
   {
      
      protected var fastChatBg:MovieClip;
      
      private var datas:Array = [];
      
      private var items:Array = [];
      
      public function InputFastView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc3_:TextField = null;
         this.moduleName = "chat";
         var _loc2_:String = "fastChat";
         if(getClass(_loc2_))
         {
            mainPanel = getMovieClip(_loc2_);
            this.addChild(mainPanel);
            mainPanel.y = 100;
            mainPanel.btnOpen.addEventListener("click",onClick);
            fastChatBg = this.getMc("fastChatBg");
            fastChatBg.visible = false;
            datas = Unify.vos("Chat.xml");
            Unify.arraySortByParam(datas,"order");
            _loc4_ = 0;
            while(_loc4_ < datas.length)
            {
               if(_loc4_ < 6)
               {
                  _loc1_ = this.getMovieClip("fastItem");
                  _loc1_.addEventListener("click",onClickSend);
                  fastChatBg.addChild(_loc1_);
                  _loc3_ = this.createTextField(0,1,130,21);
                  _loc1_.addChild(_loc3_);
                  _loc3_.text = datas[_loc4_].id;
                  _loc1_.name = _loc3_.text;
                  items.push(_loc1_);
               }
               _loc4_++;
            }
            Unify.displayRank(items,1,0,1,0,2);
            Unify.log("组队聊天上线");
         }
         else
         {
            Unify.log("组队聊天还未上线");
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1 == false)
         {
            fastChatBg && (fastChatBg.visible = false);
         }
      }
      
      protected function onClickSend(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         trace(_loc2_.name);
         this.newDispatchEvent("event-click",_loc2_.name);
         fastChatBg.visible = false;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         fastChatBg.visible = !fastChatBg.visible;
      }
   }
}

