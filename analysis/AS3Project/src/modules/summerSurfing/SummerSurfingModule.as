package modules.summerSurfing
{
   import flash.text.TextField;
   import models.managers.LocalDataManager;
   import models.vo.SummerSurfingVO;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class SummerSurfingModule extends BasicModule
   {
      
      public var helpVo:SummerSurfingVO;
      
      public var remain:int;
      
      private var txtNum:TextField;
      
      private var mcBtn:McMoreButton;
      
      public function SummerSurfingModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         helpVo = Unify.vo(1,"SummerSurfing.xml");
         var _loc2_:String = Unify.getEndTimeById(helpVo.activityId);
         createTitleText(324,109,291,_loc2_,0,"center",18,15071998,true,731714);
         createtTitleTextMultiline(210,164,550,71,helpVo.tip,0,18,16770091,true,731714);
         txtNum = createtTitleTextMultiline(480,530,201,70,"center",0,18,16770091,true,731714);
         this.getMc("role").gotoAndStop(Unify.getRoleFrame(Unify.currPlayer.p1.charID));
         remain = helpVo.freeNum - ItemVoManager.getIns().getLevelById(helpVo.dungeonId).dailyCount;
         txtNum.text = remain > 0 ? Unify.tip(466,remain) : Unify.tip(467);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(469);
         mcBtn = this.createMcMoreButton("twoPerson",mainPanel);
         var _loc1_:Object = LocalDataManager.getIns().getData("summerSurfing");
         if(_loc1_ && _loc1_.state)
         {
            mcBtn.currentPage = _loc1_.state - 1;
         }
         mcBtn.buttonmc.visible = Unify.hasP2;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         mcBtn.currentPage = 1 - mcBtn.currentPage;
         LocalDataManager.getIns().saveData("summerSurfing","state",mcBtn.currentPage + 1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

