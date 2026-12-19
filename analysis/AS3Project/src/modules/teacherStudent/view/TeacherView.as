package modules.teacherStudent.view
{
   import flash.display.MovieClip;
   import models.vo.module.FriendVo;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import org.moon.event.MoonEvent;
   
   public class TeacherView extends BasicView implements IData
   {
      
      private var myTeacher:MyTeacher;
      
      private var findTeacher:FindTeacher;
      
      private var current:BasicView;
      
      public function TeacherView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         myTeacher = new MyTeacher();
         findTeacher = new FindTeacher();
         myTeacher.newAddEventListener("change",onChange);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",param1.data);
      }
      
      public function setTeacher(param1:Boolean) : void
      {
         this.removeChildAll();
         if(param1 == true)
         {
            current = myTeacher;
         }
         else
         {
            current = findTeacher;
         }
         this.addChild(current);
      }
      
      public function get curMainPanel() : MovieClip
      {
         return current.getMainPanel();
      }
      
      public function setData(param1:Object) : void
      {
         IData(current).setData(param1);
      }
      
      public function get note() : String
      {
         return findTeacher.note;
      }
      
      public function get removeUid() : Number
      {
         return myTeacher.uid;
      }
      
      public function get addUid() : Number
      {
         return findTeacher.uid;
      }
      
      public function get downTime() : int
      {
         return findTeacher.downTime;
      }
      
      public function get teacherVo() : FriendVo
      {
         return myTeacher.teacherVo;
      }
      
      public function showBody(param1:Object) : void
      {
         myTeacher.showBody(param1);
      }
      
      public function setBrotherData(param1:*) : void
      {
         myTeacher.setBrotherData(param1);
      }
      
      public function setTime() : void
      {
         findTeacher.setTime();
      }
      
      public function updateBsNum() : void
      {
         findTeacher.updateBsNum();
      }
      
      override public function dispose() : void
      {
         myTeacher.newRemoveEventListener("change",onChange);
         myTeacher.removeFromParent(true);
         findTeacher.removeFromParent(true);
         findTeacher = null;
         myTeacher = null;
         super.dispose();
      }
   }
}

import flash.events.FocusEvent;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.managers.RecordNewManager;
import models.vo.UserVO;
import models.vo.module.AccountInfoVo;
import models.vo.module.FriendVo;
import modules.basic.BasicView;
import modules.basic.IData;
import modules.teacherStudent.model.TSRequestProxy;
import modules.utils.CreateComponent;
import modules.utils.CreateUserData;
import modules.utils.MaterialManager;
import modules.utils.MenuManager;
import modules.utils.NumberCom;
import modules.utils.Unify;
import modules.utils.time.TimeText;
import org.moon.event.MoonEvent;
import org.moon.sun.McNextPrevNumBar;
import viewers.entitys.man.RoleDisplay;

class MyTeacher extends BasicView implements IData
{
   
   private var devLocal_name:TextField;
   
   private var power:TextField;
   
   private var union:TextField;
   
   private var day:TextField;
   
   private var _uid:Number;
   
   private var _teacherVo:FriendVo;
   
   private var level:NumberCom = new NumberCom();
   
   private var roleDisplay:RoleDisplay;
   
   private var items:Vector.<BrotherItem> = new Vector.<BrotherItem>();
   
   private var itemNum:int = 8;
   
   private var numberBar:McNextPrevNumBar;
   
   private var page:int = 0;
   
   private var list:Array;
   
   public function MyTeacher()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "teacherStudent";
      mainPanel = getMovieClip("wdsf_panel");
      this.addChild(mainPanel);
      devLocal_name = createTextField(86,300,190,25,"center",18,16763904);
      power = createTextField(86,327,190,25,"center",18,16737792);
      union = createTextField(86,352,190,25,"center",18);
      day = createTextField(86,378,190,25,"center",18);
      level.setTextures(getClass("numLevel"));
      level.isCenter = true;
      this.addChild(level);
      level.x = 99;
      level.y = 118;
      createItem();
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:AccountInfoVo = param1 as AccountInfoVo;
      _teacherVo = _loc2_.teacherVo;
      devLocal_name.text = _teacherVo.name;
      union.text = "徒弟个数：" + _teacherVo.prenticeCnt;
      day.text = "已拜师:" + _teacherVo.getDay() + "天";
      getMc("mc_online").gotoAndStop(_teacherVo.online ? 1 : 2);
      level.number = _teacherVo.level;
      _uid = _teacherVo.uid;
   }
   
   private function createRoleDisplay(param1:UserVO, param2:int, param3:int) : void
   {
      roleDisplay = new RoleDisplay();
      roleDisplay.showRoleId(param1.charID,param1);
      roleDisplay.display.x = param2;
      roleDisplay.display.y = param3;
      addChild(roleDisplay.display);
   }
   
   public function get uid() : Number
   {
      return _uid;
   }
   
   public function get teacherVo() : FriendVo
   {
      return _teacherVo;
   }
   
   public function showBody(param1:Object) : void
   {
      var _loc2_:Number = NaN;
      var _loc3_:int = 0;
      var _loc4_:UserVO = CreateUserData.getUserVo(param1);
      createRoleDisplay(_loc4_,170,270);
      var _loc5_:Object = RecordNewManager.getIns().accountInfoVo;
      if(_loc5_ && _loc5_.teacherVo)
      {
         _loc2_ = RecordNewManager.getIns().accountInfoVo.teacherVo.uid;
         _loc3_ = TSRequestProxy.getTeacherAtkPoint(_loc2_);
         power.text = "战斗力:" + _loc3_;
      }
   }
   
   private function createItem() : void
   {
      var _loc2_:int = 0;
      var _loc1_:BrotherItem = null;
      _loc2_ = 0;
      while(_loc2_ < itemNum)
      {
         _loc1_ = new BrotherItem();
         _loc1_.x = 348 + int(_loc2_ % 4) * 127;
         _loc1_.y = 118 + int(_loc2_ / 4) * 148;
         _loc1_.newAddEventListener("change",onClick);
         items.push(_loc1_);
         _loc1_.visible = false;
         this.addChild(_loc1_);
         _loc2_++;
      }
   }
   
   private function removeNumberBar() : void
   {
      if(numberBar)
      {
         numberBar.newRemoveEventListener("change",onNumTabBarHandler);
         numberBar.removeFromParent(true);
         numberBar = null;
      }
   }
   
   public function setBrotherData(param1:Array) : void
   {
      list = param1 as Array;
      removeNumberBar();
      var _loc2_:int = Math.ceil(list.length / itemNum);
      if(_loc2_ > 1)
      {
         numberBar = new McNextPrevNumBar();
         numberBar.newAddEventListener("change",onNumTabBarHandler);
         numberBar.setData(_loc2_);
         numberBar.createPageBar(600,414);
         this.addChild(numberBar);
      }
      else
      {
         update();
      }
   }
   
   override protected function onNumTabBarHandler(param1:MoonEvent) : void
   {
      page = numberBar.getCurrentPaget() - 1;
      update();
   }
   
   public function update() : void
   {
      var _loc3_:int = 0;
      var _loc2_:BrotherItem = null;
      var _loc1_:Array = Unify.getPartArray(page,itemNum,list);
      _loc3_ = 0;
      while(_loc3_ < itemNum)
      {
         _loc2_ = items[_loc3_];
         _loc2_.visible = false;
         _loc3_++;
      }
      _loc3_ = 0;
      while(_loc3_ < _loc1_.length)
      {
         _loc2_ = items[_loc3_];
         _loc2_.visible = true;
         _loc2_.setData(_loc1_[_loc3_]);
         _loc3_++;
      }
   }
   
   private function onClick(param1:MoonEvent) : void
   {
      this.newDispatchEvent("change",param1.data);
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc1_:BrotherItem = null;
      removeNumberBar();
      _loc2_ = 0;
      while(_loc2_ < itemNum)
      {
         _loc1_ = items[_loc2_];
         _loc1_.newRemoveEventListener("change",onClick);
         _loc1_.removeFromParent(true);
         _loc1_ = null;
         _loc2_++;
      }
      items.length = 0;
      items = null;
   }
}

class FindTeacher extends BasicView implements IData
{
   
   private var _noteTxt:TextField;
   
   private var _uidTxt:TextField;
   
   private var _bstjTxt:TextField;
   
   private var _bsNumTxt:TextField;
   
   private var _timeTxt:TextField;
   
   private var timeText:TimeText;
   
   private var vo:AccountInfoVo;
   
   public function FindTeacher()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "teacherStudent";
      mainPanel = getMovieClip("wybs_panel");
      this.addChild(mainPanel);
      _noteTxt = CreateComponent.createInputTextField(159,334,419,25,"left",18,10053171,false);
      _uidTxt = CreateComponent.createInputTextField(159,489,280,25,"left",18,10053171,false);
      _bstjTxt = createTextField(155,248,569,25,"left",18,16763904);
      _bsNumTxt = createTextField(54,552,205,25,"left",18,16763904);
      _timeTxt = createTextField(464,490,82,25,"center",18,16776960,true,0,"拜师");
      _noteTxt.maxChars = 20;
      _uidTxt.maxChars = 20;
      _uidTxt.restrict = "0-9";
      this.addChild(_noteTxt);
      this.addChild(_uidTxt);
      _noteTxt.text = "输入拜师宣言【最多20个字】";
      _uidTxt.text = "输入玩家UID";
      _noteTxt.addEventListener("focusIn",onTextIn);
      _uidTxt.addEventListener("focusIn",onTextIn);
      _noteTxt.addEventListener("focusOut",onTextOut);
      _uidTxt.addEventListener("focusOut",onTextOut);
      timeText = new TimeText("FindTeacher",_timeTxt,60,"拜师");
      checkTime();
   }
   
   protected function onTextIn(param1:FocusEvent) : void
   {
      var _loc2_:TextField = param1.currentTarget as TextField;
      _loc2_.alpha = 1;
      setText(_loc2_,_noteTxt,"输入拜师宣言【最多20个字】","focusIn");
      setText(_loc2_,_uidTxt,"输入玩家UID","focusIn");
   }
   
   protected function onTextOut(param1:FocusEvent) : void
   {
      var _loc2_:TextField = param1.currentTarget as TextField;
      setText(_loc2_,_noteTxt,"输入拜师宣言【最多20个字】","focusOut");
      setText(_loc2_,_uidTxt,"输入玩家UID","focusOut");
   }
   
   private function setText(param1:TextField, param2:TextField, param3:String, param4:String) : void
   {
      if(param4 == "focusIn")
      {
         if(param1 == param2)
         {
            if(param1.text == param3)
            {
               param1.text = "";
            }
         }
      }
      else if(param1 == param2)
      {
         if(param1.text == "")
         {
            param1.text = param3;
         }
      }
   }
   
   public function get note() : String
   {
      return _noteTxt.text;
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as AccountInfoVo;
      if(vo.prenticeDesc != null)
      {
         _noteTxt.text = vo.prenticeDesc;
      }
      _bstjTxt.text = "你所有存档中最高的角色等级为" + vo.level + "，师父须高于或等于该等级";
      updateBsNum();
   }
   
   public function updateBsNum() : void
   {
      _bsNumTxt.text = "今日剩余拜师次数：" + (int(10 - vo.apprenticeCnt));
   }
   
   public function get uid() : Number
   {
      return Number(_uidTxt.text);
   }
   
   public function get downTime() : int
   {
      return timeText.downTime;
   }
   
   private function checkTime() : void
   {
      timeText.checkTime();
   }
   
   public function setTime() : void
   {
      timeText.setTime();
   }
   
   override public function dispose() : void
   {
      _noteTxt.removeEventListener("focusIn",onTextIn);
      _uidTxt.removeEventListener("focusIn",onTextIn);
      _noteTxt.removeEventListener("focusOut",onTextOut);
      _uidTxt.removeEventListener("focusOut",onTextOut);
      _noteTxt = null;
      _uidTxt = null;
   }
}

class BrotherItem extends BasicView implements IData
{
   
   private var brother:TextField;
   
   private var devLocal_name:TextField;
   
   private var uid:Number;
   
   private var vo:FriendVo;
   
   public function BrotherItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "teacherStudent";
      mainPanel = getMovieClip("brother_item");
      this.addChild(mainPanel);
      brother = createTextField(41,92,40,25,"left",16,16777215);
      devLocal_name = createTextField(0,119,114,25,"center",16,16776960);
      this.buttonMode = true;
      this.addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Array = [11];
      if(CommonConfig.hasSocial == 1)
      {
         _loc2_.push(10);
      }
      MenuManager.getIns().commonMenu(this,MaterialManager.getIns().getClass("menu_button_text"),_loc2_);
      MenuManager.getIns().backFunction = menuBackFunction;
   }
   
   private function menuBackFunction(param1:String) : void
   {
      var _loc2_:int = int(param1);
      this.newDispatchEvent("change",{
         "type":_loc2_,
         "vo":vo
      });
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as FriendVo;
      uid = vo.uid;
      devLocal_name.text = Unify.getSimpleString(vo.name,5);
      brother.text = vo.type == 4 ? "师兄" : "师弟";
      getMc("mc_online").gotoAndStop(vo.online ? 1 : 2);
      getMc("mc_head").gotoAndStop(Unify.getRoleFrame(vo.charID));
   }
   
   override public function dispose() : void
   {
      this.removeEventListener("click",onClick);
      vo = null;
      devLocal_name = null;
      brother = null;
   }
}
