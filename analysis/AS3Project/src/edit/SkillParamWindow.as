package edit
{
   import com.bit101.components.HBox;
   import com.bit101.components.Label;
   import com.bit101.components.Panel;
   import com.bit101.components.ScrollPane;
   import com.bit101.components.VBox;
   import com.bit101.components.Window;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.system.System;
   import models.vo.SkillConfigVO;
   
   public class SkillParamWindow extends Window
   {
      
      private var self:SkillParamWindow;
      
      private var h:HBox;
      
      private var skc:SkillConfigVO;
      
      private var json:Object;
      
      private var _currSkillPane:ScrollPane;
      
      private var types:Array;
      
      private var h2:HBox;
      
      private var _currData:Object;
      
      public var currSbutton:SButton;
      
      private var skillButtonV2:VBox;
      
      public function SkillParamWindow(param1:SkillConfigVO, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:String = "参数")
      {
         this.addSkc(param1);
         super(param2,param3,param4,param5);
         this.parent.addEventListener("updateSkillParam",this.updateSkillParam);
      }
      
      protected function updateSkillParam(param1:Event) : void
      {
         this.showData(this._currData);
      }
      
      override protected function init() : void
      {
         var th:HBox;
         var addp:Panel;
         var v:VBox;
         var maxbwidth:int;
         var i:int;
         var data:Object;
         var b:SButton;
         var json:Object;
         var j:int;
         super.init();
         setSize(600,590);
         this.hasCloseButton = true;
         self = this;
         th = new HBox(this);
         addp = new Panel(th);
         v = new VBox(addp);
         types = STypeConst.types;
         new Label(v,0,0,"新增");
         maxbwidth = 0;
         i = 0;
         while(i < types.length)
         {
            data = types[i];
            b = new SButton(v,0,0,types[i].label,function(param1:*):*
            {
               self.addData(param1.target.data);
            });
            b.width;
            b.data = data;
            maxbwidth = Math.max(maxbwidth,b.width);
            i = i + 1;
         }
         addp.width = maxbwidth;
         addp.height = v.height;
         skillButtonV2 = new VBox(th);
         new Label(skillButtonV2,0,0,"现有");
         if(!this.skc.param)
         {
            this.skc.param = "[]";
         }
         json = JSON.parse(this.skc.param);
         this.json = json;
         j = 0;
         while(j < json.length)
         {
            data = json[j];
            data.__id = j;
            addSkillButton(data);
            j = j + 1;
         }
         h2 = new HBox(th);
      }
      
      private function addSkillButton(param1:Object) : SButton
      {
         var label:String;
         var b:SButton;
         var data:Object = param1;
         if(!data.label)
         {
            label = "";
            if(data.hasOwnProperty("shootFrame"))
            {
               label = data.shootFrame + "帧 ";
            }
            label += STypeConst.getLabel(data.type);
         }
         b = new SButton(skillButtonV2,0,0,label,function(param1:*):*
         {
            self.showData(param1.target.data);
            self.showBtn(param1.target);
         });
         b.toggle = true;
         b.width;
         b.data = data;
         return b;
      }
      
      public function addSkc(param1:SkillConfigVO) : void
      {
         this.skc = param1;
      }
      
      public function showBtn(param1:SButton) : void
      {
         if(currSbutton)
         {
            currSbutton.selected = false;
         }
         param1.selected = true;
         currSbutton = param1;
      }
      
      public function addData(param1:Object) : void
      {
         var _loc3_:Object = STypeConst.getSkillData(param1);
         this.json.push(_loc3_);
         var _loc2_:SButton = this.addSkillButton(_loc3_);
         this.showData(_loc3_);
         showBtn(_loc2_);
      }
      
      public function showData(param1:Object) : void
      {
         var _loc3_:ScrollPane = null;
         var _loc2_:VBox = null;
         var _loc4_:Array = null;
         var _loc9_:int = 0;
         var _loc7_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc5_:* = undefined;
         var _loc8_:* = undefined;
         var _loc6_:SField = null;
         if(param1)
         {
            trace("showData==",JSON.stringify(param1));
            if(this._currSkillPane)
            {
               this._currSkillPane.removeChildren();
               this._currSkillPane.parent.removeChild(this._currSkillPane);
            }
            _loc3_ = new ScrollPane(h2);
            _loc3_.autoHideScrollBar = true;
            this._currSkillPane = _loc3_;
            _loc2_ = new VBox(_loc3_);
            this._currData = param1;
            _loc4_ = [];
            _loc9_ = 0;
            while(_loc9_ < types.length)
            {
               if(types[_loc9_].type == param1.type)
               {
                  _loc7_ = types[_loc9_].values;
                  _loc10_ = 0;
                  while(_loc10_ < _loc7_.length)
                  {
                     _loc4_.push({
                        "key":_loc7_[_loc10_].label,
                        "value":_loc7_[_loc10_].v,
                        "data":_loc7_[_loc10_],
                        "field":_loc7_[_loc10_].field
                     });
                     _loc10_++;
                  }
                  break;
               }
               _loc9_++;
            }
            new SButton(_loc2_,0,0,"测试",this.onTest);
            new SButton(_loc2_,0,0,"删除",this.onDel);
            _loc11_ = 0;
            while(_loc11_ < _loc4_.length)
            {
               _loc5_ = this._currData[_loc4_[_loc11_].field];
               _loc8_ = _loc4_[_loc11_].data.type;
               _loc6_ = new SField(_loc4_[_loc11_].key,_loc4_[_loc11_].field,_loc5_,_loc8_,this._currData,_loc2_);
               _loc11_++;
            }
            _loc3_.setSize(Math.min(270,_loc2_.width + 20),Math.min(560,_loc2_.height + 200));
         }
      }
      
      private function onTest(param1:*) : void
      {
         updateData();
         this.stage.dispatchEvent(new Event("onTest"));
      }
      
      private function onDel(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < this.json.length)
         {
            _loc2_ = this.json[_loc3_];
            _loc2_.__id = _loc3_;
            if(_loc2_.__id == this._currData.__id)
            {
               this.json.splice(_loc3_,1);
            }
            _loc3_++;
         }
         trace(" json====",JSON.stringify(this.json));
         if(currSbutton)
         {
            currSbutton.parent.removeChild(currSbutton);
         }
         currSbutton = null;
         if(this._currSkillPane)
         {
            this._currSkillPane.removeChildren();
            this._currSkillPane.parent.removeChild(this._currSkillPane);
         }
         this._currSkillPane = null;
      }
      
      override protected function onClose(param1:MouseEvent) : void
      {
         super.onClose(param1);
         updateData();
         this.destroy();
      }
      
      private function updateData() : void
      {
         var _loc1_:String = JSON.stringify(this.json);
         trace(" json====",_loc1_);
         this.skc.param = _loc1_;
         System.setClipboard(_loc1_);
      }
      
      public function destroy() : void
      {
         this.parent.removeEventListener("updateSkillParam",this.updateSkillParam);
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

