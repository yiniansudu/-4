package modules.diZangZhiYuan
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.DiZangZhiYuanVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   
   public class DiZangZhiYuanModule extends BasicModule
   {
      
      private var helpVo:DiZangZhiYuanVo;
      
      private var vo:ActivityVo;
      
      private var txtNum:TextField;
      
      private var btnFight:SimpleButton;
      
      private var btnFightAgain:SimpleButton;
      
      private var remain:int = 0;
      
      public function DiZangZhiYuanModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(400);
         helpVo = Unify.vo(1,"DiZangZhiYuan.xml");
         this.createEndTimeText(312,558,291,helpVo.activityId);
         txtNum = this.createTextField(314,504,291,25,"center",16);
         btnFight = this.getBtn("btnFight");
         btnFightAgain = this.getBtn("btnFightAgain");
         btnFightAgain.y = btnFight.y;
         setConfigVo(helpVo.activityId);
      }
      
      protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getActivityById(param1);
         var _loc2_:int = vo.dungeonId;
         remain = 1; // free entry flag for the mediator
         txtNum.text = "挑战次数不限";
         btnFight.visible = remain > 0;
         btnFightAgain.visible = !btnFight.visible;
      }
      
      public function get param() : Object
      {
         return {
            "remain":remain,
            "id":vo.dungeonId,
            "YB":vo.challengeAgainPointTicket
         };
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

