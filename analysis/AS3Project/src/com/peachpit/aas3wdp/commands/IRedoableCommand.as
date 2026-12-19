package com.peachpit.aas3wdp.commands
{
   public interface IRedoableCommand extends ICommand
   {
      
      function redo() : void;
   }
}

