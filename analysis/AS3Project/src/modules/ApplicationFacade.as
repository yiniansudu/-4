package modules
{
   import controllers.StartupCommand;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class ApplicationFacade extends Facade
   {
      
      private static var _ins:ApplicationFacade;
      
      public function ApplicationFacade()
      {
         super();
      }
      
      public static function getInstance() : ApplicationFacade
      {
         if(_ins == null)
         {
            _ins = new ApplicationFacade();
         }
         return _ins;
      }
      
      override protected function initializeController() : void
      {
         super.initializeController();
         registerCommand("START_UP",StartupCommand);
      }
      
      public function startUp(param1:*) : void
      {
         sendNotification("START_UP",param1);
      }
   }
}

