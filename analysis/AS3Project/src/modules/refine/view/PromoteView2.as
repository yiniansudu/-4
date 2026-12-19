package modules.refine.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentPromote2Vo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.refine.model.RefineModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class PromoteView2 extends PromoteView
   {
      
      protected var secondWarn:Boolean = false;
      
      protected var currentPromoteVo:EquipmentPromote2Vo;
      
      protected var txtNew:TextField;
      
      protected var txtTop:TextField;
      
      public function PromoteView2()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         onePageNum = 4;
         this.moduleName = "refine";
         mainPanel = getMovieClip("promote_panel");
         this.addChild(mainPanel);
         createText();
         setButton();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var propBody3:PropBody;
         var data:Object;
         var delaySend:*;
         var delaySend2:*;
         var e:MoonEvent = param1;
         if(e.currentTarget == szQhBtn)
         {
            szQhBtn.currentPage = 1 - szQhBtn.currentPage;
            setShowAttr(szQhBtn.currentPage);
            return;
         }
         if(propMessage.propBodys[1].prop == null)
         {
            return;
         }
         if(hasItem == false)
         {
            CreateComponent.createAutoWarnBar("道具不足");
            return;
         }
         propBody3 = propMessage.propBodys[3];
         if(!this.canSendEvent(propBody3))
         {
            CreateComponent.createAutoWarnBar("请放入旧装备");
            return;
         }
         if(targetItemVo)
         {
            delaySend = function():void
            {
               if(szQhBtn.currentPage == 1)
               {
                  data.type = 1;
                  againSure(0,Unify.tip(325,currentPromoteVo.promoteTicket)).backFunction = delaySend2;
               }
               else
               {
                  delaySend2();
               }
            };
            delaySend2 = function():void
            {
               newDispatchEvent("CLICK_PROMOTE",data);
            };
            data = {
               "type":0,
               "entityId":targetItemVo.entityId,
               "entityId2":propBody3.prop.itemVo.entityId
            };
            if(secondWarn)
            {
               this.againSure(361,"旧装备有强化等级，确定要重铸吗？").backFunction = delaySend;
            }
            else
            {
               delaySend();
            }
         }
      }
      
      private function setShowAttr(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc5_:Prop = null;
         var _loc4_:Prop = null;
         var _loc2_:Prop = null;
         if(param1 == 0)
         {
            _loc3_ = RefineModelManager.getIns().getPromteProperts(currentPromoteVo.cloneToObject(),propMessage.propBodys[1].prop.equipmentVo,targetItemVo.level);
            setText(_loc3_);
         }
         else
         {
            _loc5_ = propMessage.propBodys[3].prop;
            _loc4_ = comPropBody.prop;
            _loc2_ = propMessage.propBodys[1].prop;
            _loc3_ = RefineModelManager.getIns().getPromte2Properts(_loc5_,_loc4_,_loc2_);
            setText(_loc3_);
         }
      }
      
      override protected function createText() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         txts = new Vector.<TextField>();
         var _loc2_:TextField = CreateComponent.createTextField(274,342,152,27,"center",20,16711680);
         mainPanel.addChild(_loc2_);
         txts.push(_loc2_);
         _loc2_ = CreateComponent.createTextField(258,372,175,23,"center",16,16776960);
         mainPanel.addChild(_loc2_);
         txts.push(_loc2_);
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            _loc3_ = 125 + int(_loc4_ % 2) * 230;
            _loc1_ = 398 + int(_loc4_ / 2) * 25;
            _loc2_ = CreateComponent.createTextField(_loc3_,_loc1_,210,23,"left",15,16777164);
            mainPanel.addChild(_loc2_);
            txts.push(_loc2_);
            _loc4_++;
         }
         createTextField(199,562,216,22,"right",16,16763904,false,0,"释罗及其以上装备才能使用旧装备参与重铸");
         txtNew = this.createTextField(212,471,216,23,"left",16,0,false);
         txtTop = this.createTextField(166,228,5,22,"center",16);
      }
      
      override protected function setText(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:TextField = null;
         var _loc2_:String = null;
         _loc4_ = 0;
         while(_loc4_ < txts.length)
         {
            _loc3_ = txts[_loc4_];
            _loc3_.text = "";
            _loc4_++;
         }
         if(param1)
         {
            txts[0].htmlText = TipsManager.setColor(comPropBody.prop.Name,comPropBody.prop.Quality.color);
            txts[1].text = "装备属性变化";
            if(param1.length > 6)
            {
               this.alert(0,"装备属性不能超过6条");
               return;
            }
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               _loc3_ = txts[_loc4_ + 2];
               _loc2_ = param1[_loc4_];
               _loc3_.text = _loc2_;
               _loc4_++;
            }
         }
      }
      
      override protected function onOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(param1.target == btn_ts2)
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(324);
            _loc2_ = TipsManager.line(TipsManager.white(_loc2_),3);
            TipsManager.getIns().showSimple(_loc2_,btn_ts2);
         }
         else
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(114);
            _loc2_ = TipsManager.line(TipsManager.white(_loc2_),3);
            TipsManager.getIns().showSimple(_loc2_,getBtn("btn_ts"));
         }
      }
      
      override protected function createPropMessage() : void
      {
         var _loc1_:int = 0;
         propMessage = new PropMessage(getClass("handbook_propbody"),onePageNum,1,1,1);
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            propMessage.propBodys[_loc1_].x = mainPanel["prop_" + _loc1_].x;
            propMessage.propBodys[_loc1_].y = mainPanel["prop_" + _loc1_].y;
            propMessage.propBodys[_loc1_].addEvent();
            propMessage.propBodys[_loc1_].newAddEventListener("mouseOver",onMouseHandler);
            propMessage.propBodys[_loc1_].visible = false;
            if(_loc1_ == 0)
            {
               propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
            }
            else if(_loc1_ == 1)
            {
               propMessage.propBodys[_loc1_].newAddEventListener("click",onMouseHandler);
            }
            else if(_loc1_ == 3)
            {
               propMessage.propBodys[_loc1_].newAddEventListener("click",onMouseHandler);
            }
            _loc1_++;
         }
         comPropBody = propMessage.propBodys[0];
         comPropBody.resetPropBody(getMovieClip("red_propbody"));
         this.addChild(propMessage);
      }
      
      override protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc4_:ItemVo = null;
         var _loc5_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.filters.length > 0)
         {
            TipsManager.getIns().showSimple(TipsManager.white("请放入旧装备：" + _loc2_.prop.Name),_loc2_);
            return;
         }
         if(param1.type == "click" && _loc2_.prop.itemVo)
         {
            _loc4_ = (param1.currentTarget as PropBody).prop.itemVo;
            this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc4_.clone);
            hideOther();
            if(_loc4_ == targetItemVo)
            {
               _loc5_ = 0;
               while(_loc5_ < onePageNum)
               {
                  _loc3_ = propMessage.propBodys[_loc5_];
                  if(_loc5_ == 3 && canSendEvent(_loc3_))
                  {
                     this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc3_.prop.itemVo.clone);
                  }
                  removePropBody(_loc3_);
                  _loc5_++;
               }
               clearText();
            }
            removePropBody(_loc2_);
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      override protected function clearText() : void
      {
         hideOther();
         szQhBtn.currentPage = 0;
         setText(null);
         currentPromoteVo = null;
         txtTop.text = "";
      }
      
      override public function clearPropBody(param1:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         if(propMessage)
         {
            _loc3_ = 0;
            while(_loc3_ < onePageNum)
            {
               _loc2_ = propMessage.propBodys[_loc3_];
               if(_loc2_.prop)
               {
                  if(_loc3_ == 1)
                  {
                     this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
                  }
                  else if(_loc3_ == 3)
                  {
                     if(canSendEvent(_loc2_))
                     {
                        this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
                     }
                  }
                  if(comPropBody != _loc2_)
                  {
                     removePropBody(_loc2_);
                  }
                  else
                  {
                     removeComPropBody();
                  }
               }
               _loc3_++;
            }
         }
         clearText();
      }
      
      protected function canSendEvent(param1:PropBody) : Boolean
      {
         return param1.prop && param1.filters.length == 0;
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc9_:ItemVo = null;
         var _loc4_:PropBody = null;
         var _loc8_:ItemVo = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:uint = 0;
         var _loc6_:Array = null;
         if(ItemVoManager.getIns().getPropClass(param1.id) == 1)
         {
            return;
         }
         var _loc5_:EquipmentPromote2Vo = RefineModelManager.getIns().getEquipmentPromte2VoById(param1.id);
         if(_loc5_)
         {
            clearPropBody();
            currentPromoteVo = _loc5_;
            targetItemVo = param1;
            _loc4_ = propMessage.propBodys[1];
            if(_loc4_.prop)
            {
               _loc9_ = _loc4_.prop.itemVo.clone;
            }
            _loc4_.addPropByItemVo(param1,5,5);
            _loc4_.visible = true;
            this.newDispatchEvent("DELETE_BAG_PROP",{
               "itemVo":_loc9_,
               "id":param1.id,
               "entityId":param1.entityId
            });
            _loc4_ = propMessage.propBodys[2];
            _loc4_.visible = true;
            _loc8_ = new ItemVo();
            _loc8_.setItemIdNum(_loc5_.propId,0);
            _loc4_.addPropByItemVo(_loc8_,5,5);
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(_loc8_.id);
            _loc3_ = _loc5_.num;
            _loc7_ = uint(_loc2_ >= _loc3_ ? 16777215 : 16711680);
            hasItem = false;
            if(_loc2_ >= _loc3_)
            {
               hasItem = true;
            }
            _loc4_.addFenShu(_loc2_ + "/" + _loc3_,_loc7_);
            _loc4_ = propMessage.propBodys[0];
            _loc4_.visible = true;
            _loc8_ = new ItemVo();
            _loc8_.setItemIdNum(_loc5_.targetId,1);
            _loc4_.addPropByItemVo(_loc8_,5,5);
            _loc6_ = RefineModelManager.getIns().getPromteProperts(_loc5_.cloneToObject(),propMessage.propBodys[1].prop.equipmentVo,targetItemVo.level);
            setText(_loc6_);
            _loc4_ = propMessage.propBodys[3];
            _loc4_.visible = true;
            _loc4_.addPropByItemVo(new ItemVo(_loc5_.equipmentId),5,5);
            txtTop.text = _loc4_.prop.Name;
            this.imageIsGray(_loc4_,true);
         }
         else if(currentPromoteVo)
         {
            if(param1.id == currentPromoteVo.equipmentId)
            {
               if(param1.inlayInfo.length > 0)
               {
                  CreateComponent.createAutoWarnBar("旧装备有宝石不可用来重铸！");
                  return;
               }
               secondWarn = param1.level > 0;
               _loc4_ = propMessage.propBodys[3];
               if(canSendEvent(_loc4_))
               {
                  _loc9_ = _loc4_.prop.itemVo.clone;
               }
               txtTop.text = "";
               this.imageIsGray(_loc4_,false);
               _loc4_.visible = true;
               _loc4_.addPropByItemVo(param1,5,5);
               this.newDispatchEvent("DELETE_BAG_PROP",{
                  "itemVo":_loc9_,
                  "id":param1.id,
                  "entityId":param1.entityId
               });
               this.updateText();
            }
            else
            {
               CreateComponent.createAutoWarnBar("请放入正确的旧装备");
            }
         }
         else
         {
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(474));
         }
         if(currentPromoteVo && currentPromoteVo.promoteTicket > 0 && propMessage.propBodys[3].prop)
         {
            showOther();
            txtNew.text = Unify.tip(323,currentPromoteVo.promoteTicket);
         }
      }
      
      private function showOther() : void
      {
         Unify.show(txtNew,szQhBtn,btn_ts2);
      }
      
      private function hideOther() : void
      {
         Unify.hide(txtNew,szQhBtn,btn_ts2);
         szQhBtn.currentPage = 0;
         if(currentPromoteVo && propMessage.propBodys[1].prop)
         {
            updateText();
         }
      }
      
      private function updateText() : void
      {
         setShowAttr(szQhBtn.currentPage);
      }
   }
}

