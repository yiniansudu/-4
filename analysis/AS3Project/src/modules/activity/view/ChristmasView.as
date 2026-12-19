package modules.activity.view
{
   import flash.events.MouseEvent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ChristmasView extends EveryDayCopyView
   {
      
      private var tabBar:McTabBar;
      
      private var ids:Array = [];
      
      private var copyView:CopyView;
      
      private var giftView:GiftView;
      
      public function ChristmasView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("christmas_activity");
         this.addChild(mainPanel);
      }
      
      override protected function render() : void
      {
         copyView = new CopyView(mainPanel.copyView);
         giftView = new GiftView(mainPanel.giftView);
         copyView.newAddEventListener("GOTO_COPY",onSendMessage);
         giftView.newAddEventListener("change",onSendMessage);
         copyView.getBtn("btn_zctz").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("AGAIN_FIGHT",{
            "copyId":copyView.copyId,
            "YB":copyView.pointTicket
         });
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc2_:int = 0;
         for(var _loc3_:String in param1)
         {
            _loc2_ = int(param1[_loc3_]);
            ids.push(_loc2_);
         }
         ids.sort(16);
         tabBar = getMcTabBar(["btn_1","btn_2"],mainPanel);
         tabBar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         copyView.removeFromParent();
         giftView.removeFromParent();
         var _loc2_:int = tabBar.tabbarIndex;
         if(_loc2_ == 0)
         {
            this.addChild(copyView);
            copyView.setData(ids[_loc2_]);
         }
         else
         {
            this.addChild(giftView);
            giftView.setData(ids[_loc2_]);
         }
      }
      
      public function get tabBarIndex() : int
      {
         return tabBar.tabbarIndex;
      }
      
      public function updateTxt() : void
      {
         giftView.updateTxt();
      }
      
      override public function dispose() : void
      {
         if(copyView)
         {
            copyView.newRemoveEventListener("GOTO_COPY",onSendMessage);
            giftView.newRemoveEventListener("change",onSendMessage);
            giftView.newRemoveEventListener("change",onSendMessage);
            copyView.getBtn("btn_zdfb").removeEventListener("click",onClick);
            copyView.removeFromParent(true);
            giftView.removeFromParent(true);
            copyView = null;
            giftView = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.PropGiftVo;
import models.vo.module.TitleOpenVo;
import models.vo.players.ItemVo;
import modules.activity.view.EveryDayCopyView;
import modules.basic.BasicChangeView;
import modules.basic.BasicSprite;
import modules.title.model.TitleModelManager;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class CopyView extends EveryDayCopyView
{
   
   public function CopyView(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      this.addChild(mainPanel);
   }
   
   override public function setData(param1:Object) : void
   {
      if(vo != null)
      {
         return;
      }
      super.setData(param1);
      mainPanel.addChild(propMessage);
   }
}

class GiftView extends CopyView
{
   
   private var giftItems:Vector.<GiftItem>;
   
   private var propChangeView:PropChangeView;
   
   public function GiftView(param1:MovieClip)
   {
      super(param1);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc4_:TextField = null;
      var _loc3_:GiftItem = null;
      if(vo != null)
      {
         return;
      }
      vo = ItemVoManager.getIns().getActivityById(int(param1));
      giftItems = new Vector.<GiftItem>();
      var _loc2_:Array = vo.childIds;
      _loc5_ = 0;
      while(_loc5_ < 5)
      {
         _loc4_ = CreateComponent.createTextField(241 + _loc5_ * 105,379,72,25,"left",16);
         this.addChild(_loc4_);
         _loc3_ = new GiftItem(_loc4_,mainPanel["btn_" + (int(_loc5_ + 1))],_loc2_[_loc5_]);
         _loc3_.newAddEventListener(GiftItem.OPEN_PROP,onOpne);
         _loc3_.newAddEventListener(GiftItem.CLOSE_PROP,onOpne);
         _loc3_.newAddEventListener(GiftItem.OPEN_TITLE,onOpne);
         giftItems.push(_loc3_);
         _loc5_++;
      }
      this.createTitleText(212,224,263,Unify.getEndTime(vo),0,"left",20,16776960,true);
   }
   
   override protected function render() : void
   {
      propChangeView = new PropChangeView();
      propChangeView.newAddEventListener("change",onChangeProp);
      propChangeView.getBtn("btn_close").addEventListener("click",onClose);
   }
   
   private function onClose(param1:MouseEvent) : void
   {
      propChangeView.removeFromParent();
   }
   
   private function onChangeProp(param1:MoonEvent) : void
   {
      this.newDispatchEvent("change",{
         "type":1,
         "id":propChangeView.propGiftId,
         "index":param1.data
      });
   }
   
   private function onOpne(param1:MoonEvent) : void
   {
      if(param1.type == GiftItem.OPEN_PROP)
      {
         propChangeView.propGiftId = int(param1.data);
         this.addChild(propChangeView);
      }
      else if(param1.type == GiftItem.CLOSE_PROP)
      {
         propChangeView.removeFromParent();
      }
      else
      {
         this.newDispatchEvent("change",{"type":2});
      }
   }
   
   public function updateTxt() : void
   {
      var _loc2_:int = 0;
      var _loc1_:GiftItem = null;
      _loc2_ = 0;
      while(_loc2_ < giftItems.length)
      {
         _loc1_ = giftItems[_loc2_];
         _loc1_.updateTxt();
         _loc2_++;
      }
      propChangeView.update();
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc1_:GiftItem = null;
      if(giftItems)
      {
         _loc2_ = 0;
         while(_loc2_ < giftItems.length)
         {
            _loc1_ = giftItems[_loc2_];
            _loc1_.newRemoveEventListener(GiftItem.OPEN_PROP,onOpne);
            _loc1_.newRemoveEventListener(GiftItem.CLOSE_PROP,onOpne);
            _loc1_.newRemoveEventListener(GiftItem.OPEN_TITLE,onOpne);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         giftItems.length = 0;
         giftItems = null;
         propChangeView.newRemoveEventListener("change",onChangeProp);
         propChangeView.getBtn("btn_close").removeEventListener("click",onClose);
         propChangeView.removeFromParent(true);
      }
      super.dispose();
   }
}

class GiftItem extends BasicSprite
{
   
   public static var OPEN_PROP:String = "open prop";
   
   public static var CLOSE_PROP:String = "close prop";
   
   public static var OPEN_TITLE:String = "open title";
   
   private var txt:TextField;
   
   private var mcMoreBtn:McMoreButton;
   
   private var propGiftVo:PropGiftVo;
   
   private var titleOpenVo:TitleOpenVo;
   
   private var titles:Array = [500014001,510014001,520014001,530014001,540014001];
   
   public function GiftItem(param1:TextField, param2:MovieClip, param3:*)
   {
      super();
      this.txt = param1;
      propGiftVo = ItemVoManager.getIns().getPropGiftById(param3);
      titleOpenVo = TitleModelManager.getIns().getTitleOpenVoById(propGiftVo.targetId);
      mcMoreBtn = new McMoreButton();
      mcMoreBtn.buttonmc = param2;
      mcMoreBtn.isButtonModel = true;
      mcMoreBtn.addEvent();
      mcMoreBtn.newAddEventListener("event-down",onClick);
      updateTxt();
      checkTitle();
   }
   
   private function checkTitle() : void
   {
      var _loc4_:int = 0;
      var _loc2_:int = 0;
      if(UserModelManager.getIns().getCurretPlayerInfo().titleBag == null)
      {
         return;
      }
      var _loc1_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().titleBag.itemVos;
      var _loc3_:int = 0;
      _loc4_ = 0;
      loop0:
      while(_loc4_ < _loc1_.length)
      {
         _loc2_ = 0;
         while(_loc2_ < titles.length)
         {
            if(titles[_loc2_] == _loc1_[_loc4_].id)
            {
               _loc3_ = int(titles[_loc2_]);
               break loop0;
            }
            _loc2_++;
         }
         _loc4_++;
      }
   }
   
   public function updateTxt() : void
   {
      var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(titleOpenVo.attributeT1);
      var _loc1_:int = 0;
      if(_loc2_)
      {
         _loc1_ = _loc2_.count;
      }
      txt.text = _loc1_ + "/" + titleOpenVo.attributeT2;
      if(_loc1_ >= titleOpenVo.attributeT2)
      {
      }
   }
   
   private function onClick(param1:MoonEvent) : void
   {
      if(mcMoreBtn.currentPage == 0)
      {
         this.newDispatchEvent(OPEN_PROP,propGiftVo.id);
      }
      else
      {
         this.newDispatchEvent(OPEN_TITLE,propGiftVo.targetId);
      }
   }
}

class PropChangeView extends BasicChangeView
{
   
   public var propGiftId:int = 1;
   
   public function PropChangeView()
   {
      super();
   }
   
   private function getPropItemVos() : Vector.<ItemVo>
   {
      var _loc6_:int = 0;
      var _loc3_:ItemVo = null;
      var _loc5_:int = 0;
      var _loc2_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos;
      var _loc4_:Vector.<ItemVo> = new Vector.<ItemVo>();
      var _loc1_:Array = ItemVoManager.getIns().getPropGiftById(1).sendPropIds;
      _loc6_ = 0;
      while(_loc6_ < _loc2_.length)
      {
         _loc3_ = _loc2_[_loc6_];
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            if(_loc3_.id == _loc1_[_loc5_])
            {
               _loc4_.push(_loc3_);
            }
            _loc5_++;
         }
         _loc6_++;
      }
      return _loc4_;
   }
   
   override protected function initNum() : void
   {
      itemVos = getPropItemVos();
      var _loc1_:int = int(itemVos.length);
      initNumPageBar(_loc1_);
      setTitle("选择要送给小朋友的礼物");
   }
   
   public function update() : void
   {
      itemVos = getPropItemVos();
      updateProp();
   }
   
   override protected function sendEvent(param1:Prop) : void
   {
      var _loc4_:int = 0;
      var _loc2_:* = 0;
      var _loc3_:Array = ItemVoManager.getIns().getPropGiftById(propGiftId).sendPropIds;
      _loc4_ = 0;
      while(_loc4_ < _loc3_.length)
      {
         if(param1.ID == _loc3_[_loc4_])
         {
            _loc2_ = _loc4_;
            break;
         }
         _loc4_++;
      }
      this.newDispatchEvent("change",_loc2_);
   }
}
