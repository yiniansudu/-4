package modules.integralActivity.view
{
   import flash.display.Bitmap;
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.activity.model.ActivityModelManager;
   import modules.basic.BasicView;
   import modules.integralActivity.utils.IntegralConst;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class IntegralFightView extends BasicView
   {
      
      protected var vo1:ActivityVo;
      
      protected var vo2:ActivityVo;
      
      protected var text:TextField;
      
      protected var propMessage:PropMessage;
      
      protected var propNum:int = 4;
      
      protected var activityId1:int = IntegralConst.TZGM;
      
      protected var activityId2:int = IntegralConst.TZGM_2;
      
      protected var mcBtn1:McMoreButton;
      
      protected var mcBtn2:McMoreButton;
      
      public var pointTicket:int;
      
      public function IntegralFightView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Bitmap = null;
         this.moduleName = "integralActivity";
         mainPanel = getMovieClip("fight_panel");
         var _loc3_:Boolean = ActivityModelManager.getIns().activityIsOpenById(activityId1);
         if(_loc3_)
         {
            this.addChild(mainPanel);
            mcBtn1 = this.createMcMoreButton("btn_tz_1");
            mcBtn2 = this.createMcMoreButton("btn_tz_2");
            propMessage = createPropBodyMessage(0,0,propNum,propNum);
            _loc2_ = [propMessage.propBodys[0],propMessage.propBodys[1]];
            Unify.displayRank(_loc2_,2,22,0,186,302);
            _loc2_ = [propMessage.propBodys[2],propMessage.propBodys[3]];
            Unify.displayRank(_loc2_,2,22,0,400,302);
            setData();
         }
         else
         {
            _loc1_ = getBitmap("icon_over");
            _loc1_.x = 330;
            _loc1_.y = 290;
            this.addChild(_loc1_);
         }
      }
      
      private function setData() : void
      {
         text = CreateComponent.createTextField(163,463,430,30,"left",18,16763955);
         mainPanel.addChild(text);
         this.createTitleText(161,226,421,"",253,"left",18,16763955,true);
         vo1 = ItemVoManager.getIns().getActivityById(activityId1);
         vo2 = ItemVoManager.getIns().getActivityById(activityId2);
         setProp();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo1.dungeonId);
         var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo2.dungeonId);
         var _loc2_:int = _loc1_.dailyCountMax - _loc1_.dailyCount - _loc3_.dailyCount;
         _loc2_ = _loc2_ > 0 ? _loc2_ : 0;
         text.text = "今日可挑战次数:" + _loc2_ + "【所有存档共享挑战次数】";
         if(_loc2_ == 0)
         {
            pointTicket = vo1.challengeAgainPointTicket;
            text.appendText(",可花费" + pointTicket + "点券再次挑战");
            mcBtn1.currentPage = 1;
            mcBtn2.currentPage = 1;
         }
         else
         {
            mcBtn1.currentPage = 0;
            mcBtn2.currentPage = 0;
         }
      }
      
      protected function setProp() : void
      {
         var _loc1_:PropBody = null;
         var _loc4_:int = 0;
         var _loc2_:Array = vo1.itemId.split(";").concat(vo2.itemId.split(";"));
         var _loc3_:int = _loc2_.length > propNum ? propNum : _loc2_.length;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.visible = true;
            _loc1_.addProp(new Prop(int(_loc2_[_loc4_])));
            _loc4_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         var _loc3_:Object = {"type":_loc2_.currentPage};
         if(_loc2_ == mcBtn1)
         {
            _loc3_["id"] = vo1.dungeonId;
         }
         else
         {
            _loc3_["id"] = vo2.dungeonId;
         }
         this.newDispatchEvent("event-click",_loc3_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

