package org.moon.tree
{
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class TreeCellRenderer extends Sprite
   {
      
      protected var mouseArea:Sprite;
      
      protected var bg:Sprite;
      
      protected var _data:TreeCellRendererVO;
      
      protected var _parentNode:TreeCellRenderer;
      
      protected var _childNodes:Array;
      
      protected var _hasParentNode:Boolean;
      
      protected var _hasChildNodes:Boolean;
      
      protected var icon:*;
      
      protected var openIcon:*;
      
      protected var closeIcon:*;
      
      protected var labelTextField:TextField;
      
      protected var _level:int;
      
      protected var paddingX:int = 10;
      
      protected var childrenContainer:Sprite;
      
      public var nodeStatus:String = "nodeClose";
      
      protected var _isSelected:Boolean;
      
      protected var _maxMaskX:Number;
      
      protected var _maskHeight:Number;
      
      protected var _maskX:Number;
      
      public function TreeCellRenderer()
      {
         super();
         this.buttonMode = true;
         this.initUI();
         this.initListener();
      }
      
      protected function get isSelected() : Boolean
      {
         return _isSelected;
      }
      
      protected function initUI() : void
      {
         this.bg = new Sprite();
         this.addChild(this.bg);
         this.mouseArea = new Sprite();
         this.icon = new Sprite();
         this.labelTextField = new TextField();
      }
      
      public function updateRenderer(param1:Number) : void
      {
         this._maskX = this._level * 10 * -1;
         this._maxMaskX = param1;
         var _loc2_:Number = param1;
         this.setMouseArea(_maskX,_loc2_);
         this.setBg(_maskX,_loc2_);
      }
      
      protected function setBg(param1:Number, param2:Number) : void
      {
         this.bg.graphics.clear();
         this.bg.graphics.beginFill(0,0);
         this.bg.graphics.drawRect(param1,0,param2,_maskHeight);
         this.bg.graphics.endFill();
      }
      
      protected function setMouseArea(param1:Number, param2:Number) : void
      {
         this.mouseArea.graphics.clear();
         this.mouseArea.graphics.beginFill(0,0);
         this.mouseArea.graphics.drawRect(param1,0,param2,_maskHeight);
         this.mouseArea.graphics.endFill();
      }
      
      protected function setMouseOverBg() : void
      {
         this.bg.graphics.clear();
         this.bg.graphics.beginFill(0,0.2);
         this.bg.graphics.drawRect(_maskX,0,this._maxMaskX,_maskHeight);
         this.bg.graphics.endFill();
      }
      
      protected function setMouseOutBg() : void
      {
         this.bg.graphics.clear();
      }
      
      protected function setSelectedBg() : void
      {
         this.bg.graphics.clear();
         this.bg.graphics.beginFill(0,0.6);
         this.bg.graphics.drawRect(_maskX,0,this._maxMaskX,_maskHeight);
         this.bg.graphics.endFill();
      }
      
      protected function initListener() : void
      {
         this.addEventListener("clickNode",otherClickNode);
         this.addEventListener("click",onClick);
         this.addEventListener("mouseOver",onMouseOver);
         this.addEventListener("mouseOut",onMouseOut);
      }
      
      protected function removeListener() : void
      {
         this.removeEventListener("clickNode",otherClickNode);
         this.removeEventListener("click",onClick);
         this.removeEventListener("mouseOver",onMouseOver);
         this.removeEventListener("mouseOut",onMouseOut);
      }
      
      protected function setOpenIcon() : void
      {
      }
      
      protected function setCloseIcon() : void
      {
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         doNode();
      }
      
      public function doNode() : void
      {
         if(this.hasChildNodes)
         {
            this.dispatchEvent(new TreeEvent("CLOSE_ALL_TREE",this,true));
         }
         this.clickNode();
         this.dispatchEvent(new TreeEvent("clickNode",this,true));
      }
      
      protected function clickNode() : void
      {
         this.selected();
         if(!this.isOpen())
         {
            this.open();
         }
         else
         {
            this.close();
         }
      }
      
      public function selected() : void
      {
         this._isSelected = true;
         this.setSelectedBg();
      }
      
      public function unSelected() : void
      {
         this._isSelected = false;
         this.setMouseOutBg();
      }
      
      protected function open() : void
      {
         if(this.hasChildNodes)
         {
            if(this.isOpen() == false)
            {
               this.setOpenIcon();
               this.nodeStatus = "nodeOpen";
               this.childrenContainer.y = this.height;
               this.addChild(this.childrenContainer);
            }
         }
      }
      
      public function close() : void
      {
         if(this.hasChildNodes)
         {
            if(this.isOpen() == true)
            {
               this.setCloseIcon();
               this.nodeStatus = "nodeClose";
               this.removeChild(this.childrenContainer);
            }
         }
      }
      
      public function isOpen() : Boolean
      {
         if(!this._hasChildNodes)
         {
            return false;
         }
         if(this.nodeStatus == "nodeOpen")
         {
            return true;
         }
         if(this.nodeStatus == "nodeClose")
         {
            return false;
         }
         return false;
      }
      
      protected function otherClickNode(param1:TreeEvent) : void
      {
         this.drawLayout();
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(!this._isSelected)
         {
            this.setMouseOverBg();
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(!this._isSelected)
         {
            this.setMouseOutBg();
         }
      }
      
      protected function resloveData() : void
      {
         this.drawData();
      }
      
      protected function drawData() : void
      {
         var _loc1_:Sprite = this.icon as Sprite;
         var _loc3_:Graphics = _loc1_.graphics;
         if(this._hasChildNodes)
         {
            _loc3_.beginFill(0,0.8);
         }
         else
         {
            _loc3_.beginFill(16777215,0.4);
         }
         _loc3_.drawCircle(0,0,3);
         _loc3_.endFill();
         _loc1_.x = 3;
         _loc1_.y = 8;
         _loc1_.height = 6;
         this.addChild(_loc1_);
         this.labelTextField.tabEnabled = false;
         this.labelTextField.multiline = false;
         this.labelTextField.selectable = false;
         this.labelTextField.autoSize = "left";
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.color = 0;
         this.labelTextField.defaultTextFormat = _loc2_;
         this.labelTextField.text = this.data.label;
         this.labelTextField.x = _loc1_.x + 3;
         this.labelTextField.y = _loc1_.y - 8;
         this.addChild(this.labelTextField);
         this.addChild(this.mouseArea);
         this._maskHeight = Math.max(this.labelTextField.height,_loc1_.height);
      }
      
      public function drawChildrenDisplay() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TreeCellRenderer = null;
         this.childrenContainer = new Sprite();
         _loc2_ = 0;
         while(_loc2_ < this._childNodes.length)
         {
            _loc1_ = this._childNodes[_loc2_];
            this.childrenContainer.addChild(_loc1_);
            _loc2_++;
         }
         this.drawLayout();
      }
      
      protected function drawLayout() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TreeCellRenderer = null;
         if(!this._hasChildNodes)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < this._childNodes.length)
         {
            _loc1_ = this._childNodes[_loc2_];
            if(_loc2_ == 0)
            {
               _loc1_.y = 0;
            }
            else
            {
               _loc1_.y = this._childNodes[_loc2_ - 1].y + this._childNodes[_loc2_ - 1].height;
            }
            _loc2_++;
         }
      }
      
      public function get level() : int
      {
         return _level;
      }
      
      public function set level(param1:int) : void
      {
         _level = param1;
         if(param1 != 0)
         {
            this.x = paddingX;
         }
      }
      
      public function get hasChildNodes() : Boolean
      {
         return _hasChildNodes;
      }
      
      public function get hasParentNode() : Boolean
      {
         return _hasParentNode;
      }
      
      public function get childNodes() : Array
      {
         return _childNodes;
      }
      
      public function set childNodes(param1:Array) : void
      {
         _childNodes = param1;
         this._hasChildNodes = true;
      }
      
      public function get parentNode() : TreeCellRenderer
      {
         return _parentNode;
      }
      
      public function set parentNode(param1:TreeCellRenderer) : void
      {
         _parentNode = param1;
         if(_parentNode != null)
         {
            this._hasParentNode = true;
         }
      }
      
      public function get data() : TreeCellRendererVO
      {
         return _data;
      }
      
      public function set data(param1:TreeCellRendererVO) : void
      {
         _data = param1;
         if(_data != null)
         {
            this.resloveData();
         }
      }
      
      public function dispose() : void
      {
         removeListener();
      }
   }
}

