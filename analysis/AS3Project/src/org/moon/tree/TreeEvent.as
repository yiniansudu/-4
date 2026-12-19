package org.moon.tree
{
   import flash.events.Event;
   
   public class TreeEvent extends Event
   {
      
      public static const CLICK_NODE:String = "clickNode";
      
      public static const CLOSE_ALL_TREE:String = "CLOSE_ALL_TREE";
      
      public var item:TreeCellRenderer;
      
      public function TreeEvent(param1:String, param2:TreeCellRenderer, param3:Boolean = false, param4:Boolean = false)
      {
         this.item = param2;
         super(param1,param3,param4);
      }
   }
}

