package models.managers
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.GameData;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import modules.systemset.model.SystemVo;
   import viewers.container.layers.TopLayerMediator;
   
   public class NewGuideV2
   {
      
      private var currIndex:int = -1;
      
      private var display:Sprite = new Sprite();
      
      private var _arrow:MovieClip;
      
      public var curr:Object;
      
      public var _needGuid:Boolean;
      
      private var passState:int = -1;
      
      private var _started:Boolean;
      
      private var _oldSkillNum:int;
      
      public var config:Array = [{
         "id":1,
         "rect":[109,11,56,59],
         "des":"开背包",
         "arrow":[132,76,180],
         "condition":"__condition1",
         "next":{
            "id":1,
            "rect":[506,128,64,64],
            "des":"穿武器",
            "arrow":[577,160,90],
            "next":{
               "id":1,
               "rect":[787,18,64,64],
               "des":"关闭",
               "arrow":[783,57,270]
            }
         }
      },{
         "id":2,
         "rect":[630,480,128,108],
         "des":"进第一关",
         "arrow":[694,480,0],
         "condition":"__condition2"
      },{
         "id":3,
         "rect":[298,499,71,92],
         "des":"通关第一关，点任务",
         "arrow":[333.5,499,0],
         "condition":"__condition3",
         "next":{
            "id":3,
            "rect":[517,472,141,50],
            "des":"点领奖",
            "arrow":[517,497,270],
            "evts":["evt_finish_task"],
            "next":{
               "id":3,
               "rect":[741,44,77,66],
               "arrow":[741,77,270],
               "des":"领完奖励，点关闭"
            }
         }
      },{
         "id":4,
         "rect":[868,193,64,64],
         "des":"七天登录",
         "arrow":[860,220,270],
         "condition":"__condition4",
         "next":{
            "id":4,
            "rect":[643,399,210,64],
            "des":"点领奖",
            "arrow":[640,430,270],
            "next":{
               "id":4,
               "rect":[812,96,64,64],
               "arrow":[805,129,270],
               "des":"领完奖励，点关闭"
            }
         }
      },{
         "id":5,
         "rect":[326,11,60,64],
         "des":"翅膀",
         "arrow":[360,84,180],
         "condition":"__condition5",
         "next":{
            "id":5,
            "rect":[363,499,101,41],
            "des":"点激活",
            "arrow":[475,518,90],
            "next":{
               "id":5,
               "rect":[259,499,101,41],
               "arrow":[307,493,0],
               "des":"点穿戴",
               "next":{
                  "id":5,
                  "rect":[731,46,64,64],
                  "arrow":[724,79,270],
                  "des":"点关闭"
               }
            }
         }
      },{
         "id":6,
         "rect":[109,11,56,59],
         "des":"开背包",
         "arrow":[132,76,180],
         "condition":"__condition6",
         "next":{
            "id":61,
            "rect":[588,88,72,35],
            "des":"道具",
            "arrow":[624,88,0],
            "next":{
               "id":62,
               "rect":[787,18,64,64],
               "des":"点灵魂",
               "arrow":[783,57,0],
               "next":{
                  "id":63,
                  "rect":[787,19,64,64],
                  "arrow":[783,57,270],
                  "des":"点关闭"
               }
            }
         }
      },{
         "id":7,
         "rect":[154,499,71,92],
         "arrow":[189.5,499,0],
         "condition":"__condition7",
         "des":"点技能",
         "next":{
            "id":3,
            "rect":[836,159,90,50],
            "evts":["evt_learn_skill"],
            "arrow":[881,159,0],
            "des":"点技能1学习",
            "next":{
               "id":3,
               "rect":[836,235,90,50],
               "evts":["evt_learn_skill"],
               "arrow":[881,235,0],
               "des":"点技能2学习",
               "next":{
                  "id":3,
                  "rect":[836,314,90,50],
                  "evts":["evt_learn_skill"],
                  "arrow":[881,314,0],
                  "des":"点技能3学习",
                  "next":{
                     "id":8,
                     "rect":[361,45,119,49],
                     "arrow":[361,69.5,270],
                     "condition":"__condition4",
                     "des":"点被动技能",
                     "next":{
                        "id":4,
                        "rect":[796,141,104,392],
                        "arrow":[848,141,1],
                        "des":"点热血学习",
                        "next":{
                           "id":100,
                           "rect":[862,2,77,66],
                           "arrow":[862,35,270],
                           "des":"点被动技能关闭"
                        }
                     }
                  }
               }
            }
         }
      }];
      
      private var _data:SystemVo;
      
      private var _isDoing:Boolean;
      
      public function NewGuideV2()
      {
         super();
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.getViewComponent().addChild(this.display);
         _started = true;
      }
      
      public function get isDoing() : Boolean
      {
         _isDoing = getGuideStep() < 7;
         if(!_isDoing)
         {
            _isDoing = __condition7();
         }
         return _isDoing;
      }
      
      public function show(param1:int) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         SimpleTextLog.getIns().log("==========NewGuideV2 show,id=" + param1);
         if(!this._started)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < this.config.length)
         {
            if(this.config[_loc3_].id == param1)
            {
               _loc2_ = this.config[_loc3_];
               break;
            }
            _loc3_++;
         }
         if(!_loc2_)
         {
            return;
         }
         if(!this[_loc2_.condition]())
         {
            return;
         }
         draw(_loc2_);
         _started = true;
         this.saveGuideStep(param1);
      }
      
      private function draw(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc2_:Vector.<ItemVo> = undefined;
         var _loc3_:int = 0;
         _loc7_ = 0;
         if(curr && curr.evts)
         {
            _loc7_ = 0;
            while(_loc7_ < curr.evts.length)
            {
               EventManager.off(curr.evts[_loc7_],this[curr.evts[_loc7_]]);
               _loc7_++;
            }
         }
         if(param1.id == 62)
         {
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos;
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(_loc2_[_loc3_].id == 198000001)
               {
               }
               _loc3_++;
            }
         }
         this.display.graphics.clear();
         this.display.graphics.beginFill(16711935,0);
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         this.display.graphics.drawRect(0,0,940,param1.rect[1]);
         _loc6_ = param1.rect[0] + param1.rect[2];
         _loc5_ = int(param1.rect[1]);
         this.display.graphics.drawRect(_loc6_,_loc5_,940 - _loc6_,param1.rect[3]);
         _loc6_ = 0;
         _loc5_ = param1.rect[1] + param1.rect[3];
         _loc4_ = 590 - _loc5_;
         if(_loc4_ < 0)
         {
            _loc4_ = 1;
         }
         this.display.graphics.drawRect(_loc6_,_loc5_,940,_loc4_);
         _loc6_ = 0;
         _loc5_ = int(param1.rect[1]);
         this.display.graphics.drawRect(_loc6_,_loc5_,param1.rect[0],param1.rect[3]);
         this.display.graphics.endFill();
         if(param1.evts)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.evts.length)
            {
               EventManager.on(param1.evts[_loc7_],this[param1.evts[_loc7_]]);
               _loc7_++;
            }
         }
         if(param1.arrow)
         {
            this.display.addChild(this.getArrow());
            this._arrow.x = param1.arrow[0];
            this._arrow.y = param1.arrow[1];
            if(param1.arrow.length > 2)
            {
               this._arrow.rotation = param1.arrow[2];
            }
            else
            {
               this._arrow.rotation = 0;
            }
         }
         else if(this.display.contains(this._arrow))
         {
            this.display.removeChild(this._arrow);
         }
         this.curr = param1;
      }
      
      public function getArrow() : MovieClip
      {
         var _loc1_:Class = null;
         if(!_arrow)
         {
            _loc1_ = AssetManager.getIns().getClass("town1","newGuideArrow");
            _arrow = new _loc1_();
         }
         return _arrow;
      }
      
      public function remove(param1:int = -1) : void
      {
         var _loc2_:int = 0;
         if(curr && curr.evts)
         {
            _loc2_ = 0;
            while(_loc2_ < curr.evts.length)
            {
               EventManager.off(curr.evts[_loc2_],this[curr.evts[_loc2_]]);
               _loc2_++;
            }
         }
         this.display.graphics.clear();
         this.display.removeChildren();
      }
      
      public function next(param1:Object = null) : void
      {
         this.remove();
         if(!this._started)
         {
            return;
         }
         if(curr && curr.next)
         {
            if(param1)
            {
               if(param1.hasOwnProperty("x"))
               {
                  curr.next.rect[0] = param1.x;
                  curr.next.rect[1] = param1.y;
                  curr.next.arrow[0] = param1.x + 32;
                  curr.next.arrow[1] = param1.y;
               }
            }
            draw(curr.next);
         }
      }
      
      private function evt_learn_skill(param1:Object) : void
      {
         SimpleTextLog.getIns().log("evt_learn_skill",JSON.stringify(param1));
         _oldSkillNum = _oldSkillNum + 1;
         if(_oldSkillNum < 3)
         {
            this.next();
         }
         if(param1 && param1.learnNum <= 0 || _oldSkillNum == 3)
         {
            this.next();
            this.saveGuideStep(7);
         }
      }
      
      private function evt_finish_task(param1:Object) : void
      {
         SimpleTextLog.getIns().log("evt_finish_task",JSON.stringify(param1));
         if(param1 && param1.taskId == 1)
         {
            this.next();
            this.saveGuideStep(4);
         }
      }
      
      public function clear() : void
      {
         var _loc1_:int = 0;
         _started = false;
         _oldSkillNum = 0;
         if(curr && curr.evts)
         {
            _loc1_ = 0;
            while(_loc1_ < curr.evts.length)
            {
               EventManager.off(curr.evts[_loc1_],this[curr.evts[_loc1_]]);
               _loc1_++;
            }
         }
         _data = null;
         NewGuidManager.clientStore = null;
         passState = -1;
      }
      
      private function __condition1() : Boolean
      {
         var _loc1_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().p1.equipments.weapon;
         if(!_loc1_ && UserModelManager.getIns().getCurretPlayerInfo().equipsBag.itemVos.length > 0)
         {
            return true;
         }
         return false;
      }
      
      private function __condition2() : Boolean
      {
         if(LevelModelManager.getIns().getLevelByID(1).passNum == 0)
         {
            return true;
         }
         return false;
      }
      
      private function __condition3() : Boolean
      {
         if(!UserModelManager.getIns().getCurretPlayerInfo().taskListVo)
         {
            return false;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos && UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos.length > 0)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos[0].taskId == 1)
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos[0].taskState == 1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function __condition4() : Boolean
      {
         return JudgmentManager.loginGiftFrist;
      }
      
      private function __condition5() : Boolean
      {
         return true;
      }
      
      private function __condition6() : Boolean
      {
         return true;
      }
      
      private function __condition7() : Boolean
      {
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         var _loc1_:int = 0;
         if(_loc2_.fightSkills)
         {
            _loc1_ = int(_loc2_.fightSkills.length);
         }
         SimpleTextLog.getIns().log("学习的技能个数=",_loc1_);
         return _loc1_ == 0;
      }
      
      public function getContinue() : Boolean
      {
         if(__condition1() && UserModelManager.getIns().playerUserVo1.level < 4)
         {
            _needGuid = true;
            return true;
         }
         return false;
      }
      
      public function getContinue2() : Boolean
      {
         if(LevelModelManager.getIns().getLevelByID(1).passNum == 0)
         {
            return true;
         }
         return false;
      }
      
      public function start() : void
      {
         _started = true;
         _oldSkillNum = 0;
         var _loc1_:Boolean = true;
         if(LevelModelManager.getIns().getLevelByID(1002).passNum >= 1 || LevelModelManager.getIns().getLevelByID(1024).passNum >= 1 || LevelModelManager.getIns().getLevelByID(1039).passNum >= 1)
         {
            _loc1_ = false;
         }
         GameData.isNewPlayer = _loc1_;
      }
      
      private function startPass() : void
      {
         if(passState == -1)
         {
            passState = UserModelManager.getIns().getRootPlayInfo().isPassword;
            UserModelManager.getIns().getRootPlayInfo().isPassword = 3;
         }
      }
      
      private function endPass() : void
      {
         if(passState != -1)
         {
            UserModelManager.getIns().getRootPlayInfo().isPassword = passState;
         }
      }
      
      private function get data() : SystemVo
      {
         if(!_data)
         {
            _data = GameData.systemData.readSo();
         }
         return _data;
      }
      
      public function setDataNull() : void
      {
         _data = null;
      }
      
      private function getGuideStep() : int
      {
         return this.data.guideStep;
      }
      
      private function saveGuideStep(param1:int) : void
      {
         SimpleTextLog.getIns().log("saveGuideStep=",param1);
         _data = GameData.systemData.readSo();
         _data.guideStep = param1;
         GameData.systemData.writeSo(_data);
      }
      
      private function get need() : Boolean
      {
         return this.data.guideStep > -1;
      }
      
      public function get showBottom() : Boolean
      {
         if(this.getGuideStep() < 6)
         {
            if(getGuideStep() == 2)
            {
               return false;
            }
            if(__condition3())
            {
               return false;
            }
         }
         return true;
      }
      
      public function finish(param1:int) : void
      {
         saveGuideStep(param1 + 1);
      }
      
      public function enter() : void
      {
         var _loc2_:Boolean = false;
         var _loc1_:Vector.<ItemVo> = undefined;
         var _loc4_:int = 0;
         if(!_started)
         {
            return;
         }
         if(!NewGuidManager.clientStore)
         {
            return;
         }
         SimpleTextLog.getIns().log(" rid1=" + NewGuidManager.rid);
         SimpleTextLog.getIns().log("rid2=" + UserModelManager.getIns().getCurretPlayerInfo()._id);
         if(NewGuidManager.rid != UserModelManager.getIns().getCurretPlayerInfo()._id)
         {
            SimpleTextLog.getIns().log("存档数据未返回");
            return;
         }
         if(UserModelManager.getIns().playerUserVo1.level >= 20)
         {
            return;
         }
         if(!__condition7())
         {
            return;
         }
         var _loc3_:int = this.getGuideStep();
         SimpleTextLog.getIns().log("=========enter=step=",_loc3_);
         if(_loc3_ == 0)
         {
            NewGuidManager.getIns().showGuideDialog();
            return;
         }
         if(!need)
         {
            return;
         }
         if(!NewGuidManager.getIns().getIsComplete())
         {
            startPass();
         }
         if(_loc3_ < 7)
         {
            startPass();
         }
         else
         {
            endPass();
         }
         if(this.__condition1() && _loc3_ < 7)
         {
            show(1);
         }
         else if(this.__condition2() && _loc3_ < 7)
         {
            show(2);
         }
         else if(this.__condition3() && _loc3_ < 7)
         {
            show(3);
         }
         else if(_loc3_ == 4)
         {
            show(4);
         }
         else if(_loc3_ == 5)
         {
            show(5);
            _loc2_ = false;
            _loc1_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos;
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               if(_loc1_[_loc4_].id == 170100001)
               {
                  _loc2_ = true;
                  break;
               }
               _loc4_++;
            }
            if(!_loc2_)
            {
               finish(_loc3_);
               enter();
            }
         }
         else if(_loc3_ == 6)
         {
            show(6);
         }
         else if(_loc3_ == 7)
         {
            show(7);
         }
      }
      
      public function enterByHandTask() : void
      {
         if(this.getGuideStep() == 2)
         {
            this.enter();
         }
         else if(this.getGuideStep() == 3)
         {
            this.enter();
         }
      }
   }
}

