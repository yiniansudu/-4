package modules.loginReward.view
{
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class ThanksgivingDayLogin2 extends ThanksgivingDayLogin
   {
      
      public function ThanksgivingDayLogin2()
      {
         super();
      }
      
      override protected function initRender() : void
      {
         allDay = 3;
         mainPanel = addMovieClip("thanksgivingDay2");
      }
      
      override protected function initView() : void
      {
         var _loc2_:int = 0;
         txtTitle = createTextField(357,415,245,26,"center",16,16773824,true);
         txtNum = createTextField(4220,4840,94,22,"center",16,16777215,false);
         createTitleText(379,490,180,"",172,"center",16,15046733,true);
         var _loc1_:int = 3;
         propMessage = this.createPropBodyMessage(490,343,_loc1_,_loc1_,10);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            propMessage.propBodys[_loc2_].addPropBodyBg(this.getMovieClip("propBodyBg"),-8,-5);
            _loc2_++;
         }
         mcBtn = this.createMcMoreButton("btn");
         icon = this.getMc("icon");
         datas = ItemVoManager.getIns().landingRewardOtherVos;
         Unify.arraySortByParam(datas,"id");
         createItem();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
      }
   }
}

