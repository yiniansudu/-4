package modules.activityAlone.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.utils.Unify;
   
   public class FuManYingChun extends ShuQiJiaYou
   {
      
      public function FuManYingChun()
      {
         super();
      }
      
      override protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("fuManYingChun");
      }
      
      override protected function setActiveId() : void
      {
         setConfigVo(CommonConfig.fuManId);
      }
      
      override protected function createText() : void
      {
         var _loc1_:TextField = createTitleText(342,527,252,"",0,"center",20,16764949,true);
         _loc1_.text = Unify.getEndTime(vo);
         _loc1_ = createTitleText(379,432,178,"",0,"center",18,7557166);
         _loc1_.text = mallVo.consumeYB + "点券，限购1次";
      }
   }
}

