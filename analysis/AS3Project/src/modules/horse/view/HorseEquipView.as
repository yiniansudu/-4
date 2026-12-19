package modules.horse.view
{
   import flash.display.MovieClip;
   import models.vo.horse.HorseEquRefineVo;
   import models.vo.horse.HorseInfoVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class HorseEquipView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var playerPropMessage:PropMessage;
      
      protected var onePageNum:int = 10;
      
      protected var recordPage:int = 0;
      
      protected var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      protected var clickPropBody:PropBody;
      
      protected var numPagebar:McTabBar;
      
      protected var param:Object;
      
      protected var btns:Vector.<McButton> = new Vector.<McButton>();
      
      public function HorseEquipView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "horse";
         mainPanel = getMovieClip("equip_panel");
         createPropMessage();
         createPlayerPropMessage();
         createNumPageBar();
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         update();
      }
      
      public function update() : void
      {
         updateItemVo();
         changeProp();
         changeEquip();
      }
      
      public function updateDown() : void
      {
         update();
         var _loc1_:int = numPagebar ? numPagebar.tabbarIndex : 0;
         createNumPageBar();
         if(numPagebar)
         {
            numPagebar.tabbarIndex = _loc1_;
         }
      }
      
      protected function createPropMessage(param1:int = 0, param2:int = 120) : void
      {
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),onePageNum,5,6,7);
         this.addChild(propMessage);
         propMessage.x = param1;
         propMessage.y = param2;
      }
      
      protected function createPlayerPropMessage() : void
      {
         var _loc1_:int = 0;
         playerPropMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),4,4,10,10);
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            playerPropMessage.propBodys[_loc1_].x = mainPanel["propBg" + (int(_loc1_ + 1))].x;
            playerPropMessage.propBodys[_loc1_].y = mainPanel["propBg" + (int(_loc1_ + 1))].y;
            playerPropMessage.propBodys[_loc1_].visible = false;
            playerPropMessage.propBodys[_loc1_].name = "up";
            _loc1_++;
         }
         mainPanel.addChild(playerPropMessage);
         changeEquip();
      }
      
      protected function removePlayerPropAll() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < playerPropMessage.propBodys.length)
         {
            playerPropMessage.propBodys[_loc2_].removeEvent();
            playerPropMessage.propBodys[_loc2_].newRemoveEventListener("click",onMouseHandler);
            playerPropMessage.propBodys[_loc2_].newRemoveEventListener("mouseOver",onMouseHandler);
            playerPropMessage.propBodys[_loc2_].visible = false;
            _loc2_++;
         }
         playerPropMessage.removePropAll();
         for each(var _loc1_:McButton in btns)
         {
            _loc1_.data = null;
            _loc1_.newRemoveEventListener("event-up",onRefineHandler);
            _loc1_.newRemoveEventListener("event-over",onRefineHandler);
            mainPanel.removeChild(_loc1_.buttonmc);
            _loc1_.dispose();
            _loc1_ = null;
         }
         btns.length = 0;
      }
      
      protected function removePropAll() : void
      {
         var _loc1_:int = 0;
         if(propMessage)
         {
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
      }
      
      protected function createNumPageBar(param1:int = 155, param2:int = 245) : void
      {
         updateItemVo();
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc3_:int = int(itemVos.length);
         var _loc4_:int = Math.ceil(_loc3_ / onePageNum);
         if(_loc4_ >= 2)
         {
            numPagebar = getNumMcTabBar(param1,param2,_loc4_);
            numPagebar.tabbarIndex = 0;
         }
         onNumTabBarHandler(null);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         recordPage = 0;
         if(numPagebar)
         {
            recordPage = numPagebar.tabbarIndex;
         }
         changeProp();
      }
      
      public function changeEquip() : void
      {
         removePlayerPropAll();
         refreshEquip(HorseModelManager.getIns().currentHorse.horseEquipVo.itemVos);
      }
      
      protected function updateItemVo() : void
      {
         itemVos = HorseModelManager.getIns().getHorseEquip();
      }
      
      protected function refreshEquip(param1:Vector.<ItemVo>) : void
      {
         var _loc2_:PropBody = null;
         for each(var _loc3_:ItemVo in param1)
         {
            if(_loc3_ != null)
            {
               switch(ItemVoManager.getIns().getPropPart(_loc3_.id))
               {
                  case "necklace":
                     _loc2_ = playerPropMessage.propBodys[0];
                     break;
                  case "gear":
                     _loc2_ = playerPropMessage.propBodys[1];
                     break;
                  case "saddle":
                     _loc2_ = playerPropMessage.propBodys[2];
                     break;
                  case "shoe":
                     _loc2_ = playerPropMessage.propBodys[3];
               }
               addEquip(_loc2_,_loc3_);
            }
         }
      }
      
      protected function addEquip(param1:PropBody, param2:ItemVo) : void
      {
         param1.addPropByItemVo(param2);
         param1.visible = true;
         param1.addEvent();
         param1.newAddEventListener("click",onMouseHandler);
         param1.newAddEventListener("mouseOver",onMouseHandler);
         var _loc3_:HorseEquRefineVo = ItemVoManager.getIns().getHorseEquRefineVoById(param2.id);
         if(_loc3_ && _loc3_.itemId != "-1")
         {
            addRefineBtn(param1,param2);
         }
      }
      
      protected function addRefineBtn(param1:PropBody, param2:ItemVo) : void
      {
         var _loc3_:McButton = new McButton();
         var _loc4_:MovieClip = getMovieClip("btn_refine");
         _loc3_.buttonmc = _loc4_;
         _loc3_.addEvent();
         _loc3_.isButtonModel = true;
         _loc3_.newAddEventListener("event-up",onRefineHandler);
         _loc3_.newAddEventListener("event-over",onRefineHandler);
         _loc3_.data = param2;
         mainPanel.addChild(_loc4_);
         btns.push(_loc3_);
         _loc4_.x = param1.x + 36;
         _loc4_.y = param1.y + 35;
      }
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc4_:Prop = null;
         var _loc2_:String = null;
         var _loc5_:String = null;
         clickPropBody = param1.currentTarget as PropBody;
         var _loc3_:HorseInfoVo = HorseModelManager.getIns().currentHorse;
         if(param1.type == "click")
         {
            if(HorseModelManager.getIns().checkIsFree())
            {
               _loc4_ = clickPropBody.prop;
               _loc2_ = _loc3_.horseItemVo.entityId;
               _loc5_ = ItemVoManager.getIns().getPropPart(_loc4_.itemVo.id);
               if(clickPropBody.name == "up")
               {
                  this.newDispatchEvent("GET_OUT",{
                     "hEntityId":_loc2_,
                     "part":_loc5_
                  });
               }
               else
               {
                  param = {
                     "hEntityId":_loc2_,
                     "eEntityId":_loc4_.itemVo.entityId
                  };
                  MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop);
                  MenuManager.getIns().backFunction = menuBackFunction;
               }
               TipsManager.getIns().removeTips();
            }
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,"backpack");
         }
      }
      
      protected function onRefineHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(param1.type == "event-up")
         {
            this.newDispatchEvent("OPEN_HORSE_EQU_REFINE",_loc2_.data);
         }
         else if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white("点击强化坐骑装备"),_loc2_.buttonmc);
         }
      }
      
      protected function menuBackFunction(param1:String) : void
      {
         var data:Object;
         var quality:int;
         var type:int;
         var pName:String;
         var isWarn:Boolean;
         var paramObj:Object;
         var warnBar:WarnBar;
         var str:String = param1;
         var prop:Prop = clickPropBody.prop;
         if(str == "1")
         {
            this.newDispatchEvent("PUT_ON",param);
         }
         else if(str == "2")
         {
            quality = ItemVoManager.getIns().getPropQuality(prop.ID);
            type = ItemVoManager.getIns().getPropClass(prop.ID);
            pName = ItemVoManager.getIns().getPropName(prop.ID);
            paramObj = {
               "entityId":param.eEntityId,
               "num":1,
               "bagType":0,
               "itemId":prop.ID
            };
            if(quality >= 3)
            {
               isWarn = true;
            }
            paramObj.isWarn = isWarn;
            if(isWarn == true)
            {
               warnBar = CreateComponent.createWarnBar("你确定要出售" + pName + "吗?");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function(param1:MoonEvent):void
                  {
                     newDispatchEvent("SELL_OUT",paramObj);
                  };
               })());
               return;
            }
            this.newDispatchEvent("SELL_OUT",paramObj);
         }
      }
      
      public function changeProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<ItemVo> = BackpackModelManager.getIns().getCurrentPageVector(itemVos,onePageNum,recordPage);
         removePropAll();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            propMessage.propBodys[_loc2_].addPropByItemVo(_loc1_[_loc2_]);
            propMessage.propBodys[_loc2_].addEvent();
            propMessage.propBodys[_loc2_].newAddEventListener("click",onMouseHandler);
            propMessage.propBodys[_loc2_].newAddEventListener("mouseOver",onMouseHandler);
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         removePropAll();
         removePlayerPropAll();
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         super.dispose();
         mainPanel = null;
      }
   }
}

