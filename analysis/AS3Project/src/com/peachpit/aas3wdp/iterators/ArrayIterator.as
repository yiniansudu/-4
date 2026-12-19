package com.peachpit.aas3wdp.iterators
{
   public class ArrayIterator implements IIterator
   {
      
      private var _index:uint = 0;
      
      private var _collection:Array;
      
      public function ArrayIterator(param1:Array)
      {
         super();
         _collection = param1;
         reset();
      }
      
      public function hasNext() : Boolean
      {
         return _index < _collection.length && _collection.length > 0;
      }
      
      public function next() : Object
      {
         return _collection[_index++];
      }
      
      public function reset() : void
      {
         _index = 0;
      }
   }
}

