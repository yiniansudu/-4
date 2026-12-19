package org.moon.tree
{
   import flash.display.Sprite;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public class Tree extends Sprite
   {
      
      public static const NODE_OPEN:String = "nodeOpen";
      
      public static const NODE_CLOSE:String = "nodeClose";
      
      private var _treeWidth:Number = 0;
      
      private var _dataProvider:*;
      
      protected var xmlProvider:XML;
      
      private var _itemRenderer:*;
      
      public var isCloseAll:Boolean = false;
      
      public var maxLevel:int;
      
      protected var treeCellRendererVOArrayProvider:Array;
      
      protected var treeCellRendererArray:Array;
      
      protected var treeCellRendererList:Array;
      
      protected var treeContainer:Sprite;
      
      public function Tree()
      {
         super();
         this.init();
      }
      
      public function get itemRenderer() : *
      {
         return _itemRenderer;
      }
      
      public function set itemRenderer(param1:*) : void
      {
         _itemRenderer = param1;
      }
      
      public function get treeWidth() : Number
      {
         return _treeWidth;
      }
      
      public function set treeWidth(param1:Number) : void
      {
         _treeWidth = param1;
      }
      
      protected function init() : void
      {
         this.initListener();
      }
      
      protected function initListener() : void
      {
         this.addEventListener("clickNode",onClickNode);
         this.addEventListener("CLOSE_ALL_TREE",onCloseAllTree);
      }
      
      protected function removeListener() : void
      {
         this.removeEventListener("clickNode",onClickNode);
         this.removeEventListener("CLOSE_ALL_TREE",onCloseAllTree);
      }
      
      protected function onClickNode(param1:TreeEvent) : void
      {
         this.drawLayout();
         this.resetSelected(param1);
      }
      
      protected function resetSelected(param1:TreeEvent) : void
      {
         for each(var _loc2_:TreeCellRenderer in this.treeCellRendererList)
         {
            if(param1.target != _loc2_)
            {
               _loc2_.unSelected();
            }
         }
      }
      
      protected function onCloseAllTree(param1:TreeEvent) : void
      {
         if(isCloseAll)
         {
            for each(var _loc2_:TreeCellRenderer in this.treeCellRendererList)
            {
               _loc2_.close();
            }
         }
      }
      
      public function openId(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TreeCellRenderer = null;
         _loc3_ = 0;
         while(_loc3_ < treeCellRendererList.length)
         {
            _loc2_ = treeCellRendererList[_loc3_];
            if(_loc2_.data.id == param1)
            {
               _loc2_.doNode();
            }
            _loc3_++;
         }
      }
      
      protected function drawLayout() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TreeCellRenderer = null;
         _loc2_ = 0;
         while(_loc2_ < this.treeCellRendererArray.length)
         {
            _loc1_ = this.treeCellRendererArray[_loc2_];
            if(_loc2_ == 0)
            {
               _loc1_.y = 0;
            }
            else
            {
               _loc1_.y = this.treeCellRendererArray[_loc2_ - 1].y + this.treeCellRendererArray[_loc2_ - 1].height;
            }
            _loc2_++;
         }
      }
      
      protected function updateAllNode() : void
      {
         for each(var _loc1_:TreeCellRenderer in this.treeCellRendererList)
         {
            _loc1_.updateRenderer(this._treeWidth);
         }
      }
      
      protected function drawUI() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TreeCellRenderer = null;
         this.treeContainer = new Sprite();
         this.addChild(this.treeContainer);
         _loc2_ = 0;
         while(_loc2_ < this.treeCellRendererArray.length)
         {
            _loc1_ = this.treeCellRendererArray[_loc2_];
            this.treeContainer.addChild(_loc1_);
            _loc2_++;
         }
         this.drawLayout();
         this.updateAllNode();
      }
      
      protected function resolveXMLData(param1:XML) : void
      {
         this.treeCellRendererVOArrayProvider = [];
         for each(var _loc2_:XML in param1.elements())
         {
            this.treeCellRendererVOArrayProvider.push(this.splitXMLDataToVO(null,_loc2_));
         }
         this.resolveArrayData(this.treeCellRendererVOArrayProvider);
      }
      
      protected function splitXMLDataToVO(param1:TreeCellRendererVO, param2:XML) : TreeCellRendererVO
      {
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc5_:TreeCellRendererVO = new TreeCellRendererVO();
         _loc5_.label = param2.@label;
         for each(var _loc6_:XML in param2.attributes())
         {
            _loc7_ = String(_loc6_.name());
            _loc4_ = _loc6_.toString();
            if(_loc7_ != "label")
            {
               _loc5_[_loc7_] = _loc4_;
            }
         }
         if(param1 != null)
         {
            _loc5_.parentNode = param1;
         }
         if(param2.elements().length() > 0)
         {
            _loc5_.childNodes = [];
            for each(var _loc3_:XML in param2.elements())
            {
               _loc5_.childNodes.push(this.splitXMLDataToVO(_loc5_,_loc3_));
            }
         }
         return _loc5_;
      }
      
      protected function resolveArrayData(param1:Array) : void
      {
         this.treeCellRendererArray = [];
         this.treeCellRendererList = [];
         for each(var _loc2_:TreeCellRendererVO in param1)
         {
            this.treeCellRendererArray.push(this.splitVOToRenderer(0,null,_loc2_));
         }
         this.drawUI();
      }
      
      protected function splitVOToRenderer(param1:int, param2:TreeCellRenderer, param3:TreeCellRendererVO) : TreeCellRenderer
      {
         var _loc5_:TreeCellRenderer = null;
         var _loc6_:Class = null;
         if(this._itemRenderer == null)
         {
            _loc5_ = new TreeCellRenderer();
         }
         else
         {
            _loc6_ = getDefinitionByName(getQualifiedClassName(this._itemRenderer)) as Class;
            _loc5_ = new _loc6_() as TreeCellRenderer;
         }
         if(param2 != null)
         {
            _loc5_.parentNode = param2;
         }
         _loc5_.level = param1;
         if(param3.hasChildNodes)
         {
            _loc5_.childNodes = [];
            param1++;
            this.maxLevel = param1;
            for each(var _loc4_:TreeCellRendererVO in param3.childNodes)
            {
               _loc5_.childNodes.push(this.splitVOToRenderer(param1,_loc5_,_loc4_));
            }
            _loc5_.drawChildrenDisplay();
         }
         _loc5_.data = param3;
         this.treeCellRendererList.push(_loc5_);
         return _loc5_;
      }
      
      public function get dataProvider() : *
      {
         return _dataProvider;
      }
      
      public function set dataProvider(param1:*) : void
      {
         _dataProvider = param1;
         if(param1 is XML)
         {
            this.xmlProvider = param1;
            this.resolveXMLData(param1);
            return;
         }
         if(param1 is Array)
         {
            this.treeCellRendererVOArrayProvider = param1;
            this.resolveArrayData(param1);
            return;
         }
      }
      
      public function get treeCellList() : Array
      {
         return treeCellRendererList;
      }
      
      public function get treeCellArray() : Array
      {
         return treeCellRendererArray;
      }
      
      public function dispose() : void
      {
         removeListener();
         for each(var _loc1_:TreeCellRenderer in this.treeCellRendererList)
         {
            _loc1_.dispose();
            _loc1_ = null;
         }
         this.treeCellRendererList.length = 0;
         this.treeCellRendererList = null;
      }
   }
}

