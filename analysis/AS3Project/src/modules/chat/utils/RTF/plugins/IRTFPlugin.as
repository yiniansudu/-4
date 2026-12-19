package modules.chat.utils.RTF.plugins
{
   import modules.chat.utils.RTF.RichTextField;
   
   public interface IRTFPlugin
   {
      
      function setup(param1:RichTextField) : void;
      
      function get enabled() : Boolean;
      
      function set enabled(param1:Boolean) : void;
   }
}

