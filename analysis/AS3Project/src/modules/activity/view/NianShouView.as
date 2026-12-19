package modules.activity.view
{
   import flash.display.MovieClip;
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
   
   public class NianShouView extends BasicView
   {
      
      protected var mcBtns:Vector.<McMoreButton> = new Vector.<McMoreButton>();
      
      protected var vo1:ActivityVo;
      
      protected var vo2:ActivityVo;
      
      protected var vo3:ActivityVo;
      
      protected var numTxt:TextField;
      
      protected var propMessage:PropMessage;
      
      protected var action:MovieClip;
      
      protected var actionNum:int = 0;
      
      public var copyId:int = 0;
      
      public function NianShouView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McMoreButton = null;
         this.moduleName = "activity";
         mainPanel = getMovieClip("nianshou_panel");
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
         action = mainPanel["action"];
         action.addFrameScript(29,onAction);
      }
      
      private function onAction() : void
      {
         actionNum = actionNum + 1;
         if(actionNum < 6)
         {
            action.gotoAndPlay(1);
         }
         else
         {
            actionNum = 0;
         }
      }
      
      private function createPropMessage() : void
      {
         var _loc1_:int = 0;
         propMessage = createPropBodyMessage(144,440,9,9,2);
         this.addChild(propMessage);
         _loc1_ = 3;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].x += 72;
            if(_loc1_ >= 6)
            {
               propMessage.propBodys[_loc1_].x += 75;
            }
            _loc1_++;
         }
      }
      
      protected function initText() : void
      {
         var _loc1_:TextField = CreateComponent.createTextField(10,558,900,25,"left",18);
         var _loc2_:TextField = CreateComponent.createTextField(319,88,305,25,"center",18,16750899);
         numTxt = CreateComponent.createTextField(250,370,470,27,"center",20,16776960);
         _loc1_.text = "玩法说明：每个挑战者的属性将被锁定；三个副本共用挑战次数。 小提示：关卡内按E可以切换至快捷道具栏";
         _loc2_.text = ItemVoManager.getIns().getTipsContentById(130);
         this.addChild(_loc1_);
         this.addChild(_loc2_);
         this.addChild(numTxt);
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
         var _loc9_:int = 0;
         var _loc4_:McMoreButton = null;
         var _loc7_:ItemVo = null;
         vo1 = ItemVoManager.getIns().getActivityById(param1.id1);
         vo2 = ItemVoManager.getIns().getActivityById(param1.id2);
         vo3 = ItemVoManager.getIns().getActivityById(param1.id3);
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo1.dungeonId);
         var _loc6_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo2.dungeonId);
         var _loc5_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo3.dungeonId);
         var _loc3_:int = _loc2_.dailyCountMax - _loc2_.dailyCount - _loc6_.dailyCount - _loc5_.dailyCount;
         _loc3_ = _loc3_ <= 0 ? 0 : _loc3_;
         numTxt.text = "今日可挑战次数:" + _loc3_;
         if(_loc3_ == 0)
         {
            numTxt.appendText("（花费" + vo1.challengeAgainPointTicket + "点券可再次挑战）");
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
         super.dispose();
      }
   }
}

