package com.peachpit.aas3wdp.commands
{
   public interface IUndoableCommand extends ICommand
   {
      
      function undo() : void;
   }
}

