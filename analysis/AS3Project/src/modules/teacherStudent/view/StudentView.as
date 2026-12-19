package modules.teacherStudent.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   
   public class StudentView extends BasicView implements IData
   {
      
      private var items:Vector.<Item> = new Vector.<Item>();
      
      private var itemNum:int = 9;
      
      private var numberBar:McNextPrevNumBar;
      
      private var page:int = 0;
      
      private var list:Array;
      
      private var numTxt:TextField;
      
      private var chushiView:ChushiView;
      
      public function StudentView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.moduleName = "teacherStudent";
         mainPanel = getMovieClip("wdtd_panel");
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < itemNum)
         {
            _loc1_ = new Item();
            _loc1_.x = 52 + int(_loc2_ % 3) * 278;
            _loc1_.y = 96 + int(_loc2_ / 3) * 136;
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         numTxt = createTextField(51,547,138,25,"left",18,16763904);
         chushiView = new ChushiView();
         chushiView.newAddEventListener("event-click",onClick);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         page = numberBar.getCurrentPaget() - 1;
         update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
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
         numTxt.text = "我的徒弟：" + list.length + "/9";
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function removeNumberBar() : void
      {
         if(numberBar)
         {
            numberBar.removeFromParent(true);
            numberBar = null;
         }
      }
      
      public function setData(param1:Object) : void
      {
         list = param1 as Array;
         removeNumberBar();
         var _loc2_:int = Math.ceil(list.length / itemNum);
         if(_loc2_ > 1)
         {
            numberBar = new McNextPrevNumBar();
            numberBar.newAddEventListener("change",onNumTabBarHandler);
            numberBar.setData(_loc2_);
            numberBar.createPageBar(440,540);
            this.addChild(numberBar);
         }
         else
         {
            update();
         }
      }
      
      public function openChushi(param1:Object) : void
      {
         this.addChild(chushiView);
         chushiView.setData(param1);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         chushiView.newRemoveEventListener("event-click",onClick);
         chushiView.removeFromParent(true);
         chushiView = null;
         _loc2_ = 0;
         while(_loc2_ < itemNum)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.vo.module.FriendVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.module.TeacherRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.IData;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.MenuManager;
import modules.utils.Unify;
import modules.utils.prop.PropMessage;
import org.moon.sun.McButton;

class Item extends BasicView implements IData
{
   
   private var devLocal_name:TextField;
   
   private var level:TextField;
   
   private var numDay:TextField;
   
   private var uid:Number;
   
   private var vo:FriendVo;
   
   private var head:MovieClip;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "teacherStudent";
      mainPanel = getMovieClip("wdtd_item");
      this.addChild(mainPanel);
      devLocal_name = createTextField(101,19,149,25,"left",16,16763904);
      level = createTextField(101,55,87,25,"left",16,0,false);
      numDay = createTextField(8,110,87,20,"left",14,16777215);
      getBtn("btn_close").addEventListener("click",onClick);
      getBtn("btn_cs").addEventListener("click",onClick);
      getBtn("btn_sl").addEventListener("click",onClick);
      var _loc1_:SimpleButton = getBtn("btn_sl");
      if(_loc1_.name == "btn_sl")
      {
         _loc1_.visible = CommonConfig.hasSocial == 1;
      }
      head = getMc("mc_head");
      head.buttonMode = true;
      head.addEventListener("click",onClickHead);
   }
   
   protected function onClickHead(param1:MouseEvent) : void
   {
      var _loc2_:Array = [11];
      if(CommonConfig.hasSocial == 1)
      {
         _loc2_.push(10);
      }
      MenuManager.getIns().commonMenu(head,MaterialManager.getIns().getClass("menu_button_text"),_loc2_);
      MenuManager.getIns().backFunction = menuBackFunction;
   }
   
   private function menuBackFunction(param1:String) : void
   {
      var _loc2_:int = int(param1);
      this.newDispatchEvent("event-click",{
         "type":5,
         "index":_loc2_,
         "vo":vo
      });
   }
   
   private function getMcButton(param1:int, param2:int, param3:String) : McButton
   {
      var _loc4_:McButton = createMcButton(null,null,"btn_mc");
      var _loc5_:TextField = createTextField(4,4,53,20,"center",14,16776960,true,0,param3);
      _loc4_.buttonmc.x = param1;
      _loc4_.buttonmc.y = param2;
      _loc4_.buttonmc.addChild(_loc5_);
      _loc4_.buttonmc.txt = _loc5_;
      this.addChild(_loc4_.buttonmc);
      return _loc4_;
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as FriendVo;
      uid = vo.uid;
      devLocal_name.text = vo.name;
      level.text = "等级:" + vo.level;
      numDay.text = "已拜师 " + vo.getDay() + "天";
      if(vo.status == 0)
      {
         getMc("mc_ycs").visible = false;
      }
      else
      {
         getBtn("btn_cs").visible = false;
         getMc("mc_ycs").visible = true;
      }
      getMc("mc_online").gotoAndStop(vo.online ? 1 : 2);
      head.gotoAndStop(Unify.getRoleFrame(vo.charID));
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      switch(_loc2_.name)
      {
         case "btn_close":
            this.newDispatchEvent("event-click",{
               "targetId":uid,
               "type":1
            });
            break;
         case "btn_cs":
            this.newDispatchEvent("event-click",{
               "targetId":uid,
               "type":2,
               "vo":vo,
               "name":vo.name
            });
            break;
         case "btn_sl":
            this.newDispatchEvent("event-click",{
               "targetId":uid,
               "type":3,
               "vo":vo
            });
      }
   }
   
   override public function dispose() : void
   {
      getBtn("btn_close").removeEventListener("click",onClick);
      getBtn("btn_cs").removeEventListener("click",onClick);
      getBtn("btn_sl").removeEventListener("click",onClick);
      vo = null;
      devLocal_name = null;
      level = null;
   }
}

class ChushiView extends BasicView implements IData
{
   
   private var uid:Number;
   
   private var vo:FriendVo;
   
   private var propMessage:PropMessage;
   
   private var propNum:int = 4;
   
   private var teacherId:int = 201;
   
   private var txt:TextField;
   
   private var txtReward:TextField;
   
   public function ChushiView()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "teacherStudent";
      mainPanel = getMovieClip("cs_panel");
      this.addChild(mainPanel);
      propMessage = createPropBodyMessage(322,361,propNum,propNum,20);
      getBtn("btn_sure").addEventListener("click",onClick);
      getBtn("btn_cancel").addEventListener("click",onClick);
      txt = CreateComponent.createTextMultiline(262,191,350,48,"none",18);
      this.addChild(txt);
      txtReward = CreateComponent.createTextMultiline(274,289,383,52,"none",18,16763904);
      this.addChild(txtReward);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:int = 0;
      var _loc5_:ItemVo = null;
      uid = param1.targetId;
      vo = param1.vo;
      var _loc7_:TeacherRewardVo = Unify.getObjByArray(ItemVoManager.getIns().teacherRewardVos,"id",teacherId) as TeacherRewardVo;
      var _loc2_:int = _loc7_.rewardId;
      var _loc4_:RewardVo = ItemVoManager.getIns().getRewardById(_loc2_);
      txt.text = "徒弟等级达到" + _loc7_.level + "级，战力达到" + _loc7_.powerMin + "，\n互为师徒关系" + _loc7_.teacherTime + "天。";
      txtReward.text = "你确定让" + param1.name + "出师吗？\n出师之后，你可获得以下奖励。";
      removePropBodyAll(propMessage);
      hidePropBody(propMessage);
      var _loc3_:int = 440;
      _loc6_ = 0;
      while(_loc6_ < _loc4_.itemIds.length)
      {
         _loc5_ = new ItemVo();
         _loc5_.setItemIdNum(_loc4_.itemIds[_loc6_],_loc4_.nums[_loc6_]);
         if(_loc6_ >= propNum)
         {
            throw new Error("出师的奖励表配置奖励超过" + propNum,"出师的奖励是" + teacherId);
         }
         propMessage.x = _loc3_ - _loc6_ * 35;
         propMessage.propBodys[_loc6_].visible = true;
         propMessage.propBodys[_loc6_].addPropByItemVo(_loc5_);
         _loc6_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      switch(_loc2_.name)
      {
         case "btn_cancel":
            this.removeFromParent();
            break;
         case "btn_sure":
            this.removeFromParent();
            this.newDispatchEvent("event-click",{
               "targetId":uid,
               "type":4,
               "giftId":teacherId
            });
      }
   }
}
