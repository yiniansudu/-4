package modules.activityAlone.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.RewardVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class ActivtiyAloneBasic extends BasicView implements IActivityAlone
   {
      
      protected var onePageNum:int;
      
      protected var datas:Array;
      
      protected var _data:Object;
      
      protected var btnClose:SimpleButton;
      
      protected var btnShop:SimpleButton;
      
      protected var btnStove:SimpleButton;
      
      protected var btnFight:McMoreButton;
      
      protected var btnGetReward:McMoreButton;
      
      protected var vo:ActivityVo;
      
      protected var rewardVo:RewardVo;
      
      protected var txtNum:TextField;
      
      protected var txtTime:TextField;
      
      protected var iconLoad:IconLoad;
      
      public var closeHandler:Function;
      
      public var goFightHandler:Function;
      
      public var goShopHandler:Function;
      
      public var goStoveHandler:Function;
      
      public var goGetRewardHandler:Function;
      
      protected var help:BasicHelp;
      
      protected var propMessage:PropMessage;
      
      public function ActivtiyAloneBasic()
      {
         this.moduleName = "activityAlone";
         super();
      }
      
      protected function setConfigVo(param1:int) : void
      {
      }
      
      protected function addTip() : void
      {
         help = new BasicHelp(mainPanel);
         var _loc1_:MovieClip = mainPanel.lockIcon;
         if(_loc1_)
         {
            help.tip.addDisplayEvent("lockIcon",371);
         }
         var _loc2_:MovieClip = mainPanel.lockIcon1;
         if(_loc2_)
         {
            help.tip.addDisplayEvent("lockIcon1",371);
         }
      }
      
      protected function initView() : void
      {
         initText();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         if(mainPanel["btnShop"])
         {
            btnShop = mainPanel["btnShop"];
            btnShop.addEventListener("click",onClick);
         }
         if(mainPanel["btnFight"])
         {
            btnFight = createMcMoreButton("btnFight");
         }
      }
      
      protected function initText() : void
      {
         txtNum = createTextField(212,405,188,25,"left",18,16776960,true);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnClose)
         {
            callClose();
         }
         else if(param1.currentTarget == btnShop)
         {
            callGoShop();
         }
         else if(param1.currentTarget == btnStove)
         {
            callGoStove();
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         callGoFight();
      }
      
      protected function getDungeonId(param1:int) : int
      {
         return vo.dungeonId;
      }
      
      public function callClose() : void
      {
         if(Boolean(closeHandler))
         {
            closeHandler();
         }
      }
      
      public function callGoFight() : void
      {
         if(btnFight)
         {
            if(btnFight.currentPage == 0)
            {
               btnFight.buttonIsEnabled(false);
            }
         }
         if(Boolean(goFightHandler))
         {
            goFightHandler(data);
         }
      }
      
      public function callGoShop() : void
      {
         if(Boolean(goShopHandler))
         {
            goShopHandler();
         }
      }
      
      public function callGoStove() : void
      {
         if(Boolean(goStoveHandler))
         {
            goStoveHandler();
         }
      }
      
      public function callGetReward() : void
      {
         if(Boolean(goGetRewardHandler))
         {
            goGetRewardHandler();
         }
      }
      
      public function updateItem() : void
      {
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      override public function dispose() : void
      {
         btnClose.removeEventListener("click",onClick);
         if(btnShop)
         {
            btnShop.removeEventListener("click",onClick);
         }
         if(btnStove)
         {
            btnStove.removeEventListener("click",onClick);
         }
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage = null;
         }
         super.dispose();
      }
   }
}

