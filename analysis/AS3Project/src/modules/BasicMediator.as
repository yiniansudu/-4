package modules
{
   public class BasicMediator extends MediatorBasic
   {
      
      public function BasicMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         param2.setModuleName(param1);
         param2.renderComplete = renderComplete;
      }
      
      protected function renderComplete() : void
      {
         addSimpleteButtonEvent();
      }
      
      protected function updateToolRight() : void
      {
         facade.sendNotification("UPDATE_LIGHT_BY_NAME",NAME);
      }
      
      override public function onRemove() : void
      {
         removeSimpleteButtonEvent();
         viewComponent.destroy();
         super.onRemove();
      }
   }
}

