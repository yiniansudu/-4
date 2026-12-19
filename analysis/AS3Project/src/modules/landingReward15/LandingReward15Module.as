package modules.landingReward15
{
   import modules.BasicModule;
   import modules.landingReward15.model.LR15Manager;
   import modules.utils.Unify;
   
   public class LandingReward15Module extends BasicModule
   {
      
      public function LandingReward15Module()
      {
         super(false);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.update();
      }
      
      public function update() : void
      {
         var _loc2_:Boolean = LR15Manager.getIns().openZz;
         this.getBtn("btnBuyWelfare").visible = !_loc2_;
         this.getMc("buyIcon").visible = _loc2_;
         var _loc1_:int = LR15Manager.getIns().helpVo.activityId;
         this.createTitleText(383,524,248,Unify.getEndTimeById(_loc1_),0,"center",18,16776960,true);
         if(!LR15Manager.getIns().redPoint)
         {
            this.buttonIsGray(getBtn("btnGetReward"),true);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

