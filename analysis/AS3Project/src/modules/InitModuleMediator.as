package modules
{
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class InitModuleMediator extends Mediator
   {
      
      protected var NAME:String = "InitModuleMediator";
      
      public function InitModuleMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         facade.registerMediator(new TitleDataMediator());
      }
   }
}

