package modules.mazeTwo.commands
{
   import com.peachpit.aas3wdp.commands.ICommand;
   
   public class CommandManager
   {
      
      private static var _instance:CommandManager;
      
      private var _commands:Array;
      
      private var _index:int;
      
      public function CommandManager()
      {
         super();
         _commands = [];
         _index = 0;
      }
      
      public function putCommand(param1:ICommand) : void
      {
         _commands[_index++] = param1;
         _commands.splice(_index,_commands.length - _index);
      }
      
      public function setPosition(param1:int) : void
      {
         _index = param1;
      }
      
      public function getPosition() : int
      {
         return _index;
      }
      
      public function get commandMaxNum() : int
      {
         return _commands.length;
      }
      
      public function get isEndPosintion() : Boolean
      {
         return _index == _commands.length;
      }
      
      public function current() : ICommand
      {
         trace("current " + _index);
         return _commands[_index];
      }
      
      public function previous() : ICommand
      {
         trace("previous " + (_index - 1));
         return _commands[--_index];
      }
      
      public function next() : ICommand
      {
         trace("next " + _index);
         return _commands[_index++];
      }
      
      public function hasPreviousCommands() : Boolean
      {
         return _index >= 0;
      }
      
      public function hasNextCommands() : Boolean
      {
         return _index < _commands.length;
      }
   }
}

