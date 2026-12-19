package modules.chatPrivate.mvc.view
{
   import com.game.utils.StringUtils;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.proxys.RequestProxy;
   import modules.chat.utils.RTF.RichTextField;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.ManHead;
   import modules.utils.MenuManager;
   import org.moon.ScrollBar;
   import org.moon.basic.BasicUI;
   import org.moon.utils.Scale9Image;
   
   public class ChatPrivateOutput extends ChatPrivateInput
   {
      
      private var background1:Scale9Image;
      
      private var scrollBar:ScrollBar;
      
      public var txt:TextField;
      
      private var frontsColor:Array = new Array("#00FF00","#FFFF00","#00FF00","#FF0000");
      
      private var container:Sprite;
      
      private var icon:IconLoad;
      
      private var txtHeight:Number = 5;
      
      private const TXT_WIDTH:int = 390;
      
      private const TXT_HEIGHT:int = 256;
      
      private var messages:Array = [];
      
      public function ChatPrivateOutput()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "chatPrivate";
         background1 = new Scale9Image(getMovieClip("output_panel"));
         this.addChild(background1);
         container = new Sprite();
         container.graphics.drawRect(0,0,390,256);
         container.graphics.beginFill(0,0);
         this.addChild(container);
         scrollBar = CreateComponent.createScroll(container,395,0,390,256,null,false);
         scrollBar.isAutoBottom = true;
         this.addChild(scrollBar);
      }
      
      protected function getThinBitmap() : Bitmap
      {
         var _loc2_:Sprite = BasicUI.getRect(20,1);
         var _loc1_:Bitmap = new Bitmap(BasicUI.getBitmapData(_loc2_));
         _loc1_.alpha = 0.1;
         return _loc1_;
      }
      
      private function getScale9Image(param1:String) : Scale9Image
      {
         return new Scale9Image(getBitmap(param1));
      }
      
      private function refreshData(param1:String) : String
      {
         return StringUtils.filterChatContent(param1);
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc4_:Scale9Image = null;
         var _loc2_:MovieClip = new MovieClip();
         container.addChild(_loc2_);
         var _loc8_:RichTextField = new RichTextField();
         _loc8_.setSize(330,120);
         _loc2_.addChild(_loc8_);
         _loc8_.html = true;
         setTextFormat(_loc8_);
         var _loc12_:TextField = createTextField(0,0,100,20,"right",15);
         _loc2_.addChild(_loc12_);
         var _loc9_:String = frontsColor[0];
         if(param1.uid == GameData.uid)
         {
            _loc9_ = frontsColor[1];
         }
         var _loc6_:String = param1.content.split("<text>")[1];
         if(_loc6_)
         {
            _loc6_ = _loc6_.split("</text>")[0];
         }
         else
         {
            _loc6_ = "";
         }
         var _loc7_:String = param1.uid + "\n" + "私聊\n" + param1.name + "\n" + _loc6_ + "\n" + param1.time;
         messages.push(_loc7_);
         _loc2_.message = _loc7_;
         var _loc3_:XML = new XML(refreshData(param1.content));
         _loc8_.importXML(_loc3_);
         _loc12_.text = param1.name;
         var _loc11_:Number = _loc8_.textfield.textWidth + 10;
         var _loc5_:Number = _loc8_.textfield.textHeight + 10;
         var _loc10_:Number = _loc5_ + _loc12_.textHeight;
         var _loc13_:IconLoad = createHead(param1.uid);
         _loc2_.addChild(_loc13_);
         if(param1.uid == GameData.uid)
         {
            _loc4_ = new Scale9Image(getBitmap("my_bg"));
            _loc2_.x = 390 - _loc11_;
            _loc13_.x = _loc11_ - _loc13_.width;
            _loc12_.autoSize = "right";
            _loc4_.x = _loc8_.x = -(_loc13_.width + 2);
            _loc12_.x = _loc13_.x - _loc12_.width - 2;
         }
         else
         {
            _loc4_ = new Scale9Image(getBitmap("friend_bg"));
            _loc12_.autoSize = "left";
            _loc12_.x = _loc4_.x = _loc8_.x = _loc13_.width + 2;
         }
         _loc4_.y = _loc8_.y = _loc12_.textHeight + 2;
         _loc4_.width = _loc11_;
         _loc4_.height = _loc5_;
         _loc2_.addChildAt(_loc4_,0);
         _loc2_.y = txtHeight;
         txtHeight = _loc2_.y + _loc10_ + 10;
         _loc2_.addEventListener("click",onClickMenu);
         delete param1["content"];
      }
      
      private function onClickMenu(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var mc:MovieClip = e.currentTarget as MovieClip;
         var report:Object = {
            "message":mc.message,
            "messages":messages
         };
         MenuManager.getIns().lookPersonMenu(this,["举报"]);
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               var _loc2_:RequestProxy = new RequestProxy();
               _loc2_.openModule("reportMessage",{
                  "type":1,
                  "data":report
               });
            };
         })();
      }
      
      private function createHead(param1:Number) : IconLoad
      {
         var _loc3_:String = ManHead.getManHeadUrl(param1);
         var _loc2_:ManHead = new ManHead();
         _loc2_.type = "chatPrivate";
         _loc2_.load("",0,0,_loc3_);
         return _loc2_;
      }
      
      override public function dispose() : void
      {
         scrollBar.removeFromParent(true);
         scrollBar = null;
         background1 = null;
      }
   }
}

