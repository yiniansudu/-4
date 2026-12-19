package modules.antiAddiction.view
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLLoader;
   import flash.net.URLVariables;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.GameData;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class InputPanel extends AABasic
   {
      
      private static var realname:String = "";
      
      private static var idcard:String = "";
      
      private var txtName:TextField;
      
      private var txtId:TextField;
      
      public function InputPanel()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.txtName = this.createText(239,416);
         this.txtId = this.createText(537,416);
         this.txtName.maxChars = 10;
         this.txtId.restrict = "0-9xX";
         this.txtId.maxChars = 18;
         this.createTip();
         this.requestTip();
      }
      
      override public function setChange() : void
      {
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               if(txtName)
               {
                  txtName.text = realname;
                  txtId.text = idcard;
                  stage.focus = txtName;
               }
            };
         })(),500);
      }
      
      protected function createText(param1:Number, param2:Number) : TextField
      {
         var _loc3_:TextField = TextManager.createInputTextField(param1,param2,220,25,"none",18,16777215,false,0,false);
         this.addChild(_loc3_);
         return _loc3_;
      }
      
      protected function createTip() : void
      {
         var _loc2_:TextField = TextManager.createTextMultiline(190,183,569,220,14,6233605);
         var _loc1_:String = Unify.tip(513);
         this.addChild(_loc2_);
         _loc2_.htmlText = _loc1_;
      }
      
      protected function requestTip() : void
      {
         var tName:TextField;
         var tId:TextField;
         var callBack:* = function(param1:Event):void
         {
            var _loc2_:Object = null;
            var _loc3_:String = String((param1.currentTarget as URLLoader).data);
            try
            {
               _loc2_ = JSON.parse(_loc3_);
               if(_loc2_.success == 1)
               {
               }
            }
            catch(err:Error)
            {
               trace(err,_loc3_,"不是json格式数据");
            }
         };
         var url:String = "http://save.api.4399.com/index.php?c=realname&ac=suggest&";
         var urlVar:URLVariables = new URLVariables();
         urlVar.uid = GameData.uid;
         Unify.sendUrlRequest(url,urlVar,callBack);
         tName = TextManager.createTextField(236,448,200,25,"left",16,0,false,0,4,false);
         tName.selectable = tName.mouseEnabled = true;
         this.addChild(tName);
         tId = TextManager.createTextField(528,448,200,25,"left",16,0,false,0,4,false);
         tId.selectable = tId.mouseEnabled = true;
         this.addChild(tId);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_.name == "btnSure")
         {
            if(txtName.text == "")
            {
               this.alert(0,"姓名不能为空");
               return;
            }
            if(txtId.text == "")
            {
               this.alert(0,"身份证号码不能为空");
               return;
            }
            realname = txtName.text;
            idcard = txtId.text;
         }
         this.newDispatchEvent("event-click",_loc2_.name);
      }
      
      override public function get param() : Object
      {
         return {
            "uid":GameData.uid,
            "realname":txtName.text,
            "idcard":txtId.text
         };
      }
   }
}

