package modules.treeDay
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.EveryWeekManager;
   import modules.BasicModule;
   import modules.treeDay.model.TreeDayProxy;
   
   public class TreeDayModule extends BasicModule
   {
      
      private var txtNum:TextField;
      
      private var btnPlay:SimpleButton;
      
      private var btnRePlay:SimpleButton;
      
      public var number:int;
      
      public function TreeDayModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         this.createTitleText(590,495,291,"",291,"center",18,16770464,true);
         this.txtNum = this.createTextField(715,453,165,25,"right",18,0,false);
         btnRePlay = this.getBtn("btn_replay");
         btnPlay = this.getBtn("btn_play");
         btnRePlay.x = btnPlay.x;
         this.update();
      }
      
      public function update() : void
      {
         number = TreeDayProxy.helpVo.dayMaxNum - EveryWeekManager.getIns().composeSeedNum;
         if(number > 0)
         {
            this.txtNum.text = "今日可挑战次数：" + number;
         }
         else
         {
            this.txtNum.text = "今日可挑战次数：0 ,花费" + TreeDayProxy.helpVo.challengeAgainPointTicket + "点券再次育种";
         }
         btnPlay.visible = btnRePlay.visible = false;
         number > 0 ? (btnPlay.visible = true) : (btnRePlay.visible = true);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

