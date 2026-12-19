package modules.arena.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.arena.model.ArenaModelManager;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class ChallengeView extends BasicView
   {
      
      private var txt_sycs:TextField;
      
      private var rankItemVos:Vector.<RankItem> = new Vector.<RankItem>();
      
      private var onePageNum:int = 10;
      
      private var noApplyTxt:TextField;
      
      public function ChallengeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "arena";
         mainPanel = getMovieClip("challenge_panel");
         txt_sycs = this.createTextField(784,116.3,44,29.8,"center",22,16757760);
         var _loc1_:TextField = this.createTextField(700,540,200,29,"left",16,16777215);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(166);
         addChild(_loc1_);
         updateNum();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new RankItem();
            _loc1_.x = 263 + Math.floor(_loc2_ % 5) * 130;
            _loc1_.y = 165 + Math.floor(_loc2_ / 5) * 190;
            _loc1_.newAddEventListener("REQUEST_FIGHT",onSendMessage);
            mainPanel.addChild(_loc1_);
            rankItemVos.push(_loc1_);
            _loc1_.visible = false;
            _loc2_++;
         }
      }
      
      public function updateNum() : void
      {
         txt_sycs.text = String(UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeNum);
      }
      
      public function showView(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:RankItem = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = rankItemVos[_loc4_];
            _loc3_.visible = false;
            _loc4_++;
         }
         var _loc2_:int = 0;
         if(param1.rivalInfo)
         {
            param1.rivalInfo.sortOn("rank",16);
            _loc4_ = 0;
            while(_loc4_ < param1.rivalInfo.length)
            {
               _loc3_ = rankItemVos[_loc4_];
               _loc3_.visible = true;
               _loc3_.addData(param1.rivalInfo[_loc4_]);
               _loc2_ = _loc4_;
               _loc4_++;
            }
         }
         if(ArenaModelManager.getIns().myRank <= 0)
         {
            if(++_loc2_ < rankItemVos.length)
            {
               _loc3_ = rankItemVos[_loc2_];
               _loc3_.visible = true;
               _loc3_.addRobot();
            }
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         addCover();
         this.newDispatchEvent(param1.type,param1.data);
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.NumberCom;
import modules.utils.Unify;
import org.moon.TipsManager;

class RankItem extends BasicView
{
   
   private var txt_nc:TextField;
   
   private var txt_zl:TextField;
   
   private var numLevel:NumberCom = new NumberCom();
   
   private var data:Object;
   
   private var isRobot:Boolean = false;
   
   public function RankItem()
   {
      super();
      this.moduleName = "arena";
      if(UserModelManager.getIns().getCurretPlayerInfo().p2)
      {
         mainPanel = getMovieClip("challenge_item_double");
      }
      else
      {
         mainPanel = getMovieClip("challenge_item");
      }
      mainPanel.head.stop();
      mainPanel.head.mouseEnabled = false;
      if(mainPanel.head2)
      {
         mainPanel.head2.stop();
         mainPanel.head2.mouseEnabled = false;
      }
      mainPanel.btn.addEventListener("click",onClick);
      this.addChild(mainPanel);
      createText();
      if(mainPanel.btnUser)
      {
         mainPanel.btnUser.visible = false;
      }
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {};
      if(isRobot)
      {
         _loc2_ = {"isRobot":isRobot};
      }
      else
      {
         _loc2_ = {
            "pkRecordId":data.recordId,
            "rid":data.rid,
            "pkUid":uint(data.uid)
         };
      }
      this.newDispatchEvent("REQUEST_FIGHT",_loc2_);
   }
   
   private function onUser(param1:MouseEvent) : void
   {
      Unify.sendNotification("CMD_CREATE_PERSON",{
         "uid":data.uid,
         "rid":data.recordId,
         "index":0
      },"person");
   }
   
   private function createText() : void
   {
      txt_nc = CreateComponent.createTextField(1.2,135.25,118.95,22.75,"center",16,0,false);
      this.addChild(txt_nc);
      txt_zl = CreateComponent.createTextField(1.2,160.25,118.95,22.75,"center",16,0,false);
      this.addChild(txt_zl);
      numLevel.setTextures(getClass("num_mc"));
      numLevel.isCenter = true;
      this.addChild(numLevel);
      numLevel.x = 48;
      numLevel.y = 113;
   }
   
   public function addData(param1:Object) : void
   {
      this.data = param1;
      txt_nc.text = Unify.getSimpleString(param1.name,6);
      txt_zl.text = "战力：" + Unify.numFloorStr(param1.atkPoint);
      numLevel.visible = true;
      isRobot = false;
      numLevel.number = param1.rank;
      mainPanel.head.gotoAndStop(param1.chardId);
      if(param1.hasOwnProperty("chardId2"))
      {
         mainPanel.head2.mouseEnabled = false;
         mainPanel.head2.gotoAndStop(param1.chardId2);
      }
   }
   
   public function addRobot() : void
   {
      txt_nc.htmlText = TipsManager.selectColor("神秘竞技者","#c24000");
      txt_zl.htmlText = TipsManager.selectColor("战力：旗鼓相当","#c24000");
      numLevel.visible = false;
      isRobot = true;
      mainPanel.head.gotoAndStop(Unify.getRoleFrame(Unify.currPlayer.p1.charID));
   }
   
   override public function dispose() : void
   {
      mainPanel.btn.removeEventListener("click",onClick);
   }
}
