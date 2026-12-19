package modules.refine.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.RefineVo;
   import models.vo.module.YiPanVo;
   import models.vo.players.ItemVo;
   import modules.refine.model.RefineModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class InlayView extends CompoundView
   {
      
      private var targetItemVo:ItemVo;
      
      private var hasHole:Boolean = false;
      
      private var txt:TextField;
      
      private var pos1s:Array;
      
      private var pos2s:Array;
      
      private var num2:int = 1;
      
      public function InlayView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "refine";
         mainPanel = getMovieClip("inlay_panel");
         this.addChild(mainPanel);
         pos1s = [[],[307,139],[426,194],[426,322],[309,385],[188,322],[188,194],[307,135],[100,400]];
         pos2s = [[],[426,194],[426,312],[348,386],[264,386],[188,312],[188,194],[307,135],[100,400]];
         onePageNum = 9;
         createPropMessage();
         updateInaly();
         txt = CreateComponent.createTextMultiline(180,480,340,50,"",16,0,false);
         mainPanel.addChild(txt);
         showTxt();
         setYiPanShow();
      }
      
      public function setYiPanShow() : void
      {
         var _loc1_:MovieClip = mainPanel["prop_8"];
         var _loc2_:MovieClip = mainPanel["baoshi_8"];
         _loc2_.stop();
         _loc1_.visible = _loc2_.visible = false;
         if(RecordNewManager.getIns().openYiPan && targetItemVo)
         {
            _loc1_.visible = _loc2_.visible = comPropBody.prop.equipmentVo.panType > 0;
            _loc2_.gotoAndStop(comPropBody.prop.equipmentVo.panType);
         }
      }
      
      private function showTxt(param1:int = 0) : void
      {
         if(param1 == 0)
         {
            txt.text = "点击装备可对其进行宝石镶嵌或拆卸操作。";
         }
         else
         {
            txt.text = "点击背包中的宝石可镶嵌至当前装备，       点击装备上的宝石可拆卸至背包中。";
         }
      }
      
      protected function setPos1(param1:int = 1) : void
      {
         var _loc6_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc5_:Array = null;
         _loc6_ = 1;
         while(_loc6_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc6_];
            _loc3_ = mainPanel["prop_" + _loc6_];
            _loc4_ = mainPanel["baoshi_" + _loc6_];
            _loc5_ = param1 == 1 ? pos1s[_loc6_] : pos2s[_loc6_];
            _loc3_.x = _loc5_[0];
            _loc3_.y = _loc5_[1];
            _loc4_.x = _loc5_[0];
            _loc4_.y = _loc5_[1];
            _loc2_.x = _loc5_[0];
            _loc2_.y = _loc5_[1];
            if(_loc6_ == 7)
            {
               _loc3_.visible = _loc4_.visible = param1 == 2;
            }
            _loc6_++;
         }
      }
      
      protected function setPos2() : void
      {
         setPos1(2);
      }
      
      override protected function createPropMessage() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:MovieClip = null;
         super.createPropMessage();
         setPos1();
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.data.pos = _loc3_;
            _loc1_.removeEvent();
            _loc1_.newRemoveEventListener("mouseOver",onMouseHandler);
            _loc1_.newRemoveEventListener("click",onMouseHandler);
            _loc1_.addEvent();
            _loc1_.newAddEventListener("mouseOver",onMouseHandler);
            _loc1_.newAddEventListener("click",onMouseHandler);
            _loc2_ = mainPanel["baoshi_" + _loc3_];
            if(_loc2_)
            {
               _loc2_.addEventListener("mouseOver",onLockMouse);
            }
            if(_loc3_ == 7)
            {
               _loc1_.data.pos = 100;
            }
            _loc3_++;
         }
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc3_:* = null;
         var _loc5_:Object = null;
         var _loc2_:PropVo = null;
         var _loc4_:String = ItemVoManager.getIns().getPropItemType(param1.id);
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         param1.count = 1;
         if(ItemVoManager.getIns().getPropVoById(param1.id))
         {
            _loc6_ = ItemVoManager.getIns().getPropPropType(param1.id);
         }
         if(_loc4_ == "amulet" || _loc4_ == "fashion")
         {
            return;
         }
         if(_loc4_ == "equipment")
         {
            if(targetItemVo)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",targetItemVo.clone);
            }
            targetItemVo = param1;
            comPropBody.addPropByItemVo(param1,5,5);
            comPropBody.visible = true;
            updateInaly();
            this.newDispatchEvent("DELETE_BAG_PROP",{"entityId":targetItemVo.entityId});
            showTxt(1);
            setYiPanShow();
            return;
         }
         if(_loc6_ >= 200 && _loc6_ <= 299)
         {
            if(targetItemVo == null)
            {
               return;
            }
            _loc7_ = 1;
            while(_loc7_ < onePageNum)
            {
               if(propMessage.propBodys[_loc7_].prop == null)
               {
                  if(checkIsSameStone(param1.id))
                  {
                     CreateComponent.createAutoWarnBar("不可以镶嵌同类型宝石",3,69);
                  }
                  else if(hasHole)
                  {
                     _loc5_ = {
                        "itemId":param1.id,
                        "eId":targetItemVo.entityId,
                        "pos":_loc7_
                     };
                     if(targetItemVo.data)
                     {
                        _loc5_.pNum = targetItemVo.data.pNum;
                        _loc5_.part = targetItemVo.data.part;
                     }
                     _loc2_ = ItemVoManager.getIns().getPropVoById(param1.id);
                     if(_loc2_.propType >= 215 && _loc2_.propType <= 216)
                     {
                        _loc5_.pos = 100;
                     }
                     else if(_loc5_.pos > 6)
                     {
                        _loc5_.pos = 6;
                     }
                     this.newDispatchEvent("INLAY_UP",_loc5_);
                  }
                  else
                  {
                     CreateComponent.createAutoWarnBar("装备没有孔位可以镶嵌宝石",3,70);
                  }
                  return;
               }
               _loc7_++;
            }
            this.alert(70,"装备孔位以满");
         }
         else if(_loc4_ == "yiPan")
         {
            if(targetItemVo == null)
            {
               return;
            }
            if(checkYiPan(param1.id))
            {
               _loc5_ = {
                  "equipEntityId":targetItemVo.entityId,
                  "panEntityId":param1.entityId
               };
               if(targetItemVo.data)
               {
                  _loc5_.pNum = targetItemVo.data.pNum;
                  _loc5_.part = targetItemVo.data.part;
               }
               this.newDispatchEvent("scene.equipSecondHandler.equipYiPan",_loc5_);
            }
            else
            {
               this.alert(334,"此盘不可镶嵌在此装备上");
            }
         }
      }
      
      public function update(param1:ItemVo) : void
      {
         targetItemVo = param1;
         comPropBody.addPropByItemVo(param1,5,5);
         comPropBody.visible = true;
         updateInaly();
      }
      
      private function checkIsSameStone(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < targetItemVo.inlayInfo.length)
         {
            if(targetItemVo.inlayInfo[_loc2_].itemId == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function checkYiPan(param1:int) : Boolean
      {
         var _loc2_:YiPanVo = Unify.vo(param1,"YiPan.xml");
         return comPropBody.prop.equipmentVo.panType == _loc2_.panType;
      }
      
      protected function gotoAndStop2(param1:MovieClip) : void
      {
         if(param1.totalFrames == 2)
         {
            param1.gotoAndStop(2);
         }
      }
      
      private function updateInaly() : void
      {
         var _loc7_:int = 0;
         var _loc2_:PropBody = null;
         var _loc5_:RefineVo = null;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:ItemVo = null;
         _loc7_ = 1;
         while(_loc7_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc7_];
            gotoAndStop2(mainPanel["baoshi_" + _loc7_]);
            removePropBody(_loc2_);
            _loc7_++;
         }
         if(targetItemVo)
         {
            _loc5_ = RefineModelManager.getIns().getRefineVoByLevel(targetItemVo.level);
            _loc6_ = 1;
            _loc1_ = 0;
            if(_loc5_)
            {
               _loc6_ = _loc5_.inlayMaxNum;
               _loc1_ = _loc5_.specialHoleMaxNum;
            }
            if(_loc6_ != targetItemVo.inlayInfo.length || _loc1_ > 0)
            {
               hasHole = true;
            }
            _loc7_ = 1;
            while(_loc7_ <= _loc6_)
            {
               _loc2_ = propMessage.propBodys[_loc7_];
               mainPanel["baoshi_" + _loc7_].gotoAndStop(1);
               _loc7_++;
            }
            this.setPos1();
            if(comPropBody.prop && comPropBody.prop.equipmentVo)
            {
               if(comPropBody.prop.equipmentVo.openSpecialHole > 0)
               {
                  this.setPos2();
                  if(_loc1_ > 0)
                  {
                     mainPanel["baoshi_7"].gotoAndStop(1);
                  }
               }
            }
            _loc7_ = 0;
            while(_loc7_ < targetItemVo.inlayInfo.length)
            {
               _loc4_ = targetItemVo.inlayInfo[_loc7_];
               _loc3_ = new ItemVo();
               _loc3_.id = _loc4_.itemId;
               if(_loc4_.pos < 100)
               {
                  _loc2_ = propMessage.propBodys[_loc4_.pos];
                  _loc2_.visible = true;
                  _loc2_.addPropByItemVo(_loc3_,5,5);
               }
               else
               {
                  _loc2_ = propMessage.propBodys[7];
                  _loc2_.visible = true;
                  _loc2_.addPropByItemVo(_loc3_,5,5);
               }
               _loc7_++;
            }
            _loc7_ = 0;
            while(_loc7_ < targetItemVo.yiPanInfo.length)
            {
               _loc4_ = targetItemVo.yiPanInfo[_loc7_];
               _loc3_ = new ItemVo();
               _loc3_.buildFromObject(_loc4_);
               _loc3_.data = "yiPan";
               _loc2_ = propMessage.propBodys[8];
               _loc2_.visible = true;
               _loc2_.addPropByItemVo(_loc3_,5,5);
               _loc7_++;
            }
         }
      }
      
      protected function onLockMouse(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:MovieClip = param1.currentTarget as MovieClip;
         var _loc2_:int = int(_loc4_.name.split("_")[1]) * 3 - 3;
         if(_loc4_.totalFrames == 2 && _loc4_.currentFrame == 2)
         {
            _loc3_ = "强化等级达到" + _loc2_ + "级开启";
            if(_loc2_ == 18)
            {
               _loc3_ = Unify.tip(320);
            }
            TipsManager.getIns().showSimple(TipsManager.white(_loc3_),_loc4_);
         }
      }
      
      override protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         var _loc4_:ItemVo = _loc2_.prop.itemVo;
         if(param1.type == "click" && _loc4_)
         {
            if(ItemVoManager.getIns().getPropItemType(_loc4_.id) == "item")
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().getIsItemBgFull() == false)
               {
                  _loc3_ = {
                     "eId":targetItemVo.entityId,
                     "pos":_loc2_.data.pos
                  };
                  if(targetItemVo.data)
                  {
                     _loc3_.pNum = targetItemVo.data.pNum;
                     _loc3_.part = targetItemVo.data.part;
                  }
                  this.newDispatchEvent("INLAY_DOWN",_loc3_);
               }
            }
            else if(_loc4_.data == "yiPan")
            {
               _loc3_ = {"equipEntityId":targetItemVo.entityId};
               if(targetItemVo.data)
               {
                  _loc3_.pNum = targetItemVo.data.pNum;
                  _loc3_.part = targetItemVo.data.part;
               }
               this.newDispatchEvent("scene.equipSecondHandler.unequipYiPan",_loc3_);
            }
            else
            {
               devLocal_removeAllProp();
               showTxt();
            }
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      override public function clearPropBody(param1:Boolean = false) : void
      {
         if(propMessage)
         {
            devLocal_removeAllProp();
         }
      }
      
      private function devLocal_removeAllProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            if(_loc2_ > 0)
            {
               gotoAndStop2(mainPanel["baoshi_" + _loc2_]);
            }
            if(_loc2_ == 0 && _loc1_.prop)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc1_.prop.itemVo.clone);
            }
            removePropBody(_loc1_);
            _loc2_++;
         }
         targetItemVo = null;
         this.setPos1();
         setYiPanShow();
      }
      
      override public function dispose() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:MovieClip = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            if(_loc3_ == 0 && _loc1_.prop)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc1_.prop.itemVo.clone);
            }
            _loc1_.newRemoveEventListener("mouseOver",onMouseHandler);
            _loc1_.newRemoveEventListener("click",onMouseHandler);
            _loc1_.removeFromParent(true);
            _loc2_ = mainPanel["baoshi_" + _loc3_];
            if(_loc2_)
            {
               _loc2_.removeEventListener("mouseOver",onLockMouse);
            }
            _loc3_++;
         }
         propMessage.dispose();
         propMessage = null;
         targetItemVo = null;
      }
   }
}

