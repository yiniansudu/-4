package modules.chatPrivate.mvc.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ChatPrivateItem extends ChatPrivateBasic
   {
      
      private var removeBtn:McButton;
      
      private var itemBtn:McButton;
      
      private var nameTxt:TextField;
      
      private var numTxt:TextField;
      
      private var _index:int = -1;
      
      private var _messages:Array = [];
      
      public function ChatPrivateItem()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "chatPrivate";
         mainPanel = getMovieClip("chat_item");
         this.addChild(mainPanel);
         itemBtn = createMcButton("btn_item");
         removeBtn = createMcButton("btn_remove");
         itemBtn.newRemoveEventListener("event-down",onMoonHandler);
         itemBtn.newAddEventListener("event-up",onMoonHandler);
         this.addEventListener("mouseOver",onMouseOver);
         nameTxt = createTextField(3,8,140,22,"left",16,0,false);
         numTxt = createTextField(142,11,21,19,"center",12,16777215,false);
         showNum();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(_loc2_ == itemBtn)
         {
            this.newDispatchEvent("event-click",this);
         }
         else
         {
            this.newDispatchEvent("change",this);
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         this.stage.addEventListener("mouseMove",onMouseMove);
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         if(this.mouseX < 0 || this.mouseY < 0 || this.mouseX > this.width || this.mouseY > this.height)
         {
            onMouseOut();
         }
         else if(this.mouseX > 140)
         {
            showNumX(1);
         }
         else
         {
            showNumX(2);
         }
      }
      
      protected function onMouseOut() : void
      {
         if(this.stage)
         {
            this.stage.removeEventListener("mouseMove",onMouseMove);
            showNumX();
         }
      }
      
      private function showNumX(param1:int = 0) : void
      {
         if(param1 == 0)
         {
            if(_messages.length > 0)
            {
               numTxt.text = "" + _messages.length;
               removeBtn.buttonmc.alpha = 1;
            }
            else
            {
               numTxt.text = "";
               removeBtn.buttonmc.alpha = 0;
            }
         }
         else if(param1 == 1)
         {
            numTxt.text = "X";
            removeBtn.buttonmc.alpha = 1;
         }
         else if(param1 == 2)
         {
            if(_messages.length > 0)
            {
               numTxt.text = "" + _messages.length;
               removeBtn.buttonmc.alpha = 1;
            }
            else
            {
               numTxt.text = "X";
               removeBtn.buttonmc.alpha = 1;
            }
         }
      }
      
      override public function update() : void
      {
         var _loc1_:String = product.friendVo.name;
         nameTxt.text = Unify.getSimpleString(_loc1_,6);
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function set index(param1:int) : void
      {
         _index = param1;
      }
      
      public function get p() : ChatPrivateProduct
      {
         return product;
      }
      
      public function removeBtnEvent() : void
      {
         if(itemBtn.isButtonModel == true)
         {
            itemBtn.isButtonModel = false;
            itemBtn.removeEvent();
            itemBtn.buttonmc.gotoAndStop(3);
         }
      }
      
      public function addBtnEvent() : void
      {
         if(itemBtn.isButtonModel == false)
         {
            itemBtn.isButtonModel = true;
            itemBtn.removeEvent();
            itemBtn.addEvent();
            itemBtn.buttonmc.gotoAndStop(1);
         }
      }
      
      public function hasNext() : Boolean
      {
         return _messages.length > 0;
      }
      
      public function getNext() : Object
      {
         var _loc1_:Object = {"content":_messages.splice(0,1)[0]};
         _loc1_.name = product.friendVo.name;
         _loc1_.uid = product.friendVo.uid;
         showNum();
         return _loc1_;
      }
      
      public function push(param1:Object) : void
      {
         _messages.push(param1);
         showNum();
      }
      
      private function showNum() : void
      {
         if(_messages.length == 0)
         {
            removeBtn.buttonmc.alpha = 0;
            numTxt.text = "";
         }
         else
         {
            removeBtn.buttonmc.alpha = 1;
            numTxt.text = "" + _messages.length;
         }
      }
      
      override public function dispose() : void
      {
         this.removeEventListener("mouseOver",onMouseOver);
         if(this.stage)
         {
            this.stage.removeEventListener("mouseMove",onMouseMove);
         }
      }
   }
}

