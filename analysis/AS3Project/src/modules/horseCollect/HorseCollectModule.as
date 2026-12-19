package modules.horseCollect
{
   import com.ywxgame.models.manager.HorseCollectManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class HorseCollectModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      protected var txtTicket:TextField;
      
      public function HorseCollectModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         tabbar = this.getMcTabBar(["btn_1","btn_2"],mainPanel);
         tabbar.tabbarIndex = 0;
         txtTicket = this.createTextField(668,104,137,23,"left",16,16776960);
         this.createTitleText(590,500,211,Unify.getEndTimeById(HorseCollectManager.getIns().helpVo.activeId),0,"center",16,16578745,true);
         this.updateMoney();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(398);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            this.newDispatchEvent("change",tabbar.tabbarIndex);
         }
      }
      
      public function get container() : MovieClip
      {
         return mainPanel["container"];
      }
      
      public function updateMoney() : void
      {
         txtTicket.text = "点券：" + Unify.ticket;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

