package modules.tiShenTuJian
{
   import models.managers.ActivityTaskManager;
   import modules.BasicModule;
   import org.moon.event.MoonEvent;
   
   public class TiShenTuJianModule extends BasicModule
   {
      
      private var items:Array = [];
      
      public function TiShenTuJianModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemView = null;
         mainPanel = addMovieClip("main_panel");
         super.render();
         var _loc1_:Array = ActivityTaskManager.getIns().getTasksByTaskClass(103);
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc2_ = new ItemView(mainPanel["item" + _loc3_]);
            _loc2_.setData(_loc1_[_loc3_ - 1]);
            _loc2_.newAddEventListener("event-click",onClick);
            items.push(_loc2_);
            _loc3_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            items[_loc1_].update();
            _loc1_++;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.ActivityTaskManager;
import models.vo.module.ActivityTaskDataVo;
import models.vo.module.ActivityTaskVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;

class ItemView extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var tvo:ActivityTaskVo;
   
   private var battleId:int = 0;
   
   public function ItemView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.addBtnEventByNames("btn_goFight,btn_goReward");
      this.setPointByNames("btn_goFight,btn_goReward",{"y":param1["getIcon"].y});
      this.txtTitle = TextManager.createTextMultiline(19,50,174,50,16,15854027,true,0,1);
      this.addItem(this.txtTitle);
      this.pMessage = this.createPropBodyMessage(82,240);
      this.addItem(this.pMessage);
      var _loc4_:int = int(param1.name.split("item")[1]) - 1;
      var _loc2_:String = ItemVoManager.getIns().getTipsContentById(544);
      var _loc3_:TextField = this.createTextField(26,297,167,26,"center",16,16238336);
      _loc3_.text = _loc2_.split(";")[_loc4_];
      this.addItem(_loc3_);
      _loc2_ = ItemVoManager.getIns().getTipsContentById(545);
      battleId = _loc2_.split(";")[_loc4_];
   }
   
   public function setData(param1:Object) : void
   {
      tvo = param1 as ActivityTaskVo;
      this.update();
   }
   
   public function update() : void
   {
      var _loc3_:Boolean = false;
      var _loc1_:Boolean = false;
      this.txtTitle.htmlText = TipsManager.align(tvo.name);
      var _loc2_:ActivityTaskDataVo = ActivityTaskManager.getIns().getTaskDataVo(tvo.id);
      if(_loc2_)
      {
         _loc3_ = _loc2_.isComplete;
         _loc1_ = _loc2_.canGetReward;
         this.hides(["btn_goFight","btn_goReward"]);
         if(_loc1_)
         {
            this.show("btn_goReward");
         }
         else if(!_loc3_)
         {
            this.show("btn_goFight");
         }
         this.getMc("getIcon").visible = _loc3_;
      }
      var _loc4_:RewardVo = Unify.vo(tvo.rewardId,"Reward.xml");
      this.pMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc4_.itemIds[0],_loc4_.nums[0]));
      this.addPropBodyEvent(this.pMessage);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc3_:ActivityTaskDataVo = null;
      var _loc5_:String = param1.currentTarget.name;
      var _loc2_:int = int(tvo.id);
      if(_loc5_ == "btn_goFight" && _loc2_ == 9202)
      {
         _loc3_ = ActivityTaskManager.getIns().getTaskDataVo(_loc2_ - 1);
         if(!_loc3_.isComplete)
         {
            this.alert(484);
            return;
         }
      }
      var _loc4_:Object = {
         "qId":_loc2_,
         "battleId":battleId
      };
      this.newDispatchEvent("event-click",_loc4_,_loc5_);
   }
}
