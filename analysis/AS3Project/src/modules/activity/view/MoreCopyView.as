package modules.activity.view
{
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MoreCopyView extends BasicView
   {
      
      protected var mcBtns:Vector.<McMoreButton> = new Vector.<McMoreButton>();
      
      protected var vo1:ActivityVo;
      
      protected var vo2:ActivityVo;
      
      protected var vo3:ActivityVo;
      
      protected var numTxt:TextField;
      
      protected var gemTxt:TextField;
      
      protected var timeTxt:TextField;
      
      protected var propMessage:PropMessage;
      
      public var copyId:int = 0;
      
      public function MoreCopyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McMoreButton = null;
         this.moduleName = "activity";
         mainPanel = getMovieClip("copy_more");
         this.addChild(mainPanel);
         var _loc3_:Array = ["btn_tz_1","btn_tz_2","btn_tz_3"];
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_ = new McMoreButton();
            _loc1_.buttonmc = mainPanel[_loc3_[_loc2_]];
            _loc1_.name = _loc3_[_loc2_];
            _loc1_.isButtonModel = true;
            _loc1_.addEvent();
            _loc1_.newAddEventListener("event-up",onMouseUp);
            mcBtns.push(_loc1_);
            _loc2_++;
         }
         initText();
         createPropMessage();
      }
      
      private function createPropMessage() : void
      {
         var _loc1_:int = 0;
         propMessage = createPropBodyMessage(167,421,9,9,2);
         this.addChild(propMessage);
         _loc1_ = 3;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].x += 50;
            _loc1_++;
         }
         _loc1_ = 6;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].x += 50;
            _loc1_++;
         }
      }
      
      protected function initText() : void
      {
         var _loc1_:TextField = CreateComponent.createTextMultiline(142,114,443,72,"none",18);
         timeTxt = CreateComponent.createTextField(142,193,445,27,"left",20,16776960);
         numTxt = CreateComponent.createTextField(142,496,195,27,"left",20,16776960);
         gemTxt = CreateComponent.createTextField(343,496,195,27,"left",20,16776960);
         _loc1_.text = "副本说明：\n乘时光之舟回到过去，挑战远古刑天。\n挑战者的属性将被锁定，考验操作技巧的时候到了！";
         this.addChild(_loc1_);
         this.addChild(timeTxt);
         this.addChild(numTxt);
         this.addChild(gemTxt);
      }
      
      protected function onMouseUp(param1:MoonEvent) : void
      {
         var _loc3_:ActivityVo = null;
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         if(_loc2_.name == "btn_tz_1")
         {
            _loc3_ = vo1;
         }
         else if(_loc2_.name == "btn_tz_2")
         {
            _loc3_ = vo2;
         }
         else
         {
            _loc3_ = vo3;
         }
         if(_loc2_.currentPage == 0)
         {
            this.newDispatchEvent("GOTO_COPY",_loc3_.dungeonId);
         }
         else
         {
            this.newDispatchEvent("AGAIN_FIGHT",{
               "copyId":_loc3_.dungeonId,
               "YB":_loc3_.challengeAgainPointTicket
            });
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc10_:int = 0;
         var _loc5_:McMoreButton = null;
         var _loc8_:ItemVo = null;
         var _loc4_:String = null;
         vo1 = ItemVoManager.getIns().getActivityById(param1.id1);
         vo2 = ItemVoManager.getIns().getActivityById(param1.id2);
         vo3 = ItemVoManager.getIns().getActivityById(param1.id3);
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo1.dungeonId);
         var _loc7_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo2.dungeonId);
         var _loc6_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo3.dungeonId);
         var _loc3_:int = _loc2_.dailyCountMax - _loc2_.dailyCount - _loc7_.dailyCount - _loc6_.dailyCount;
         _loc3_ = _loc3_ <= 0 ? 0 : _loc3_;
         numTxt.text = "今日可挑战次数:" + _loc3_;
         if(_loc3_ == 0)
         {
            gemTxt.text = "（花费" + vo1.challengeAgainPointTicket + "点券可再次挑战）";
            _loc10_ = 0;
            while(_loc10_ < mcBtns.length)
            {
               _loc5_ = mcBtns[_loc10_];
               _loc5_.currentPage = 1;
               _loc10_++;
            }
         }
         var _loc9_:int = int(vo1.itemIds.length);
         _loc10_ = 0;
         while(_loc10_ < _loc9_)
         {
            _loc8_ = new ItemVo();
            _loc8_.id = vo1.itemIds[_loc10_];
            propMessage.propBodys[_loc10_].addPropByItemVo(_loc8_);
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < vo2.itemIds.length)
         {
            _loc8_ = new ItemVo();
            _loc8_.id = vo2.itemIds[_loc10_];
            propMessage.propBodys[_loc10_ + _loc9_].addPropByItemVo(_loc8_);
            _loc10_++;
         }
         _loc9_ += vo2.itemIds.length;
         _loc10_ = 0;
         while(_loc10_ < vo3.itemIds.length)
         {
            _loc8_ = new ItemVo();
            _loc8_.id = vo3.itemIds[_loc10_];
            propMessage.propBodys[_loc10_ + _loc9_].addPropByItemVo(_loc8_);
            _loc10_++;
         }
         addPropBodyEvent(propMessage);
         if(timeTxt)
         {
            _loc4_ = vo1.underTime.split("-")[0];
            _loc4_ = Unify.getReplaces(_loc4_,["年","月"],"/") + "日";
            timeTxt.text = "活动截止时间:" + _loc4_;
         }
      }
      
      public function get dataVo1() : ActivityVo
      {
         return vo1;
      }
      
      public function get dataVo2() : ActivityVo
      {
         return vo2;
      }
      
      override public function dispose() : void
      {
         removePropBodyAll(propMessage);
         propMessage = null;
         numTxt = null;
         gemTxt = null;
         super.dispose();
      }
   }
}

