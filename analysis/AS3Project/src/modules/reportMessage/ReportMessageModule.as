package modules.reportMessage
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import modules.ApplicationFacade;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.InputText;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import viewers.container.layers.TopLayerMediator;
   
   public class ReportMessageModule extends BasicModule
   {
      
      private var data:Object;
      
      private var items:Array;
      
      private var txtName:TextField;
      
      private var txtUid:TextField;
      
      private var txtTitle:TextField;
      
      private var txtContent:TextField;
      
      private var txtMessage:InputText;
      
      private var param:Object = {};
      
      private var other:String;
      
      public function ReportMessageModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Item = null;
         mainPanel = addMovieClip("mainPanel");
         this.addChild(mainPanel);
         super.render();
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.getViewComponent().addChild(this);
         items = [];
         var _loc3_:Array = Unify.vos("ReportMessage.xml");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            _loc2_ = new Item(this.moduleName,_loc4_);
            _loc2_.buttonMode = true;
            _loc2_.addEventListener("click",onClick);
            this.addChild(_loc2_);
            items.push(_loc2_);
            _loc5_++;
         }
         Unify.displayRank(items,2,24,0,378,319);
         other = _loc4_.report;
         txtName = this.createTextField(390,53,137,23,"left",16,16777215);
         txtUid = this.createTextField(390,102,137,23,"left",16,16777215);
         txtTitle = this.createTextField(333,163,155,25,"left",18,6233605,false);
         txtContent = TextManager.createTextMultiline(353,198,270,85,15);
         txtMessage = new InputText(349,431,275,60,"none",15);
         txtMessage.maxChars = _loc4_.textMaxNum;
         txtMessage.setOrigin("其他原因，需填写备注（最多" + _loc4_.textMaxNum + "个字）",8870704);
         txtMessage.wordWrap = true;
         txtMessage.multiline = true;
         this.addChild(txtMessage);
         this.addChild(txtContent);
         this.update();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.gotoAndStop(1);
            _loc3_++;
         }
         _loc2_ = param1.currentTarget as Item;
         _loc2_.gotoAndStop(2);
         param.reason = _loc2_.txt.text;
      }
      
      override public function setInitData(param1:Object) : void
      {
         data = param1.paramData;
         this.update();
      }
      
      private function extract(param1:Array, param2:String) : String
      {
         var _loc9_:int = 0;
         var _loc7_:String = null;
         var _loc6_:String = "";
         var _loc8_:int = int(param1.length);
         var _loc4_:int = param1.indexOf(param2);
         var _loc3_:int = _loc4_ - 5;
         var _loc5_:int = _loc4_ + 5;
         _loc9_ = _loc3_;
         while(_loc9_ < _loc4_)
         {
            if(_loc9_ >= 0)
            {
               _loc7_ = param1[_loc9_];
               _loc6_ += _loc7_.split("\n")[0] + ":" + _loc7_.split("\n")[3] + "\n";
            }
            _loc9_++;
         }
         _loc6_ += "<red>" + param2.split("\n")[0] + ":" + param2.split("\n")[3] + "</red>\n";
         _loc9_ = _loc4_ + 1;
         while(_loc9_ < _loc5_)
         {
            if(_loc9_ < _loc8_)
            {
               _loc7_ = param1[_loc9_];
               _loc6_ += _loc7_.split("\n")[0] + ":" + _loc7_.split("\n")[3] + "\n";
            }
            _loc9_++;
         }
         return _loc6_;
      }
      
      private function update() : void
      {
         var _loc1_:String = null;
         var _loc2_:Array = null;
         if(data && mainPanel)
         {
            _loc1_ = "举报";
            _loc2_ = data.data.message.split("\n");
            param.targetUid = _loc2_[0];
            param.from = _loc2_[1];
            param.targetName = _loc2_[2];
            param.content = _loc2_[3];
            param.uid = GameData.uid;
            param.reason = "";
            if(data.type == 1)
            {
               _loc1_ = "举报" + TipsManager.red(param.targetName) + "的发言";
            }
            else
            {
               _loc1_ = "举报" + TipsManager.red(param.targetName) + "的" + param.from;
            }
            txtName.text = param.targetName;
            txtUid.text = param.targetUid;
            txtContent.text = param.content;
            txtName.text = param.targetName;
            txtTitle.htmlText = _loc1_;
         }
      }
      
      public function get canSend() : Boolean
      {
         if(param.reason == "")
         {
            this.alert(0,"请选择一项举报内容");
            return false;
         }
         if(param.reason == other)
         {
            if(txtMessage.hasEmpty)
            {
               this.alert(0,"请填写原因");
               return false;
            }
         }
         return true;
      }
      
      public function get paramData() : Object
      {
         if(data.data.messages)
         {
            param.content = this.extract(data.data.messages,data.data.message);
         }
         if(param.reason == other)
         {
            param.reason += ":" + txtMessage.value;
         }
         return {"report":param};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import modules.basic.BasicView;

class Item extends BasicView
{
   
   public var txt:TextField;
   
   public function Item(param1:String, param2:Object)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("item");
      gotoAndStop(1);
      txt = this.createTextField(22,1,66,22,"left",15,6233605,false);
      txt.text = param2.report;
   }
   
   public function gotoAndStop(param1:int) : void
   {
      mainPanel.gotoAndStop(param1);
   }
}
