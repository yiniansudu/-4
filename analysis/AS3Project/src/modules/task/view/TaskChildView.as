package modules.task.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.module.TaskVo;
   import models.vo.players.ItemVo;
   import models.vo.task.TaskInfoVo;
   import modules.basic.BasicView;
   import modules.task.model.TaskModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class TaskChildView extends BasicView
   {
      
      private var taskVo:TaskVo;
      
      private var rewardVo:RewardVo;
      
      private var txtTitle:TextField;
      
      private var txtDescribe:TextField;
      
      private var txtSite:TextField;
      
      private var txtTarget:TextField;
      
      private var txtExp:TextField;
      
      private var txtSpirit:TextField;
      
      private var txtItem:TextField;
      
      private var btnGetReward:McButton;
      
      private var btnAccept:McButton;
      
      private var btnGoBattle:McButton;
      
      private var btnGiveUp:McButton;
      
      private var imageYlqjl:MovieClip;
      
      private var propMessage:PropMessage;
      
      private var taskInfoVo:TaskInfoVo;
      
      public function TaskChildView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "task";
         mainPanel = getMovieClip("child_panel");
         txtTitle = createText(101,12,153,26,"center",18,16777113,true,0);
         txtDescribe = createText(13,45,346,95,"none");
         txtSite = createText(64,153,291,22);
         txtTarget = createText(64,177,291,22);
         txtExp = createText(206,238,105,22);
         txtSpirit = createText(62,238,105,22);
         txtItem = createText(62,262,105,22);
         txtDescribe.multiline = true;
         txtDescribe.wordWrap = true;
         btnGetReward = createMcButton1("btn_getreward");
         btnAccept = createMcButton1("btn_accept");
         btnGoBattle = createMcButton1("btn_gobattle");
         btnGiveUp = createMcButton1("btn_giveup");
         imageYlqjl = mainPanel["image_ylqjl"];
         imageIsGray(imageYlqjl,true);
         imageYlqjl.visible = false;
         createPropMessage();
         removeData();
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
      
      private function createMcButton1(param1:String) : McButton
      {
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = mainPanel[param1];
         _loc2_.buttonmc.visible = false;
         _loc2_.buttonmc.x = 126;
         _loc2_.buttonmc.y = 337;
         _loc2_.addEvent();
         _loc2_.isButtonModel = true;
         _loc2_.newAddEventListener("event-up",onClick);
         return _loc2_;
      }
      
      private function createText(param1:int, param2:int, param3:int, param4:int, param5:String = "left", param6:int = 16, param7:int = 0, param8:Boolean = false, param9:uint = 0) : TextField
      {
         var _loc10_:TextField = CreateComponent.createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         mainPanel.addChild(_loc10_);
         return _loc10_;
      }
      
      private function createPropMessage() : void
      {
         var _loc1_:int = 0;
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),5,5,2);
         mainPanel.addChild(propMessage);
         propMessage.x = 64;
         propMessage.y = 268;
         _loc1_ = 0;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].addEvent();
            propMessage.propBodys[_loc1_].visible = false;
            propMessage.propBodys[_loc1_].newAddEventListener("mouseOver",onMouseHandler);
            _loc1_++;
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            if(_loc2_.prop)
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
            }
         }
      }
      
      public function removeData() : void
      {
         var _loc1_:int = 0;
         this.hide("doubleReward");
         txtTitle.text = "";
         txtDescribe.text = "";
         txtSite.text = "";
         txtTarget.text = "";
         txtExp.text = "";
         txtSpirit.text = "";
         txtItem.text = "";
         _loc1_ = 0;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].visible = false;
            _loc1_++;
         }
         btnGetReward.buttonmc.visible = false;
         btnGoBattle.buttonmc.visible = false;
         btnGiveUp.buttonmc.visible = false;
         btnAccept.buttonmc.visible = false;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:ItemVo = null;
         if(param1 == null)
         {
            removeData();
            return;
         }
         taskVo = param1 as TaskVo;
         taskInfoVo = TaskModelManager.getIns().getTaskInfoVoById(taskVo.id);
         txtTitle.htmlText = TextManager.size(taskVo.name,taskVo.name.length >= 10 ? 15 : 18);
         txtDescribe.text = taskVo.describe;
         var _loc4_:String = getTargetNumber(taskInfoVo,taskVo);
         txtTarget.htmlText = TextManager.size(_loc4_,_loc4_.length >= 20 ? 14 : 16);
         btnGetReward.buttonmc.visible = true;
         btnGoBattle.buttonmc.visible = true;
         btnGiveUp.buttonmc.visible = true;
         if(taskVo.taskClass == 0)
         {
            btnGiveUp.buttonmc.visible = false;
            btnGoBattle.buttonmc.x = 120;
         }
         else
         {
            btnGoBattle.buttonmc.x = 50;
            btnGiveUp.buttonmc.x = 200;
         }
         var _loc5_:int = int(taskVo["rewardId" + Unify.getRoleFrame(UserModelManager.getIns().getCurretPlayerInfo().p1.charID)]);
         rewardVo = ItemVoManager.getIns().getRewardById(_loc5_);
         txtExp.text = rewardVo.exp + "";
         txtSpirit.text = rewardVo.spirit + "";
         txtSite.text = taskVo.dungeonName;
         _loc6_ = 0;
         while(_loc6_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc6_].visible = false;
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < rewardVo.itemIds.length)
         {
            _loc2_ = propMessage.propBodys[_loc6_];
            _loc2_.visible = true;
            _loc3_ = new ItemVo();
            _loc3_.id = rewardVo.itemIds[_loc6_];
            _loc3_.count = rewardVo.nums[_loc6_];
            _loc2_.addPropByItemVo(_loc3_);
            _loc6_++;
         }
         txtItem.text = "";
         if(rewardVo.itemIds.length == 0)
         {
            txtItem.text = "无";
         }
         if(taskInfoVo)
         {
            if(taskInfoVo.taskState == 0)
            {
               btnAccept.buttonmc.visible = false;
               btnGetReward.buttonmc.visible = false;
            }
            else if(taskInfoVo.taskState == 1)
            {
               btnGoBattle.buttonmc.visible = false;
               btnGiveUp.buttonmc.visible = false;
            }
         }
         else
         {
            btnGetReward.buttonmc.visible = false;
            btnGoBattle.buttonmc.visible = false;
            btnGiveUp.buttonmc.visible = false;
            btnAccept.buttonmc.visible = true;
         }
         LocalHold.showMsg("if(TaskModelManager.getIns().isDoubleReward(taskVo.id)){this.show(`doubleReward`);}");
      }
      
      private function getTargetNumber(param1:TaskInfoVo, param2:TaskVo) : String
      {
         var _loc3_:String = param2.targetDescribe;
         if(param1 == null)
         {
            if(param2.taskType == 0)
            {
               _loc3_ += "(0/" + param2.targetNum + ")";
            }
            else if(param2.taskType == 1)
            {
               _loc3_ += "(0/" + param2.targetNum + ")";
            }
            else if(param2.taskType == 2)
            {
               _loc3_ += "(0/" + param2.targetNum + ")";
            }
            else if(param2.taskType == 3 || param2.taskType == 8 || param2.taskType == 9 || param2.taskType == 10)
            {
               _loc3_ = param2.killListString;
            }
         }
         else if(param1.taskConfigVo.taskType == 0)
         {
            _loc3_ += "(" + param1.taskDataVo.dungeonCnt + "/" + param1.taskConfigVo.targetNum + ")";
         }
         else if(param1.taskConfigVo.taskType == 1)
         {
            _loc3_ += "(" + param1.taskDataVo.mobKilled + "/" + param1.taskConfigVo.targetNum + ")";
         }
         else if(param1.taskConfigVo.taskType == 2)
         {
            _loc3_ += "(" + param1.taskDataVo.collectedNum + "/" + param1.taskConfigVo.targetNum + ")";
         }
         else if(param2.taskType == 3 || param2.taskType == 8 || param2.taskType == 9 || param2.taskType == 10)
         {
            _loc3_ = param1.taskDataVo.killListString;
         }
         return _loc3_;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         switch(_loc2_)
         {
            case btnAccept:
               this.newDispatchEvent("RECEIVE_TASK",taskVo);
               break;
            case btnGoBattle:
               this.newDispatchEvent("GO_BATTLE",taskVo);
               break;
            case btnGiveUp:
               this.newDispatchEvent("REMOVE_TASK",taskVo.id);
               break;
            case btnGetReward:
               this.newDispatchEvent("GET_REWARD",taskVo.id);
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc1_].removeEvent();
            propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
            _loc1_++;
         }
         propMessage.dispose();
         propMessage = null;
         btnGetReward.removeEvent();
         btnAccept.removeEvent();
         btnGoBattle.removeEvent();
         btnGiveUp.removeEvent();
         btnGetReward.dispose();
         btnAccept.dispose();
         btnGoBattle.dispose();
         btnGiveUp.dispose();
      }
   }
}

