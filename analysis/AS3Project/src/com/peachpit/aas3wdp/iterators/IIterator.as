package com.peachpit.aas3wdp.iterators
{
   public interface IIterator
   {
      
      function reset() : void;
      
      function next() : Object;
      
      function hasNext() : Boolean;
   }
}

