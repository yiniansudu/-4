package modules.integralActivity.view
{
   import flash.display.Bitmap;
   import flash.text.TextField;
   import modules.activity.model.ActivityModelManager;
   import modules.basic.BasicView;
   import modules.integralActivity.model.IntegralModelManager;
   import modules.integralActivity.utils.IntegralConst;
   import modules.utils.CreateComponent;
   
   public class IntegralRechargeView extends BasicView
   {
      
      private var txt:TextField;
      
      public function IntegralRechargeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "integralActivity";
         mainPanel = getMovieClip("recharge_panel");
      }
      
      override protected function render() : void
      {
         var _loc2_:Bitmap = null;
         var _loc1_:int = IntegralConst.CZSJF;
         var _loc3_:Boolean = ActivityModelManager.getIns().activityIsOpenById(_loc1_);
         if(_loc3_)
         {
            this.addChild(mainPanel);
            this.createTitleText(363,299,243,"",254,"left",20,16774902,true,3932160);
            txt = CreateComponent.createTextField(533,441,80,27,"left",20,16776960);
            mainPanel.addChild(txt);
         }
         else
         {
            _loc2_ = getBitmap("icon_over");
            _loc2_.x = 330;
            _loc2_.y = 290;
            this.addChild(_loc2_);
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(txt)
         {
            _loc1_ = IntegralModelManager.getIns().gem;
            txt.text = _loc1_ + "";
            if(_loc1_ == 0)
            {
               btnIsMouseEnabled(getBtn("btn_lq"),false);
            }
            else
            {
               btnIsMouseEnabled(getBtn("btn_lq"),true);
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

