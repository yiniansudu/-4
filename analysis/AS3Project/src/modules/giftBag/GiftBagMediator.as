package modules.giftBag
{
   import modules.MediatorBasic;
   import modules.giftBag.model.GiftBagProxy;
   import modules.giftBag.view.SchoolOpenMediator;
   import modules.giftBag.view.ZmYear10Mediator;
   
   public class GiftBagMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:GiftBagModule;
      
      public function GiftBagMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as GiftBagModule;
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(param1.paramData == "zmYear10")
         {
            facade.sendNotification("zmYear10");
         }
         else
         {
            facade.sendNotification("openSchool");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new GiftBagProxy());
         facade.registerMediator(new SchoolOpenMediator("SCHOOL_OPEN_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ZmYear10Mediator("ZM_YEAR10_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("GiftBagProxy");
         facade.removeMediator("SCHOOL_OPEN_MEDIATOR");
         facade.removeMediator("ZM_YEAR10_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

