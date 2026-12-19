package modules.midAutumnMc.view
{
   import flash.utils.setTimeout;
   import modules.basic.BasicView;
   
   public class MidControlMcView extends BasicView
   {
      
      public function MidControlMcView()
      {
         super();
      }
      
      public function start() : void
      {
         newDispatchEvent("PLAY_MUSIC");
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               newDispatchEvent("BOBING_STOP");
            };
         })(),1000);
      }
   }
}

