package modules.everyDayActive.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LivenessRewardVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.everyDayActive.model.EveryDayProxy;
   import modules.everyDayActive.model.EveryDayVo;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class EveryDayRewardView extends BasicView implements IData
   {
      
      private var mcpro:McProgressBar;
      
      private var items:Vector.<Item> = new Vector.<Item>();
      
      private var reward1Txt:TextField;
      
      private var reward2Txt:TextField;
      
      private var propMessage:PropMessage;
      
      private var tipEvent:TipEvent;
      
      public function EveryDayRewardView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "everyDayActive";
         mainPanel = getMovieClip("reward_panel");
         this.addChild(mainPanel);
         tipEvent = new TipEvent(mainPanel);
         mcpro = getMcProgress(getMc("progress"));
         createItems();
      }
      
      private function createProp(param1:int, param2:int) : void
      {
         var _loc9_:int = 0;
         var _loc8_:LivenessRewardVo = null;
         var _loc5_:RewardVo = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:ItemVo = null;
         propMessage = createPropBodyMessage(326,482,2,2,128);
         var _loc4_:Array = [param1,param2];
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc8_ = Unify.getObjByArray(ItemVoManager.getIns().livenessRewardVos,"id",_loc4_[_loc9_]) as LivenessRewardVo;
            _loc5_ = ItemVoManager.getIns().getRewardById(_loc8_.rewardId);
            _loc7_ = int(_loc5_.itemIds[0]);
            _loc3_ = int(_loc5_.nums[0]);
            _loc6_ = new ItemVo();
            _loc6_.setItemIdNum(_loc7_,_loc3_);
            propMessage.propBodys[_loc9_].addPropByItemVo(_loc6_);
            _loc9_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function createText(param1:int, param2:int) : void
      {
         reward1Txt = createTextField(386,477,122,27,"left",18,16771255,true,0,param1 + "可领取");
         reward2Txt = createTextField(565,477,122,27,"left",18,16771255,true,0,param2 + "可领取");
      }
      
      private function createItems() : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc3_:Item = null;
         var _loc2_:Array = EveryDayProxy.ids;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc5_ + 1;
            _loc1_ = getMc("btn" + _loc4_);
            _loc3_ = new Item(_loc1_,_loc2_[_loc5_]);
            _loc3_.newAddEventListener("event-click",onClick);
            items.push(_loc3_);
            if(_loc4_ <= 5)
            {
               tipEvent.addDisplayEvent(_loc1_.name,212 + _loc5_);
            }
            _loc5_++;
         }
         createText(_loc2_[5],_loc2_[6]);
         createProp(_loc2_[5],_loc2_[6]);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:EveryDayVo = param1 as EveryDayVo;
         mcpro.progressmc.gotoAndStop(_loc4_.dayActivePoint);
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(_loc4_);
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.dispose();
            _loc2_++;
         }
         items.length = 0;
         items = null;
         tipEvent.dispose();
         tipEvent = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import models.vo.module.ItemVoManager;
import models.vo.module.LivenessRewardVo;
import modules.basic.BasicView;
import modules.basic.IData;
import modules.everyDayActive.model.EveryDayVo;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData
{
   
   private var mcBtn:McButton;
   
   private var id:int;
   
   private const weekMin:int = 300;
   
   public function Item(param1:MovieClip, param2:int)
   {
      super();
      this.moduleName = "everyDayActive";
      mainPanel = param1;
      this.id = param2;
      var _loc3_:LivenessRewardVo = Unify.getObjByArray(ItemVoManager.getIns().livenessRewardVos,"id",param2) as LivenessRewardVo;
      mcBtn = createMcButton(mainPanel.name,mainPanel.parent as MovieClip);
   }
   
   private function showEffect(param1:Boolean) : void
   {
      if(mcBtn.buttonmc.effect)
      {
         mcBtn.buttonmc.effect.visible = param1;
      }
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:MovieClip = null;
      var _loc3_:EveryDayVo = param1 as EveryDayVo;
      mcBtn.buttonIsEnabled(true);
      showEffect(false);
      if(_loc3_.dayActivePoint >= id)
      {
         if(_loc3_.dayRewardHistory && _loc3_.dayRewardHistory[id])
         {
            _loc2_ = getMovieClip("icon");
            _loc2_.y = 10;
            mcBtn.buttonmc.addChild(_loc2_);
            mcBtn.isButtonModel = true;
            mcBtn.buttonmc.useHandCursor = false;
            mcBtn.removeEvent();
         }
         else
         {
            mcBtn.removeEvent();
            mcBtn.addEvent();
            showEffect(true);
         }
      }
      else if(id > 300 && _loc3_.activePoint >= id)
      {
         if(_loc3_.weekRewardHistory && _loc3_.weekRewardHistory[id])
         {
            mcBtn.isButtonModel = false;
            mcBtn.removeEvent();
            mcBtn.buttonmc.gotoAndStop(4);
         }
         else
         {
            mcBtn.addEvent();
         }
      }
      else
      {
         mcBtn.buttonIsEnabled(false);
         mcBtn.isButtonModel = true;
         mcBtn.buttonmc.useHandCursor = false;
         mcBtn.removeEvent();
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:int = id < 300 ? 0 : 1;
      this.newDispatchEvent("event-click",{
         "id":id,
         "type":_loc2_
      });
   }
   
   override public function dispose() : void
   {
      mcBtn.newRemoveEventListener("event-down",onMoonHandler);
      mcBtn.dispose();
      mcBtn = null;
   }
}
