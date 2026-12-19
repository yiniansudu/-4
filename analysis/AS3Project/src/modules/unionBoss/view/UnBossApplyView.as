package modules.unionBoss.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.EveryWeekManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import modules.basic.BasicView;
   import modules.union.model.UnionModelManager;
   import modules.unionBoss.model.UnBossManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   
   public class UnBossApplyView extends BasicView
   {
      
      private var selectView:SelectView;
      
      private var userVo:UserVO;
      
      private var txtPlayer:TextField;
      
      private var txtSm:TextField;
      
      private var label:MovieClip;
      
      private var btnMore:McMoreButton;
      
      private var progress:McProgressBar;
      
      private var date:Date;
      
      public function UnBossApplyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "unionBoss";
         mainPanel = getMovieClip("apply_panel");
         label = mainPanel.label;
         label.visible = false;
         btnMore = new McMoreButton();
         btnMore.buttonmc = mainPanel.btn_more;
         btnMore.addEvent();
         btnMore.isButtonModel = true;
         btnMore.newAddEventListener("event-down",onClick);
         progress = getMcProgress(mainPanel["loadMc"]);
         createTxt();
      }
      
      private function createTxt() : void
      {
         txtSm = CreateComponent.createTextMultiline(212,258,489,56,"none",18,16776960);
         mainPanel.addChild(txtSm);
         txtPlayer = CreateComponent.createTextField(220,338,157,26,"left",18,16776960);
         mainPanel.addChild(txtPlayer);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(btnMore.currentPage == 0)
         {
            this.newDispatchEvent("APPLY_UN_BOSS");
            return;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            selectView = new SelectView();
            selectView.newAddEventListener("change",onChange);
            this.addChild(selectView);
         }
         else
         {
            userVo = UserModelManager.getIns().getCurretPlayerInfo().p1;
            this.newDispatchEvent("change",userVo);
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         if(param1.data == 0)
         {
            userVo = UserModelManager.getIns().getCurretPlayerInfo().p1;
         }
         else
         {
            userVo = UserModelManager.getIns().getCurretPlayerInfo().p2;
         }
         this.newDispatchEvent("change",userVo);
         removeSelectView();
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         update();
      }
      
      public function update() : void
      {
         var _loc4_:Object = null;
         var _loc9_:String = null;
         var _loc7_:int = 0;
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         if(!UnionModelManager.getIns().currentUnionVo)
         {
            this.alert(0,"联盟未取得数据");
            return;
         }
         var _loc8_:int = UnionModelManager.getIns().unionData.leagueBossUserNum;
         var _loc1_:int = UnionModelManager.getIns().currentUnionVo.battleNum;
         var _loc11_:int = new Date(GameData.time).day;
         date = new Date(UnionModelManager.getIns().unionData.leagueBossTime);
         var _loc6_:int = date.getHours();
         if(UnBossManager.getIns().isNewBoss)
         {
            _loc6_ = 0;
            _loc8_ = 0;
            _loc4_ = UnionModelManager.getIns().unionData.bossSettings;
            if(_loc4_)
            {
               _loc6_ = int(_loc4_.time.hour);
               for(var _loc10_:String in _loc4_.boss)
               {
                  if(Number(_loc10_) == UnBossManager.getIns().bossIndex)
                  {
                     _loc8_ += _loc4_.boss[_loc10_].cnt || 0;
                  }
               }
            }
         }
         txtSm.htmlText = TipsManager.yellow("涛杌入侵时间:星期六" + _loc6_) + "点<br>" + TipsManager.yellow("应战人数达到" + _loc1_ + "人后涛杌才会如期开战。");
         txtPlayer.text = "已应战人数：" + _loc8_ + "（截止星期五晚24点）";
         if(UnBossManager.getIns().isNewBoss)
         {
            _loc9_ = UnBossManager.getIns().bossName;
            txtSm.htmlText = Unify.tip(256,[_loc9_,_loc6_,_loc1_,_loc9_]);
            txtPlayer.htmlText = Unify.tip(257,[_loc9_,_loc8_]);
         }
         progress.value = _loc8_ / _loc1_;
         progress.setText(_loc8_ + "/" + _loc1_,370,378,64);
         if(UnBossManager.getIns().isNewBoss)
         {
            _loc7_ = EveryWeekManager.getIns().applyForBossIndex;
         }
         else
         {
            _loc7_ = UnionModelManager.getIns().personData.isApplyLeagueBoss;
         }
         btnMore.setCurrentFame(_loc7_);
         var _loc5_:Number = UnionModelManager.getIns().unionData.leagueBossTime;
         if(_loc5_ > 0)
         {
            _loc2_ = _loc5_ - GameData.time;
            _loc2_ = _loc2_ / 1000 / 60;
            btnMore.visible = false;
            label.visible = false;
            label.gotoAndStop(1);
            if(UnBossManager.getIns().isNewBoss)
            {
               if(UnBossManager.getIns().bossIndex == EveryWeekManager.getIns().applyForBossIndex)
               {
                  if(_loc7_)
                  {
                     label.visible = true;
                  }
                  else
                  {
                     btnMore.visible = true;
                  }
               }
               else
               {
                  btnMore.visible = true;
                  btnMore.setCurrentFame(0);
               }
               if(UnionModelManager.getIns().unionData.leagueBossStatus == 2)
               {
                  label.visible = true;
                  btnMore.visible = false;
                  label.gotoAndStop(2);
               }
            }
            else
            {
               if(_loc7_ == 1)
               {
                  label.visible = true;
               }
               else
               {
                  btnMore.visible = true;
               }
               if(UnionModelManager.getIns().unionData.leagueBossStatus == 2)
               {
                  label.visible = true;
                  btnMore.visible = false;
                  label.gotoAndStop(2);
               }
            }
            if(date.day == _loc11_)
            {
               if(progress.value < 1)
               {
                  label.visible = true;
                  btnMore.visible = false;
                  label.gotoAndStop(3);
               }
            }
            _loc3_ = UnBossManager.getIns().isNewBoss ? 0 : 10;
            if(progress.value >= 1 && _loc2_ < _loc3_)
            {
               label.visible = false;
               btnMore.visible = true;
               btnMore.setCurrentFame(1);
            }
            if(UnBossManager.getIns().isNewBoss)
            {
               if(_loc2_ < -60)
               {
                  label.visible = true;
                  label.gotoAndStop(4);
                  btnMore.visible = false;
               }
            }
         }
      }
      
      private function removeSelectView() : void
      {
         if(selectView)
         {
            selectView.newRemoveEventListener("change",onChange);
            selectView.removeFromParent(true);
            selectView = null;
         }
      }
      
      override public function dispose() : void
      {
         removeSelectView();
         if(btnMore)
         {
            btnMore.removeEvent();
            btnMore.newRemoveEventListener("event-down",onClick);
            btnMore.dispose();
            btnMore = null;
         }
         if(progress)
         {
            progress.dispose();
            progress = null;
         }
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.geom.Point;
import flash.text.TextField;
import modules.basic.BasicViewRoleHead;
import modules.utils.CreateComponent;

class SelectView extends BasicViewRoleHead
{
   
   public function SelectView()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "unionBoss";
      mainPanel = getMovieClip("p1p2_panel");
      this.addChild(mainPanel);
      initPlayerHead(true,new Point(312,262),new Point(521,262));
      createMcTabBar();
      getBtn("btn_sure").addEventListener("click",onClick);
      var _loc1_:TextField = CreateComponent.createTextMultiline(292,197,345,52,"none",20);
      this.addChild(_loc1_);
      _loc1_.text = "当前BOSS只能选择一个角色进行挑战请选择挑战角色";
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("change",tabBar.tabbarIndex);
   }
   
   override public function dispose() : void
   {
      getBtn("btn_sure").removeEventListener("click",onClick);
      super.dispose();
   }
}
