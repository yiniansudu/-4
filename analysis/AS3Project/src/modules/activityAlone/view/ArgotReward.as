package modules.activityAlone.view
{
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import org.moon.TextManager;
   
   public class ArgotReward extends CommonDifficulty
   {
      
      protected var proxy:RequestProxy;
      
      public function ArgotReward()
      {
         super();
      }
      
      override protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("argotReward");
         proxy = new RequestProxy();
      }
      
      override protected function setView() : void
      {
         initView();
      }
      
      override protected function initView() : void
      {
         initText();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         btnShop = mainPanel["btn_lqlb"];
         btnShop.addEventListener("click",onGetReward);
      }
      
      override protected function initText() : void
      {
         txtNum = TextManager.createInputTextField(274,333,211,26,"none",22,16777215,true);
         this.addChild(txtNum);
      }
      
      protected function onGetReward(param1:MouseEvent) : void
      {
         proxy.sendMessage("scene.holidayHandler.getArgotReward",callBack,{"text":txtNum.text});
      }
      
      protected function callBack(param1:Object) : void
      {
         trace(param1);
         proxy.updateSaveData(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

