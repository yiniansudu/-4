package modules.union.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   
   public class UnionContributeView extends UnionBasicView
   {
      
      private var backpack:Backpack;
      
      private var spiritManage:TextManage;
      
      private var propManage:TextManage;
      
      private var pointTicketManage:TextManage;
      
      private var unionMoney:TextField;
      
      private var personDevote:TextField;
      
      private var propId:int = 0;
      
      private var maskSp:Sprite;
      
      private var tipEvent:TipEvent;
      
      public function UnionContributeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         mainPanel = getMovieClip("union_contribute");
         backpack = new Backpack(mainPanel);
         backpack.newAddEventListener("event-down",onBackpack);
         mainPanel.btn_backpack.addEventListener("click",onClick);
         mainPanel.btn_lhgx.addEventListener("click",onClick);
         mainPanel.btn_djgx.addEventListener("click",onClick);
         mainPanel.btn_dqgx.addEventListener("click",onClick);
         spiritManage = new TextManage();
         pointTicketManage = new TextManage();
         propManage = new TextManage();
         spiritManage.unionMoney = devLocal_createTextField(238,226,70,16,16776960);
         spiritManage.personDevote = devLocal_createTextField(238,256,70);
         spiritManage.consumeSpirit = devLocal_createTextField(244,287,70);
         spiritManage.remainSpiritNum = devLocal_createTextField(244,317,70);
         propManage.unionMoney = devLocal_createTextField(448,226,70,16,16776960);
         propManage.personDevote = devLocal_createTextField(448,256,70);
         propManage.consumeProp = devLocal_createTextField(459,287,82);
         pointTicketManage.unionMoney = devLocal_createTextField(656,226,70,16,16776960);
         pointTicketManage.personDevote = devLocal_createTextField(656,256,70);
         pointTicketManage.consumePointTicket = devLocal_createTextField(662,287,90);
         pointTicketManage.remainPointTicketNum = devLocal_createTextField(662,317,90);
         unionMoney = devLocal_createTextField(248,427,110,18,16043776);
         personDevote = devLocal_createTextField(448,427,110,18,16043776);
         maskSp = new Sprite();
         maskSp.graphics.beginFill(0,0);
         maskSp.graphics.drawRect(0,0,160,30);
         maskSp.x = 170;
         maskSp.y = 420;
         mainPanel.addChild(maskSp);
         maskSp.addEventListener("mouseOver",onMouseOver);
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addRectEvent("event",new Rectangle(380,425,140,40),294,"",0);
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         mainPanel.btn_close.removeEventListener("mouseDown",onClick);
         mainPanel.btn_close.addEventListener("mouseDown",onClick);
         spiritManage.setType(1);
         propManage.setType(2);
         pointTicketManage.setType(3);
         changeText();
         checkBackpackFirstData();
         showFuli();
      }
      
      private function showFuli() : void
      {
         getMc("mc_fuli").visible = false;
         var _loc1_:int = UnionModelManager.getIns().unionData.getDay();
         var _loc2_:int = UnionModelManager.getIns().unionData.level;
         if(_loc2_ < 4 && _loc1_ != -1 && _loc1_ <= 30)
         {
            getMc("mc_fuli").visible = true;
            getMc("mc_fuli").addEventListener("mouseOver",onFuli);
         }
      }
      
      protected function onFuli(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(TipsManager.white(ItemVoManager.getIns().getTipsContentById(119)),param1.currentTarget as DisplayObject);
      }
      
      private function checkBackpackFirstData() : void
      {
         propId = backpack.firstData.id;
         propManage.changePropName(propId);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(48) + UnionModelManager.getIns().currentUnionVo.unionSpiritDevoteMax;
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),maskSp);
      }
      
      private function onBackpack(param1:MoonEvent) : void
      {
         propId = param1.data as int;
         propManage.changePropName(propId);
      }
      
      private function devLocal_createTextField(param1:int, param2:int, param3:int, param4:int = 16, param5:uint = 16777215) : TextField
      {
         var _loc6_:TextField = CreateComponent.createTextField(param1,param2,param3,26,"left",16,param5);
         _loc6_.text = "0";
         mainPanel.addChild(_loc6_);
         return _loc6_;
      }
      
      public function changeText(param1:int = 0) : void
      {
         unionMoney.text = "" + UnionModelManager.getIns().unionData.exp;
         personDevote.text = "" + UnionModelManager.getIns().personData.totalContribution;
         if(param1 == 1)
         {
            spiritManage.changeSpiritRemainNum();
         }
         else if(param1 == 3)
         {
            pointTicketManage.changePointTicketRemainNum();
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var itemVo:ItemVo;
         var warnBar:WarnBar;
         var e:MouseEvent = param1;
         super.onClick(e);
         if(mainPanel)
         {
            if(e.currentTarget == mainPanel.btn_backpack)
            {
               backpack.open();
            }
            else if(e.currentTarget == mainPanel.btn_lhgx)
            {
               if(spiritManage.remainSpiritNum.text != "0")
               {
                  if(UserModelManager.getIns().getCurretPlayerInfo().spirit >= spiritManage.spirit)
                  {
                     this.newDispatchEvent("change",{"type":"spirit"});
                  }
                  else
                  {
                     CreateComponent.createAutoWarnBar("灵魂不足");
                  }
               }
               else
               {
                  CreateComponent.createAutoWarnBar("次数用完");
               }
            }
            else if(e.currentTarget == mainPanel.btn_djgx)
            {
               itemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(propId);
               if(itemVo && itemVo.count > 0)
               {
                  this.newDispatchEvent("change",{
                     "type":"prop",
                     "id":propId
                  });
               }
               else
               {
                  CreateComponent.createAutoWarnBar("道具不足");
               }
            }
            else if(e.currentTarget == mainPanel.btn_dqgx)
            {
               if(pointTicketManage.remainPointTicketNum.text == "0")
               {
                  CreateComponent.createAutoWarnBar("次数用完");
                  return;
               }
               if(UserModelManager.getIns().getCurretPlayerInfo().pointTicket >= pointTicketManage.pointTicket)
               {
                  warnBar = CreateComponent.createWarnBar("你确定花" + pointTicketManage.pointTicket + "点券进行联盟贡献？");
                  warnBar.newAddEventListener("sure",(function():*
                  {
                     var onWarnBar:Function;
                     return onWarnBar = function(param1:MoonEvent):void
                     {
                        newDispatchEvent("change",{"type":"pointTicket"});
                     };
                  })());
               }
               else
               {
                  CreateComponent.createAutoWarnBar("点券不足");
               }
            }
         }
      }
      
      override public function dispose() : void
      {
         getMc("mc_fuli").removeEventListener("mouseOver",onFuli);
         mainPanel.btn_backpack.removeEventListener("click",onClick);
         mainPanel.btn_lhgx.removeEventListener("click",onClick);
         mainPanel.btn_djgx.removeEventListener("click",onClick);
         mainPanel.btn_dqgx.removeEventListener("click",onClick);
         if(backpack)
         {
            backpack.newRemoveEventListener("event-down",onBackpack);
            backpack.dispose();
            backpack = null;
         }
         maskSp.removeEventListener("mouseOver",onMouseOver);
         maskSp = null;
         tipEvent.dispose();
         tipEvent = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import models.managers.UserModelManager;
import models.managers.VipModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.PropVo;
import models.vo.module.UnionDevoteVo;
import models.vo.module.UnionLowIndexVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.union.model.UnionModelManager;
import modules.utils.MaterialManager;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Backpack extends BasicView
{
   
   private var container:MovieClip;
   
   private var bg:Sprite;
   
   private var propMessage:PropMessage;
   
   private var onePageNum:int = 12;
   
   public function Backpack(param1:MovieClip)
   {
      super();
      this.container = param1;
      bg = new Sprite();
      bg.graphics.beginFill(0,0);
      bg.graphics.drawRect(0,0,GameData.RESIZE_WIDTH,GameData.RESIZE_HEIGHT);
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "union";
      mainPanel = getMovieClip("contribute_backpack");
      mainPanel.x = (940 - mainPanel.width) / 2;
      mainPanel.y = (590 - mainPanel.height) / 2;
      mainPanel.btn_close.addEventListener("mouseDown",onClick);
      createPropMessage();
   }
   
   protected function createPropMessage() : void
   {
      propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),onePageNum,6,2,2);
      propMessage.x = 45;
      propMessage.y = 30;
      mainPanel.addChild(propMessage);
      setProp();
   }
   
   private function setProp() : void
   {
      var _loc6_:int = 0;
      var _loc5_:ItemVo = null;
      var _loc2_:PropVo = null;
      var _loc1_:PropBody = null;
      removePropAll();
      var _loc4_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos;
      var _loc3_:int = 0;
      _loc6_ = 0;
      while(_loc6_ < _loc4_.length)
      {
         _loc5_ = _loc4_[_loc6_];
         _loc2_ = ItemVoManager.getIns().getPropVoById(_loc5_.id);
         if(_loc2_ && _loc2_.propType == 42)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.addPropByItemVo(_loc5_);
            _loc1_.addEvent();
            _loc1_.newAddEventListener("click",onMouseHandler);
            _loc1_.newAddEventListener("mouseOver",onMouseHandler);
            _loc3_++;
         }
         _loc6_++;
      }
   }
   
   private function removePropAll() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < onePageNum)
      {
         propMessage.propBodys[_loc1_].removeEvent();
         propMessage.propBodys[_loc1_].newRemoveEventListener("click",onMouseHandler);
         propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
         _loc1_++;
      }
      propMessage.removePropAll();
   }
   
   private function onMouseHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(param1.type == "click")
      {
         this.newDispatchEvent("event-down",_loc2_.prop.ID);
         TipsManager.getIns().removeTips();
         close();
      }
      else if(param1.type == "mouseOver")
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
      }
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(mainPanel)
      {
         if(param1.currentTarget == mainPanel.btn_close)
         {
            close();
         }
      }
   }
   
   public function get firstData() : Object
   {
      var _loc2_:String = "";
      var _loc1_:int = 142200001;
      if(propMessage.propBodys[0].prop)
      {
         _loc2_ = propMessage.propBodys[0].prop.Name;
         _loc1_ = int(propMessage.propBodys[0].prop.ID);
      }
      return {
         "name":_loc2_,
         "id":_loc1_
      };
   }
   
   public function open() : void
   {
      container.addChild(bg);
      container.addChild(mainPanel);
      setProp();
   }
   
   public function close() : void
   {
      if(container.contains(mainPanel))
      {
         container.removeChild(bg);
         container.removeChild(mainPanel);
      }
   }
   
   override public function dispose() : void
   {
      mainPanel.btn_close.removeEventListener("click",onClick);
      removePropAll();
      propMessage.removeFromParent(true);
      propMessage = null;
   }
}

class TextManage
{
   
   public var unionMoney:TextField;
   
   public var personDevote:TextField;
   
   public var consumeSpirit:TextField;
   
   public var consumeProp:TextField;
   
   public var consumePointTicket:TextField;
   
   public var remainSpiritNum:TextField;
   
   public var remainPointTicketNum:TextField;
   
   private var type:int;
   
   public var pointTicket:int;
   
   public var spirit:int;
   
   public var itemNum:int;
   
   private var vo:UnionDevoteVo;
   
   private var unionExp:int;
   
   private var roleDevote:int;
   
   public function TextManage()
   {
      super();
   }
   
   public function setType(param1:int) : void
   {
      this.type = param1;
      vo = UnionModelManager.getIns().getUnionDevoteVoById(param1);
      unionExp = int(vo.roleDevoteAdd);
      roleDevote = int(vo.roleDevoteAdd);
      unionMoney.text = "+" + vo.unionExpAdd + "点";
      personDevote.text = "+" + vo.roleDevoteAdd + "点";
      if(param1 == 1)
      {
         spirit = int(vo.value);
         consumeSpirit.text = vo.value + "点";
         changeSpiritRemainNum();
      }
      else if(param1 == 2)
      {
         changePropName(vo.itemIds[0]);
      }
      else
      {
         pointTicket = int(vo.value);
         consumePointTicket.text = vo.value + "点";
         changePointTicketRemainNum();
      }
      setVipAdd();
      showFuli();
   }
   
   private function setVipAdd() : void
   {
      if(this.type === 1)
      {
         if(VipModelManager.getIns().vipVo.UnionExpVip > 0)
         {
            personDevote.appendText("（+" + VipModelManager.getIns().vipVo.UnionExpVip + "点）");
         }
      }
   }
   
   private function showFuli() : void
   {
      var _loc1_:String = null;
      var _loc2_:UnionLowIndexVo = ItemVoManager.getIns().unionLowIndexVos[0];
      if(isNewUnion)
      {
         if(this.type === 1)
         {
            if(VipModelManager.getIns().vipVo.UnionExpVip > 0)
            {
               unionExp += VipModelManager.getIns().vipVo.UnionExpVip;
            }
         }
         unionExp += Math.round((Number(_loc2_.newUnionIndexs[1]) - 1) * unionExp);
         _loc1_ = "+" + unionExp + "点(+" + Math.round((Number(_loc2_.newUnionIndexs[1]) - 1) * 100) + "%)";
         personDevote.text = _loc1_;
         roleDevote += Math.round((Number(_loc2_.newUnionIndexs[0]) - 1) * roleDevote);
         _loc1_ = "+" + roleDevote + "点(+" + Math.round((Number(_loc2_.newUnionIndexs[0]) - 1) * 100) + "%)";
         unionMoney.text = _loc1_;
         if(this.type == 2 && consumeProp.text == "银锭")
         {
            personDevote.text = "+10点";
         }
      }
   }
   
   private function get isNewUnion() : Boolean
   {
      var _loc3_:UnionLowIndexVo = ItemVoManager.getIns().unionLowIndexVos[0];
      var _loc1_:int = UnionModelManager.getIns().unionData.getDay();
      var _loc2_:int = UnionModelManager.getIns().unionData.level;
      return _loc1_ <= _loc3_.newUnionDay && _loc2_ < 4;
   }
   
   public function changePropName(param1:int) : void
   {
      var _loc2_:int = 0;
      if(param1 == 0)
      {
         consumeProp.text = "";
         return;
      }
      _loc2_ = 0;
      while(_loc2_ < vo.itemIds.length)
      {
         if(vo.itemIds[_loc2_] == param1)
         {
            if(isNewUnion)
            {
               roleDevote = Number(vo.unionExpAdds[_loc2_]);
               unionExp = Number(vo.roleDevoteAdds[_loc2_]);
            }
            else
            {
               unionMoney.text = "+" + vo.unionExpAdds[_loc2_] + "点";
               personDevote.text = "+" + vo.roleDevoteAdds[_loc2_] + "点";
            }
            consumeProp.text = ItemVoManager.getIns().getPropName(param1);
         }
         _loc2_++;
      }
      showFuli();
   }
   
   public function changeSpiritRemainNum() : void
   {
      var _loc2_:int = int(getNumber(UnionModelManager.getIns().personData.everyWeek,"devoteSpiritNum"));
      var _loc1_:int = UnionModelManager.getIns().currentUnionVo.spiritDevoteNumMax - _loc2_;
      _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
      remainSpiritNum.text = "" + _loc1_;
   }
   
   private function getNumber(param1:Object, param2:String) : int
   {
      var _loc3_:int = 0;
      if(param1)
      {
         if(param1.hasOwnProperty(param2))
         {
            _loc3_ = int(param1[param2][UnionModelManager.getIns().unionData.week]);
         }
      }
      return _loc3_;
   }
   
   public function changePointTicketRemainNum() : void
   {
      var _loc2_:int = int(getNumber(UnionModelManager.getIns().personData.everyWeek,"devoteGemNum"));
      var _loc1_:int = UnionModelManager.getIns().currentUnionVo.pointTicketDevoteNumMax - _loc2_;
      _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
      remainPointTicketNum.text = "" + _loc1_;
   }
}
