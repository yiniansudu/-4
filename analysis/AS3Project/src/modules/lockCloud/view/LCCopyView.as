package modules.lockCloud.view
{
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class LCCopyView extends BasicView
   {
      
      protected var mcBtns:Vector.<McMoreButton> = new Vector.<McMoreButton>();
      
      protected var vo1:ActivityVo;
      
      protected var vo2:ActivityVo;
      
      protected var vo3:ActivityVo;
      
      protected var vo4:ActivityVo;
      
      protected var numTxt:TextField;
      
      protected var gemTxt:TextField;
      
      protected var propMessage:PropMessage;
      
      public var copyId:int = 0;
      
      public function LCCopyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McMoreButton = null;
         this.moduleName = "lockCloud";
         mainPanel = getMovieClip("copy_more");
         this.addChild(mainPanel);
         var _loc3_:Array = ["btn_tz_1","btn_tz_2","btn_tz_3","btn_tz_4"];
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
         createPropMessage();
         initText();
         setData();
      }
      
      private function createPropMessage() : void
      {
         var _loc1_:int = 0;
         propMessage = createPropBodyMessage(43,374,14,14,0);
         this.addChild(propMessage);
         _loc1_ = 3;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].x += 24;
            _loc1_++;
         }
         _loc1_ = 6;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].x += 28;
            _loc1_++;
         }
         _loc1_ = 10;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].x += 26;
            _loc1_++;
         }
      }
      
      protected function initText() : void
      {
         var _loc1_:TextField = CreateComponent.createTextMultiline(42,114,704,48,"none",18);
         var _loc2_:TextField = CreateComponent.createTextField(42,170,247,27,"left",20,16776960);
         numTxt = CreateComponent.createTextField(42,496,195,27,"left",20,16776960);
         gemTxt = CreateComponent.createTextField(317,496,195,27,"left",20,16776960);
         _loc1_.text = "风云变幻，雷雨交加。乘时光之舟回到过去，挑战雨神屏翳。\n挑战者的属性将被锁定，考验操作技巧的时候到了！";
         _loc2_.text = ItemVoManager.getIns().getTipsContentById(128);
         this.addChild(_loc1_);
         this.addChild(_loc2_);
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
         else if(_loc2_.name == "btn_tz_3")
         {
            _loc3_ = vo3;
         }
         else
         {
            _loc3_ = vo4;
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
      
      public function setData() : void
      {
         var _loc9_:int = 0;
         var _loc4_:McMoreButton = null;
         var _loc7_:ItemVo = null;
         vo1 = ItemVoManager.getIns().getActivityById(250);
         vo2 = ItemVoManager.getIns().getActivityById(251);
         vo3 = ItemVoManager.getIns().getActivityById(252);
         vo4 = ItemVoManager.getIns().getActivityById(1058);
         var _loc1_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo1.dungeonId);
         var _loc6_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo2.dungeonId);
         var _loc5_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo3.dungeonId);
         var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo4.dungeonId);
         var _loc2_:int = _loc1_.dailyCountMax - _loc1_.dailyCount - _loc6_.dailyCount - _loc5_.dailyCount - _loc3_.dailyCount;
         _loc2_ = _loc2_ <= 0 ? 0 : _loc2_;
         numTxt.text = "今日可挑战次数:" + _loc2_;
         if(_loc2_ == 0)
         {
            gemTxt.text = "（花费" + vo1.challengeAgainPointTicket + "点券可再次挑战）";
            _loc9_ = 0;
            while(_loc9_ < mcBtns.length)
            {
               _loc4_ = mcBtns[_loc9_];
               _loc4_.currentPage = 1;
               _loc9_++;
            }
         }
         var _loc8_:int = int(vo1.itemIds.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc7_ = new ItemVo();
            _loc7_.id = vo1.itemIds[_loc9_];
            propMessage.propBodys[_loc9_].addPropByItemVo(_loc7_);
            _loc9_++;
         }
         _loc9_ = 0;
         while(_loc9_ < vo2.itemIds.length)
         {
            _loc7_ = new ItemVo();
            _loc7_.id = vo2.itemIds[_loc9_];
            propMessage.propBodys[_loc9_ + _loc8_].addPropByItemVo(_loc7_);
            _loc9_++;
         }
         _loc8_ += vo2.itemIds.length;
         _loc9_ = 0;
         while(_loc9_ < vo3.itemIds.length)
         {
            _loc7_ = new ItemVo();
            _loc7_.id = vo3.itemIds[_loc9_];
            propMessage.propBodys[_loc9_ + _loc8_].addPropByItemVo(_loc7_);
            _loc9_++;
         }
         _loc8_ += vo3.itemIds.length;
         _loc9_ = 0;
         while(_loc9_ < vo4.itemIds.length)
         {
            _loc7_ = new ItemVo();
            _loc7_.id = vo4.itemIds[_loc9_];
            propMessage.propBodys[_loc9_ + _loc8_].addPropByItemVo(_loc7_);
            _loc9_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      public function get dataVo1() : ActivityVo
      {
         return vo1;
      }
      
      public function get dataVo2() : ActivityVo
      {
         return vo2;
      }
      
      public function get dataVo3() : ActivityVo
      {
         return vo3;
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

