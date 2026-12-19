package org.moon.tree
{
   public dynamic class TreeCellRendererVO
   {
      
      private var _parentNode:TreeCellRendererVO;
      
      private var _childNodes:Array;
      
      private var _hasParentNode:Boolean;
      
      private var _hasChildNodes:Boolean;
      
      private var _label:String;
      
      public function TreeCellRendererVO()
      {
         super();
      }
      
      public function get label() : String
      {
         return _label;
      }
      
      public function set label(param1:String) : void
      {
         _label = param1;
      }
      
      public function get hasChildNodes() : Boolean
      {
         return _hasChildNodes;
      }
      
      public function get hasParentNodes() : Boolean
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
      
      public function get parentNode() : TreeCellRendererVO
      {
         return _parentNode;
      }
      
      public function set parentNode(param1:TreeCellRendererVO) : void
      {
         _parentNode = param1;
         if(_parentNode != null)
         {
            this._hasParentNode = true;
         }
      }
   }
}

