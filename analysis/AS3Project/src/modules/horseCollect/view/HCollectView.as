package modules.horseCollect.view
{
   import com.ywxgame.models.manager.HorseCollectManager;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HCollectView extends BasicView
   {
      
      protected var items:Array = [];
      
      public var index:int;
      
      private var txtNum:TextField;
      
      public function HCollectView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PetItem = null;
         mainPanel = addMovieClip("collect_panel");
         super.render();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new PetItem(this.getMc("item" + _loc2_));
            _loc1_.index = _loc2_;
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.visible = false;
            items.push(_loc1_);
            _loc2_++;
         }
         txtNum = this.createTextField(256,464,460,23,"center",16,0,false);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      public function addPet() : void
      {
         var _loc1_:PetItem = items[index];
         _loc1_.addPet();
      }
      
      public function addProp() : void
      {
         var _loc1_:PetItem = items[index];
         _loc1_.addProp();
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc3_:PetItem = null;
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = items[_loc4_];
            _loc3_.visible = true;
            _loc3_.update();
            _loc4_++;
         }
         var _loc1_:int = HorseCollectManager.getIns().helpVo.dayMax;
         var _loc2_:int = HorseCollectManager.getIns().everyNumber;
         txtNum.text = Unify.tip(312,[_loc1_,_loc2_]);
      }
   }
}

import com.ywxgame.models.manager.HorseCollectManager;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import modules.utils.time.TimeFactory;
import org.moon.event.MoonEvent;
import viewers.entitys.man.PetDisplay;

class PetItem extends BasicView
{
   
   protected var propMessage:PropMessage;
   
   protected var txtLevel:TextField;
   
   protected var txtTime:TextField;
   
   protected var txtTip:TextField;
   
   private var roleDisplay:PetDisplay;
   
   private var container:MovieClip;
   
   private var serverData:Object;
   
   private var timeKey:String;
   
   public var index:int = 0;
   
   public function PetItem(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      propMessage = this.createPropBodyMessage(79,219);
      this.addNode(propMessage,0);
      txtTime = this.createTextField(76,175,64,23,"center",16,0,false);
      txtTip = this.createTextField(50,196,116,23,"center",16);
      txtLevel = this.createTextField(85,148,42,23,"center",16);
      this.addNode(txtTime);
      this.addNode(txtTip);
      this.addNode(txtLevel);
      container = this.getMc("container");
      this.getBtn("btn_remove_cd").y = this.getBtn("btn_get").y;
      this.addSimpleBtnEvent();
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:String = param1.target.name;
      this.newDispatchEvent("event-click",index,_loc2_);
   }
   
   private function removeRoleDisplay() : void
   {
      if(roleDisplay)
      {
         container.removeChildren();
         roleDisplay.display.removeEventListener("click",onClick);
         roleDisplay.destory();
         roleDisplay = null;
      }
   }
   
   private function createRoleDisplay(param1:Object) : void
   {
      var _loc2_:int = int(param1.id);
      txtLevel.text = "Lv." + param1.level;
      removeRoleDisplay();
      roleDisplay = new PetDisplay();
      roleDisplay.showRoleId(_loc2_,null);
      var _loc3_:DisplayObject = roleDisplay.display;
      _loc3_.scaleX = _loc3_.scaleY = 0.8;
      container.addChild(_loc3_);
      Unify.setMouseEnabled(_loc3_);
      _loc3_.addEventListener("click",onClick);
      this.hide("btn_add_pet");
   }
   
   protected function createProp(param1:Object) : void
   {
      this.addPropOnlyOne(propMessage,param1.id,param1.collectNum);
      this.hide("btn_add_prop");
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(canChange)
      {
         this.newDispatchEvent("event-click",index,"btn_add_pet");
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      super.onMousePropHandler(param1);
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "click")
      {
         if(canChange)
         {
            this.newDispatchEvent("event-click",index,"btn_add_prop");
         }
      }
   }
   
   public function update() : void
   {
      var _loc2_:Object = null;
      var _loc1_:Number = NaN;
      var _loc4_:Array = ["btn_remove_cd","btn_get","btn_get_doubble"];
      var _loc3_:Array = ["btn_add_pet","btn_add_prop","btn_start"];
      this.hides(_loc4_);
      this.shows(_loc3_);
      txtTime.text = "";
      txtLevel.text = "";
      txtTip.text = "选择一个材料进行采集";
      serverData = HorseCollectManager.getIns().getHorsePropServer(index);
      timeKey = "pcollect" + index;
      TimeFactory.getIns().removeTime(timeKey);
      this.removePropBodyAll(propMessage);
      this.removeRoleDisplay();
      if(serverData)
      {
         this.hides(_loc3_);
         txtTip.text = "采集结束可领取";
         this.shows(["btn_remove_cd","btn_get_doubble"]);
         _loc2_ = serverData.data;
         _loc1_ = Math.ceil((serverData.time - GameData.time) / 1000);
         this.createRoleDisplay(_loc2_.horse);
         this.createProp(_loc2_.prop);
         if(_loc1_ > 0)
         {
            TimeFactory.getIns().createDownTime(timeKey,_loc1_,onTime,true,3);
         }
         else
         {
            this.timeOver();
         }
         HorseCollectManager.getIns().addIndex(index);
         HorseCollectManager.getIns().addhorse(index,_loc2_.horse);
         HorseCollectManager.getIns().addProp(index,_loc2_.prop);
      }
      else
      {
         addPet();
         addProp();
      }
   }
   
   public function onTime(param1:Object) : void
   {
      if(param1.value > 0)
      {
         txtTime.text = param1.show;
         serverData.cdTime = param1.value;
      }
      else
      {
         txtTime.text = "";
         this.timeOver();
      }
   }
   
   private function timeOver() : void
   {
      this.hide("btn_remove_cd");
      this.show("btn_get");
   }
   
   public function get canChange() : Boolean
   {
      return this.getBtn("btn_start").visible;
   }
   
   public function addPet() : void
   {
      var _loc1_:Object = HorseCollectManager.getIns().getHorseProp(index);
      if(_loc1_)
      {
         this.createRoleDisplay(_loc1_.horse);
      }
   }
   
   public function addProp() : void
   {
      var _loc1_:Object = HorseCollectManager.getIns().getHorseProp(index);
      if(_loc1_)
      {
         this.createProp(_loc1_.prop);
      }
   }
   
   override public function set visible(param1:Boolean) : void
   {
      super.visible = param1;
      mainPanel.visible = param1;
   }
   
   override public function dispose() : void
   {
      TimeFactory.getIns().removeTime(timeKey);
      removeRoleDisplay();
      super.dispose();
   }
}
