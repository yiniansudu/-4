package modules.utils.prop
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.vo.players.ItemVo;
   import modules.basic.BasicSprite;
   import org.moon.TextManager;
   import org.moon.basic.BasicLabel;
   
   public class PropBody extends BasicSprite
   {
      
      private var propBg:MovieClip;
      
      private var _pos:int;
      
      private var _prop:Prop;
      
      private var curClickNum:uint = 0;
      
      private var resetClickNumTimer:uint;
      
      private var _isDoubleClick:Boolean = false;
      
      private var numTxt:BasicLabel;
      
      private var _icon:DisplayObject;
      
      public var data:Object = {};
      
      public function PropBody(param1:MovieClip)
      {
         super();
         this.propBg = param1;
         this.addChild(param1);
         createNumTxt();
      }
      
      private function createNumTxt() : void
      {
         numTxt = new BasicLabel();
      }
      
      public function addEvent() : void
      {
         this.buttonMode = true;
         this.useHandCursor = true;
         this.addEventListener("click",checkIsDoubleClick);
         this.addEventListener("mouseOver",checkIsDoubleClick);
      }
      
      public function removeEvent() : void
      {
         this.buttonMode = false;
         this.useHandCursor = false;
         this.removeEventListener("click",checkIsDoubleClick);
         this.removeEventListener("mouseOver",checkIsDoubleClick);
      }
      
      private function checkIsDoubleClick(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         if(event.type == "click")
         {
            if(_isDoubleClick)
            {
               if(curClickNum == 0)
               {
                  curClickNum = curClickNum + 1;
                  this.resetClickNumTimer = setTimeout(function(param1:PropBody):void
                  {
                     param1.curClickNum = 0;
                     param1.newDispatchEvent("click");
                  },200,this);
               }
               else if(curClickNum == 1)
               {
                  clearTimeout(this.resetClickNumTimer);
                  this.newDispatchEvent("doubleClick",false);
                  curClickNum = 0;
               }
            }
            else
            {
               this.newDispatchEvent("click");
            }
         }
         else if(event.type == "mouseOver")
         {
            this.newDispatchEvent("mouseOver");
         }
      }
      
      public function addProp(param1:Prop, param2:int = 3, param3:int = 3) : void
      {
         removeProp();
         _prop = param1;
         _prop.x = param2;
         _prop.y = param3;
         numTxt.y = param3 + _prop.height - 20;
         numTxt.x = param2;
         this.addChild(_prop);
      }
      
      public function removeProp() : void
      {
         removeNumText();
         if(_prop)
         {
            _prop.removeFromParent(true);
            _prop = null;
         }
      }
      
      public function addPropByItemVo(param1:ItemVo, param2:int = 3, param3:int = 3) : void
      {
         removeProp();
         var _loc4_:Prop = new Prop(param1.id);
         _loc4_.itemVo = param1;
         addProp(_loc4_,param2,param3);
         removeNumText();
         if(_loc4_.itemType == "item" || _loc4_.itemType == "soulBead")
         {
            addNumText(param1.count);
         }
      }
      
      private function removeNumText() : void
      {
         numTxt.removeFromParent();
      }
      
      private function addNumText(param1:int) : void
      {
         if(param1 > 0)
         {
            this.addChild(numTxt);
            numTxt.text = param1.toString();
         }
      }
      
      public function addFenShu(param1:String, param2:uint = 16777215) : void
      {
         if(this.contains(numTxt) == false)
         {
            this.addChild(numTxt);
         }
         numTxt.textField.textColor = param2;
         numTxt.text = param1;
         if(param1.length >= 8)
         {
            numTxt.size = 12;
         }
         else
         {
            numTxt.size = 14;
         }
      }
      
      public function getNumTxtString() : String
      {
         return numTxt.text;
      }
      
      public function setNumTxtXY(param1:Object) : void
      {
         if(param1.x)
         {
            numTxt.x = param1.x;
         }
         if(param1.y)
         {
            numTxt.y = param1.y;
         }
      }
      
      public function get pos() : int
      {
         return _pos;
      }
      
      public function set pos(param1:int) : void
      {
         _pos = param1;
      }
      
      public function get prop() : Prop
      {
         return _prop;
      }
      
      public function get hasProp() : Boolean
      {
         return _prop != null;
      }
      
      public function resetPropBody(param1:MovieClip, param2:int = 0, param3:int = 0) : void
      {
         if(propBg)
         {
            this.removeChild(propBg);
            propBg = null;
         }
         propBg = param1;
         propBg.x = param2;
         propBg.y = param3;
         this.addChildAt(propBg,0);
      }
      
      public function getPropBg() : MovieClip
      {
         return propBg;
      }
      
      public function setPropBgVisible(param1:Boolean) : void
      {
         propBg.visible = param1;
      }
      
      public function set propBgVisible(param1:Boolean) : void
      {
         propBg.visible = param1;
      }
      
      public function addPropBodyBg(param1:MovieClip, param2:Number, param3:Number) : void
      {
         this.addChildAt(param1,0);
         param1.x = param2;
         param1.y = param3;
      }
      
      override public function dispose() : void
      {
         removeEvent();
         this.removeChildAll(0,-1,true);
         propBg = null;
         _prop = null;
         data = null;
         super.dispose();
      }
      
      public function get isDoubleClick() : Boolean
      {
         return _isDoubleClick;
      }
      
      public function set isDoubleClick(param1:Boolean) : void
      {
         _isDoubleClick = param1;
      }
      
      public function addEquipName(param1:String) : void
      {
         var _loc2_:TextField = TextManager.createTextField(0,0,36,22,"center",16,15590812,false);
         _loc2_.text = param1;
         var _loc3_:Number = 56 - _loc2_.width >> 1;
         setIcon(_loc2_,_loc3_,16);
      }
      
      public function get icon() : DisplayObject
      {
         return _icon;
      }
      
      public function setIcon(param1:DisplayObject, param2:int = 0, param3:int = 0) : void
      {
         _icon = param1;
         _icon.x = param2;
         _icon.y = param3;
         this.addChild(param1);
      }
      
      public function removeIcon() : void
      {
         if(_icon && this.contains(_icon))
         {
            this.removeChild(_icon);
            _icon = null;
         }
      }
   }
}

