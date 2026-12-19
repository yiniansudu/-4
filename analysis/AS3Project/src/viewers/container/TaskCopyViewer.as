package viewers.container
{
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.task.TaskInfoVo;
   import modules.utils.MaterialManager;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabButton;
   import org.moon.utils.Scale9Image;
   import viewers.component.ViewerBasic;
   
   public class TaskCopyViewer extends ViewerBasic
   {
      
      private var container:Sprite;
      
      private var btnMc:McTabButton;
      
      private var top:Bitmap;
      
      private var center:Scale9Image;
      
      private var bottom:Bitmap;
      
      private var taskTexts:Vector.<TaskText>;
      
      private var scrollBar:ScrollBar;
      
      private var textContainer:Sprite;
      
      public function TaskCopyViewer()
      {
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         container = new Sprite();
         this.addChild(container);
         textContainer = new Sprite();
         this.addChild(textContainer);
         btnMc = new McTabButton();
         btnMc.buttonmc = MaterialManager.getIns().getMovieClip("task_copy_btn");
         btnMc.buttonmc.x = 164;
         btnMc.buttonmc.y = 7;
         btnMc.isButtonModel = true;
         btnMc.addEvent();
         btnMc.newAddEventListener("event-up",onClick);
         addChild(btnMc.buttonmc);
         top = MaterialManager.getIns().getBitmap("task_copy_top");
         center = MaterialManager.getIns().getScale9Image("task_copy_center");
         bottom = MaterialManager.getIns().getBitmap("task_copy_bottom");
         center.x = 6;
         center.y = 35;
         textContainer.x = 14;
         textContainer.y = 42;
         bottom.x = 4;
         bottom.y = center.y + center.height;
         container.addChild(top);
         container.addChild(center);
         container.addChild(bottom);
      }
      
      private function createScroll() : void
      {
         if(scrollBar)
         {
            return;
         }
         scrollBar = new ScrollBar();
         scrollBar.setSkin("scroll-up-over",getBitmap("scroll-up-over"));
         scrollBar.setSkin("scroll-up-down",getBitmap("scroll-up-down"));
         scrollBar.setSkin("scroll-up-up",getBitmap("scroll-up-up"));
         scrollBar.setSkin("scroll-body-over",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-body-down",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-body-up",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-bar-over",getScale9Image("scroll-bar-over"));
         scrollBar.setSkin("scroll-bar-down",getScale9Image("scroll-bar-down"));
         scrollBar.setSkin("scroll-bar-up",getScale9Image("scroll-bar-up"));
         scrollBar.setSkin("scroll-down-over",getBitmap("scroll-down-over"));
         scrollBar.setSkin("scroll-down-down",getBitmap("scroll-down-down"));
         scrollBar.setSkin("scroll-down-up",getBitmap("scroll-down-up"));
         scrollBar.setSize(200,133);
         scrollBar.x = 180;
         if(textContainer.y > 155)
         {
            scrollBar.offset = -20;
         }
         scrollBar.y = textContainer.y - 5;
         textContainer.y = 0;
         scrollBar.scrollTarget = textContainer;
         this.addChild(scrollBar);
      }
      
      public function getBitmap(param1:String) : Bitmap
      {
         var _loc3_:Class = AssetManager.getIns().getClass("material",param1);
         var _loc2_:BitmapData = new _loc3_();
         return new Bitmap(_loc2_);
      }
      
      private function getScale9Image(param1:String) : Scale9Image
      {
         return new Scale9Image(getBitmap(param1));
      }
      
      protected function isShow() : void
      {
         if(BattleModelManager.getIns().levelInfo)
         {
            this.visible = true;
            if(BattleModelManager.getIns().levelInfo.isNewPlayer)
            {
               this.visible = false;
            }
            else if(isHide)
            {
               this.visible = false;
            }
         }
      }
      
      private function get isHide() : Boolean
      {
         var _loc2_:Array = CommonConfig.hideTaskDungeonId.split(";");
         var _loc1_:String = String(BattleModelManager.getIns().levelInfo.id);
         if(_loc2_.indexOf(_loc1_) >= 0)
         {
            return true;
         }
         if(taskTexts && taskTexts.length == 0)
         {
            return true;
         }
         return false;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(btnMc.currentPage == 1)
         {
            container.visible = false;
            textContainer.visible = false;
            if(scrollBar)
            {
               scrollBar.visible = false;
            }
         }
         else
         {
            container.visible = true;
            textContainer.visible = true;
            if(scrollBar)
            {
               scrollBar.visible = true;
            }
         }
      }
      
      public function update() : void
      {
         var taskText:TaskText;
         var i:int;
         var taskInfoVos:Vector.<TaskInfoVo>;
         var player:Object;
         var taskInfoVo:TaskInfoVo;
         if(taskTexts)
         {
            for each(taskText in taskTexts)
            {
               taskText.removeFromParent(true);
               taskText = null;
            }
            taskTexts.length = 0;
            taskTexts = null;
         }
         taskTexts = new Vector.<TaskText>();
         i = 0;
         taskInfoVos = new Vector.<TaskInfoVo>();
         player = UserModelManager.getIns().getCurretPlayerInfo();
         if(player && player.taskListVo)
         {
            for each(taskInfoVo in player.taskListVo.taskInfoVos)
            {
               if(taskInfoVo.taskConfigVo)
               {
                  taskInfoVos.push(taskInfoVo);
               }
            }
            taskInfoVos.sort((function():*
            {
               var onSort:Function;
               return onSort = function(param1:TaskInfoVo, param2:TaskInfoVo):int
               {
                  var _loc3_:int = 0;
                  if(BattleModelManager.getIns().levelInfo)
                  {
                     _loc3_ = BattleModelManager.getIns().levelInfo.id;
                  }
                  if(_loc3_ == param1.taskConfigVo.targetId)
                  {
                     return -1;
                  }
                  return 1;
               };
            })());
            for each(taskInfoVo in taskInfoVos)
            {
               taskText = new TaskText();
               taskText.setData(taskInfoVo);
               taskText.y = textContainer.height;
               textContainer.addChild(taskText);
               taskTexts.push(taskText);
               i = i + 1;
            }
         }
         if(i > 3)
         {
            i = 3;
            createScroll();
         }
         center.height = i * 38;
         bottom.y = center.y + center.height;
         isShow();
      }
      
      public function passGame() : void
      {
         for each(var _loc1_:TaskText in taskTexts)
         {
            if(_loc1_.isMyTask)
            {
               _loc1_.passGame();
            }
         }
      }
      
      public function killMonster(param1:Object) : void
      {
         for each(var _loc2_:TaskText in taskTexts)
         {
            if(_loc2_.isMyTask)
            {
               _loc2_.killMonster(param1);
            }
         }
      }
   }
}

import flash.display.Bitmap;
import flash.text.TextField;
import models.managers.BattleModelManager;
import models.vo.DropVO;
import models.vo.task.TaskInfoVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.Unify;

class TaskText extends BasicView
{
   
   private var title:TextField;
   
   private var target:TextField;
   
   private var vo:TaskInfoVo;
   
   private var _isMyTask:Boolean;
   
   public function TaskText()
   {
      super();
      var _loc1_:Bitmap = MaterialManager.getIns().getBitmap("task_copy_icon");
      title = CreateComponent.createTextField(24,0,144,24,"left",16,16776960);
      target = CreateComponent.createTextField(24,20,144,24,"left",16);
      this.addChild(_loc1_);
      this.addChild(title);
      this.addChild(target);
   }
   
   public function setData(param1:TaskInfoVo) : void
   {
      var _loc3_:String = null;
      var _loc2_:String = null;
      var _loc5_:String = null;
      var _loc4_:String = null;
      this.vo = param1;
      if(!param1.taskConfigVo)
      {
         return;
      }
      if(param1.taskConfigVo.taskClass == 0)
      {
         _loc3_ = "[主]";
      }
      else if(param1.taskConfigVo.taskClass == 1)
      {
         _loc3_ = "[支]";
      }
      else if(param1.taskConfigVo.taskClass == 2)
      {
         _loc3_ = "[日]";
      }
      else if(param1.taskConfigVo.taskClass == 3)
      {
         _loc3_ = "[悬]";
      }
      else if(param1.taskConfigVo.taskClass == 4)
      {
         _loc3_ = "[悬]";
      }
      else
      {
         _loc3_ = "[造]";
      }
      _loc4_ = _loc3_ + param1.taskConfigVo.name;
      if(param1.taskState == 1)
      {
         if(target)
         {
            this.removeChild(target);
            target = null;
            target = CreateComponent.createTextField(24,20,144,24,"left",16,65280);
            this.addChild(target);
         }
         _loc5_ = "已完成";
      }
      else
      {
         _loc2_ = getTargetNumber(param1);
         if(param1.taskConfigVo.taskType == 3)
         {
            this.removeChild(target);
            target = CreateComponent.createTextMultiline(24,20,144,40,"left",16);
            this.addChild(target);
         }
         _loc5_ = _loc2_;
      }
      title.text = Unify.getSimpleString(_loc4_,8);
      target.htmlText = _loc5_;
      if(param1.taskConfigVo.taskType == 0 && copyId == param1.taskConfigVo.targetId)
      {
         _isMyTask = true;
      }
      else if(param1.taskConfigVo.taskType == 1 && copyId == param1.taskConfigVo.dungeonId)
      {
         _isMyTask = true;
      }
      else
      {
         this.alpha = 0.2;
      }
   }
   
   private function get copyId() : int
   {
      var _loc1_:int = 0;
      if(BattleModelManager.getIns().levelInfo)
      {
         _loc1_ = BattleModelManager.getIns().levelInfo.id;
      }
      return _loc1_;
   }
   
   private function getTargetNumber(param1:TaskInfoVo) : String
   {
      var _loc3_:Array = null;
      var _loc2_:String = param1.taskConfigVo.targetDescribe;
      var _loc4_:int = param1.taskConfigVo.taskType;
      if(param1.taskConfigVo.taskType == 0)
      {
         _loc2_ += "(" + param1.taskDataVo.dungeonCnt + "/" + param1.taskConfigVo.targetNum + ")";
      }
      else if(param1.taskConfigVo.taskType == 1)
      {
         _loc2_ += "(" + param1.taskDataVo.mobKilled + "/" + param1.taskConfigVo.targetNum + ")";
      }
      else if(param1.taskConfigVo.taskType == 2)
      {
         _loc2_ += "(" + param1.taskDataVo.collectedNum + "/" + param1.taskConfigVo.targetNum + ")";
      }
      else if(param1.taskConfigVo.taskType == 3)
      {
         _loc3_ = param1.taskDataVo.killListString.split("、");
         _loc2_ = _loc3_[0] + "<br>" + _loc3_[1];
      }
      else if(_loc4_ == 3 || _loc4_ == 8 || _loc4_ == 9 || _loc4_ == 10)
      {
         _loc2_ = param1.taskConfigVo.killListString;
      }
      return Unify.getSimpleString(_loc2_,8);
   }
   
   override public function dispose() : void
   {
      super.dispose();
      title = null;
      target = null;
   }
   
   public function get isMyTask() : Boolean
   {
      return _isMyTask;
   }
   
   public function passGame() : void
   {
      var _loc1_:String = "";
      if(vo.taskConfigVo.taskType == 0)
      {
         _loc1_ += "(" + vo.taskDataVo.dungeonCnt + "/" + vo.taskConfigVo.targetNum + ")";
         target.text = vo.taskConfigVo.targetDescribe + _loc1_;
      }
   }
   
   public function killMonster(param1:Object) : void
   {
      var _loc4_:Vector.<DropVO> = undefined;
      var _loc6_:int = 0;
      var _loc3_:DropVO = null;
      if(vo.taskConfigVo.taskType == 0)
      {
         return;
      }
      var _loc5_:int = int(vo.taskConfigVo.targetId);
      var _loc2_:String = "";
      if(vo.taskConfigVo.taskType == 1)
      {
         if(_loc5_ == param1.charID)
         {
            vo.taskDataVo.mobKilled++;
         }
         _loc2_ = "(" + vo.taskDataVo.mobKilled + "/" + vo.taskConfigVo.targetNum + ")";
      }
      else if(vo.taskConfigVo.taskType == 2)
      {
         _loc4_ = param1.drops;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc6_];
            if(_loc3_.getIsItem() || _loc3_.getIsEquip())
            {
               if(_loc5_ == _loc3_.id)
               {
                  vo.taskDataVo.collectedNum = _loc3_.num;
               }
            }
            _loc6_++;
         }
         _loc2_ = "(" + vo.taskDataVo.collectedNum + "/" + vo.taskConfigVo.targetNum + ")";
      }
      target.text = vo.taskConfigVo.targetDescribe + _loc2_;
   }
}
