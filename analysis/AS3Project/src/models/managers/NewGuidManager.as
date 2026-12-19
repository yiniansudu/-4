package models.managers
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import com.game.utils.Singleton;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import devlocal.SessionStore;
   import flash.utils.setTimeout;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.container.layers.TopLayerMediator;
   
   public class NewGuidManager extends Singleton
   {
      
      public static var rid:String;
      
      public static var clientStore:Object;
      
      public static var isInTown:Boolean;
      
      public var config:Array = [{
         "id":1,
         "rect":[630,480,128,108],
         "des":"进第一关",
         "arrow":[694,480,0],
         "condition":"__condition1"
      },{
         "id":2,
         "rect":[298,499,71,92],
         "des":"通关第一关，点任务",
         "arrow":[333.5,499,0],
         "condition":"__condition2",
         "next":{
            "id":2,
            "rect":[517,472,141,50],
            "des":"点领奖",
            "arrow":[517,497,270],
            "evts":["evt_finish_task"],
            "next":{
               "id":2,
               "rect":[741,44,77,66],
               "arrow":[741,77,270],
               "des":"领完奖励，点关闭"
            }
         }
      },{
         "id":3,
         "rect":[154,499,71,92],
         "arrow":[189.5,499,0],
         "condition":"__condition3",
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
                  "next":{}
               }
            }
         }
      },{
         "id":4,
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
      }];
      
      private var currIndex:int = -1;
      
      private var display:Sprite = new Sprite();
      
      private var _arrow:MovieClip;
      
      public var curr:Object;
      
      public var _needGuid:Boolean;
      
      private var _started:Boolean;
      
      private var _oldSkillNum:int;
      
      private var ver:int;
      
      public var _guide:NewGuideV2;
      
      public function NewGuidManager()
      {
         super();
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.getViewComponent().addChild(this.display);
      }
      
      public static function getIns() : NewGuidManager
      {
         return Singleton.getIns(NewGuidManager);
      }
      
      private static function getNeedGuideShow() : Boolean
      {
         var _loc3_:String = UserModelManager.getIns().getCurretPlayerInfo()._id;
         var _loc1_:SessionStore = SessionStore.getLocal(_loc3_ + "need_guide");
         return Boolean(_loc1_.data.show);
      }
      
      private static function saveNeedGuideShow(param1:Boolean, param2:int) : void
      {
         var _loc4_:String = UserModelManager.getIns().getCurretPlayerInfo()._id;
         var _loc3_:SessionStore = SessionStore.getLocal(_loc4_ + "need_guide");
         try
         {
            _loc3_.data["show"] = param1;
            _loc3_.data["ver"] = param2;
            _loc3_.data["step"] = 1;
            _loc3_.flush();
         }
         catch(error:Error)
         {
         }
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
      
      public function get isDoing() : Boolean
      {
         if(isVer2)
         {
            return _guide.isDoing;
         }
         return false;
      }
      
      public function get showBottom() : Boolean
      {
         if(isVer2 && _guide)
         {
            return _guide.showBottom;
         }
         return true;
      }
      
      public function get isVer2() : Boolean
      {
         if(!UserModelManager.getIns().getCurretPlayerInfo())
         {
            return false;
         }
         var _loc1_:Boolean = UserModelManager.getIns().getCurretPlayerInfo().newGuideVer == 2;
         if(_loc1_ && !_guide)
         {
            _guide = new NewGuideV2();
         }
         return _loc1_;
      }
      
      public function show(param1:int) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         SimpleTextLog.getIns().log("==========NewGuidManager show,id=" + param1,"this.isVer2=" + this.isVer2);
         if(this.isVer2)
         {
            _guide.show(param1);
            return;
         }
         if(!this._needGuid || !this._started)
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
      }
      
      private function draw(param1:Object) : void
      {
         var _loc5_:int = 0;
         _loc5_ = 0;
         if(curr && curr.evts)
         {
            _loc5_ = 0;
            while(_loc5_ < curr.evts.length)
            {
               EventManager.off(curr.evts[_loc5_],this[curr.evts[_loc5_]]);
               _loc5_++;
            }
         }
         this.display.graphics.clear();
         this.display.graphics.beginFill(0,0);
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         this.display.graphics.drawRect(0,0,940,param1.rect[1]);
         _loc4_ = param1.rect[0] + param1.rect[2];
         _loc3_ = int(param1.rect[1]);
         this.display.graphics.drawRect(_loc4_,_loc3_,940 - _loc4_,param1.rect[3]);
         _loc4_ = 0;
         _loc3_ = param1.rect[1] + param1.rect[3];
         _loc2_ = 590 - _loc3_;
         if(_loc2_ < 0)
         {
            _loc2_ = 1;
         }
         this.display.graphics.drawRect(_loc4_,_loc3_,940,_loc2_);
         _loc4_ = 0;
         _loc3_ = int(param1.rect[1]);
         this.display.graphics.drawRect(_loc4_,_loc3_,param1.rect[0],param1.rect[3]);
         this.display.graphics.endFill();
         if(param1.evts)
         {
            _loc5_ = 0;
            while(_loc5_ < param1.evts.length)
            {
               EventManager.on(param1.evts[_loc5_],this[param1.evts[_loc5_]]);
               _loc5_++;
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
      
      public function remove(param1:int = -1) : void
      {
         var _loc2_:int = 0;
         if(this.isVer2)
         {
            _guide.remove(param1);
         }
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
         if(isVer2)
         {
            _guide.next(param1);
            return;
         }
         this.remove();
         if(!this._needGuid)
         {
            return;
         }
         if(curr && curr.next)
         {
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
            this.show(4);
         }
      }
      
      private function evt_finish_task(param1:Object) : void
      {
         SimpleTextLog.getIns().log("evt_finish_task",JSON.stringify(param1));
         if(param1 && param1.taskId == 1)
         {
            this.next();
         }
      }
      
      public function getContinue() : Boolean
      {
         if(NewGuidManager.getNeedGuideShow() && __condition1() && UserModelManager.getIns().playerUserVo1.level < 4)
         {
            _needGuid = true;
            return true;
         }
         return false;
      }
      
      public function getContinue2() : Boolean
      {
         if(isVer2)
         {
            return false;
         }
         if(NewGuidManager.getNeedGuideShow() && __condition2() && UserModelManager.getIns().playerUserVo1.level < 4)
         {
            _needGuid = true;
            return true;
         }
         this.remove();
         return false;
      }
      
      private function __condition1() : Boolean
      {
         if(LevelModelManager.getIns().getLevelByID(1).passNum == 0)
         {
            return true;
         }
         return false;
      }
      
      private function __condition2() : Boolean
      {
         if(!UserModelManager.getIns().getCurretPlayerInfo().taskListVo)
         {
            return false;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos)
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
      
      private function __condition3() : Boolean
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo && UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos[0].taskId == 1)
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos[0].taskState != 2)
               {
                  return false;
               }
            }
         }
         if(UserModelManager.getIns().playerUserVo1.level >= 4)
         {
            return false;
         }
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         var _loc1_:int = 0;
         if(_loc2_.fightSkills)
         {
            _loc1_ = int(_loc2_.fightSkills.length);
         }
         SimpleTextLog.getIns().log("学习的技能个数=",_loc1_);
         return _loc1_ == 0;
      }
      
      private function __condition4() : Boolean
      {
         if(UserModelManager.getIns().playerUserVo1.level >= 4)
         {
            return false;
         }
         return true;
      }
      
      public function showGuideDialog() : void
      {
         var ca:Class;
         var dmc:MovieClip;
         var self:NewGuidManager;
         if(isVer2 && !NewGuidManager.isInTown)
         {
            return;
         }
         ca = AssetManager.getIns().getClass("town1","new_guide_dialog");
         dmc = new ca();
         this.display.addChild(dmc);
         dmc.x = 940 / 2;
         dmc.y = 590 / 2;
         self = this;
         dmc["s1"].addEventListener("click",function(param1:*):void
         {
            var e:* = param1;
            dmc["s1"].gotoAndStop(2);
            dmc["s1"].mouseEnabled = false;
            setTimeout(function():void
            {
               self.display.removeChildren();
               self._needGuid = true;
               NewGuidManager.saveNeedGuideShow(true,self.ver);
               if(isVer2)
               {
                  if(!self._guide)
                  {
                     self._guide = new NewGuideV2();
                  }
                  self._guide.finish(0);
               }
               NewGuidManager.getIns().show(1);
            },100,1);
         });
         dmc["s2"].addEventListener("click",function(param1:*):void
         {
            dmc["s2"].gotoAndStop(2);
            self.display.removeChildren();
            self._needGuid = false;
            NewGuidManager.saveNeedGuideShow(false,0);
            if(isVer2)
            {
               if(!self._guide)
               {
                  self._guide = new NewGuideV2();
               }
               self._guide.finish(-2);
            }
         });
         this.ver = 2;
      }
      
      public function clear() : void
      {
         var _loc1_:int = 0;
         if(isVer2)
         {
            _guide.clear();
            return;
         }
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
      }
      
      public function start() : void
      {
         _started = true;
         _oldSkillNum = 0;
         if(isVer2)
         {
            _guide.start();
         }
      }
      
      public function enter() : void
      {
         if(isVer2 && _guide)
         {
            _guide.enter();
         }
      }
      
      public function finish(param1:int) : void
      {
         if(isVer2 && _guide)
         {
            _guide.finish(param1);
         }
      }
      
      public function getCurr() : Object
      {
         if(isVer2 && _guide)
         {
            return _guide.curr;
         }
         return null;
      }
      
      public function enterByHandTask() : void
      {
         _guide.enterByHandTask();
      }
      
      public function getIsComplete() : Boolean
      {
         if(isVer2 && getCurr() && getCurr().id > 6)
         {
            return false;
         }
         return true;
      }
   }
}

