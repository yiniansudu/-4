package modules.activityAlone
{
   import modules.ModuleBasic;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.activityAlone.iface.IActivityAloneFactory;
   import modules.activityAlone.view.ActivtiyAloneBasic;
   import modules.activityAlone.view.ActivtiyAloneFactory;
   
   public class ActivityAloneModule extends ModuleBasic
   {
      
      private var activityAloneFactor:IActivityAloneFactory;
      
      private var activityAlone:IActivityAlone;
      
      public function ActivityAloneModule()
      {
         super();
      }
      
      public function get loginBasic() : ActivtiyAloneBasic
      {
         return ActivtiyAloneBasic(activityAlone);
      }
      
      override public function setInitData(param1:Object) : void
      {
         activityAloneFactor = new ActivtiyAloneFactory();
         activityAlone = activityAloneFactor.create(param1.paramData);
         this.addChild(loginBasic);
      }
      
      override public function destroy() : void
      {
         if(activityAlone)
         {
            loginBasic.removeFromParent(true);
            activityAlone = null;
         }
         super.destroy();
      }
   }
}

