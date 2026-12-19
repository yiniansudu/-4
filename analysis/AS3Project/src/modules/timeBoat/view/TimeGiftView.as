package modules.timeBoat.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.TimeGiftVo;
   import modules.basic.BasicView;
   import modules.timeBoat.model.TimeBoatModelManager;
   import modules.utils.CreateComponent;
   
   public class TimeGiftView extends BasicView
   {
      
      private var titleTxt:TextField;
      
      private var contentTxt:TextField;
      
      private var dayNum:int;
      
      public function TimeGiftView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "timeBoat";
         mainPanel = getMovieClip("timeGift");
         this.addChild(mainPanel);
         titleTxt = CreateComponent.createTextMultiline(259,208,406,56,"none",20);
         contentTxt = CreateComponent.createTextMultiline(259,273,406,100,"none",20,16776960);
         this.addChild(titleTxt);
         this.addChild(contentTxt);
      }
      
      public function update() : void
      {
         dayNum = TimeBoatModelManager.getIns().timeBoatVo.offlineTime;
         titleTxt.text = "欢迎造梦小勇士归来，在你不在的这" + dayNum + "天内，时光之舟帮你寻回：";
         dayNum = dayNum >= CommonConfig.offlineTimeMax ? CommonConfig.offlineTimeMax : dayNum;
         var _loc1_:TimeGiftVo = TimeBoatModelManager.getIns().timeGiftVo;
         contentTxt.text = "灵魂 " + _loc1_.spirit * dayNum + "\n" + "经验 " + _loc1_.exp * dayNum + "\n" + "神秘商店购买次数+" + _loc1_.stallNum * dayNum;
      }
      
      public function get doubleValue() : int
      {
         return dayNum * CommonConfig.timeGiftPointTicket;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

