package modules.activityAlone.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.RecordNewManager;
   import models.vo.module.ItemVoManager;
   import modules.activityAlone.iface.IActivityAlone;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class ThankGift extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      protected var tabbar:McTabBar;
      
      protected var icon:MovieClip;
      
      protected var txtTips:TextField;
      
      public function ThankGift()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.setMainPanel();
         super.render();
         this.setView();
      }
      
      protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("thankGift");
      }
      
      override protected function initView() : void
      {
         super.initView();
         btnGetReward = createMcMoreButton("btn_getReward");
      }
      
      protected function setView() : void
      {
         initView();
         setConfigVo(673);
         createProp();
         this.createTitleText(379,493,180,"",219,"center",18,16421445,true);
         this.txtTips = this.createTextField(357,415,245,25,"center",16,16773824,true,3347219);
         icon = this.getMc("icon");
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"],mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         callGetReward();
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getActivityById(param1);
         _data = {"activeId":param1};
      }
      
      override public function updateItem() : void
      {
         if(RecordNewManager.getIns().activeList[vo.id] == 1)
         {
            if(btnGetReward)
            {
               removeMcBtnEvent(btnGetReward);
               btnGetReward.buttonmc.gotoAndStop(7);
            }
         }
      }
      
      protected function createProp() : void
      {
         propMessage = this.createPropBodyMessage(357,343,3,3,31);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

