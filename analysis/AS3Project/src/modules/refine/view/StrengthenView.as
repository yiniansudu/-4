package modules.refine.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RefineVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.refine.model.RefineModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McProgressBar;
   
   public class StrengthenView extends BasicView
   {
      
      private var progress:McProgressBar;
      
      private var propMessage:PropMessage;
      
      private var onePageNum:int = 3;
      
      private var btnStrengthen:McButton;
      
      private var targetPropBody:PropBody;
      
      private var stonePropBody:PropBody;
      
      private var luckyPropBody:PropBody;
      
      private var limitTxt:TextField;
      
      private var effectExp:MovieClip;
      
      private var addExp:int;
      
      private var nextLevExp:Number = -1;
      
      private var timer:Timer;
      
      private var vo:ItemVo;
      
      public var isLuckySucceed:Boolean = false;
      
      public function StrengthenView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "refine";
         mainPanel = getMovieClip("strengthen_panel");
         progress = getMcProgress(mainPanel["mc_exp"]);
         btnStrengthen = createMcButton("btn_qh");
         progress.value = 0;
         limitTxt = CreateComponent.createTextField(220,467,233,24,"center",16,0,false);
         mainPanel.addChild(limitTxt);
         mainPanel.effect_exp_pt.gotoAndStop(1);
         mainPanel.effect_exp_xy.gotoAndStop(1);
         mainPanel.hit_area.addEventListener("mouseOver",onMouseOver);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(TipsManager.white(ItemVoManager.getIns().getTipsContentById(42)),mainPanel.hit_area);
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         createPropMessage();
      }
      
      private function createPropMessage() : void
      {
         var _loc1_:int = 0;
         propMessage = new PropMessage(getClass("handbook_propbody"),onePageNum,1,1,1);
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            propMessage.propBodys[_loc1_].x = mainPanel["prop_" + _loc1_].x;
            propMessage.propBodys[_loc1_].y = mainPanel["prop_" + _loc1_].y;
            propMessage.propBodys[_loc1_].addEvent();
            propMessage.propBodys[_loc1_].newAddEventListener("click",onMouseHandler);
            propMessage.propBodys[_loc1_].newAddEventListener("mouseOver",onMouseHandler);
            propMessage.propBodys[_loc1_].visible = false;
            _loc1_++;
         }
         targetPropBody = propMessage.propBodys[0];
         stonePropBody = propMessage.propBodys[1];
         luckyPropBody = propMessage.propBodys[2];
         targetPropBody.resetPropBody(getMovieClip("red_propbody"));
         this.addChild(propMessage);
      }
      
      private function removePropAll() : void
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
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
            removePropBody(_loc2_);
            TipsManager.getIns().removeTips();
            if(_loc2_ == targetPropBody)
            {
               progress.value = 0;
               mainPanel.txt_lh.text = "";
               mainPanel.txt_exp.text = "";
               mainPanel.txt_xyl.text = "";
            }
            if(targetPropBody.prop)
            {
               clacLucky(targetPropBody.prop.itemVo);
            }
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(targetPropBody.prop)
         {
            if(stonePropBody.prop == null)
            {
               CreateComponent.createAutoWarnBar("",3,11);
               return;
            }
            if(removeSpirit > UserModelManager.getIns().getCurretPlayerInfo().spirit)
            {
               CreateComponent.createAutoWarnBar("",3,37);
               return;
            }
            _loc2_ = {
               "entityId":targetPropBody.prop.itemVo.entityId,
               "pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum
            };
            if(stonePropBody.prop)
            {
               _loc2_.stoneId = stonePropBody.prop.ID;
            }
            if(luckyPropBody.prop)
            {
               _loc2_.luckyId = luckyPropBody.prop.ID;
            }
            if(targetPropBody.prop.itemVo.data)
            {
               _loc2_.pNum = targetPropBody.prop.itemVo.data.pNum;
               _loc2_.part = targetPropBody.prop.itemVo.data.part;
            }
            LocalHold.show("添加强化概率: ");
            _loc2_.qhgl = 1;
            this.newDispatchEvent("CLICK_STRENGTHEN",_loc2_);
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,12);
         }
      }
      
      public function addPropBody(param1:ItemVo) : void
      {
         var _loc4_:ItemVo = null;
         var _loc2_:PropBody = null;
         var _loc3_:String = ItemVoManager.getIns().getPropItemType(param1.id);
         if(_loc3_ == "amulet" || _loc3_ == "fashion")
         {
            return;
         }
         if(_loc3_ == "equipment")
         {
            _loc2_ = propMessage.propBodys[0];
            showNextLextValue(param1);
         }
         else if(ItemVoManager.getIns().getPropVoById(param1.id).propType == 6)
         {
            _loc2_ = propMessage.propBodys[1];
         }
         else
         {
            if(ItemVoManager.getIns().getPropVoById(param1.id).propType != 7)
            {
               return;
            }
            _loc2_ = propMessage.propBodys[2];
         }
         if(_loc2_.prop)
         {
            _loc4_ = _loc2_.prop.itemVo;
            _loc2_.removeProp();
         }
         param1.count = 1;
         _loc2_.addPropByItemVo(param1,5,5);
         _loc2_.visible = true;
         if(targetPropBody.prop)
         {
            clacLucky(targetPropBody.prop.itemVo);
         }
         this.newDispatchEvent("DELETE_BAG_PROP",{
            "itemVo":_loc4_,
            "id":param1.id,
            "entityId":param1.entityId
         });
      }
      
      public function addMoreExp() : void
      {
         var _loc1_:Array = mainPanel.txt_exp.text.split("/");
         addExp += int([_loc1_[1]]) - int(_loc1_[0]);
      }
      
      private function showNextLextValue(param1:ItemVo) : void
      {
         var _loc7_:RefineVo = null;
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:* = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         _loc7_ = RefineModelManager.getIns().getRefineVoByLevel(param1.level + 1);
         if(_loc7_)
         {
            _loc2_ = _loc7_.refineValue.split(";");
            _loc6_ = _loc7_.consumeSpirit.split(";");
            _loc3_ = _loc7_.quality.split(";");
            _loc4_ = ItemVoManager.getIns().getPropQuality(param1.id,2);
            _loc9_ = 0;
            while(_loc9_ < _loc3_.length)
            {
               if(_loc3_[_loc9_] == _loc4_)
               {
                  _loc4_ = _loc9_;
                  break;
               }
               _loc9_++;
            }
            _loc8_ = int(_loc2_[_loc4_]);
            _loc5_ = int(_loc6_[_loc4_]);
            if(_loc8_ > 0)
            {
               progress.value = param1.intensifyExp / _loc8_;
               mainPanel.txt_lh.text = _loc5_ + "";
               mainPanel.txt_exp.text = param1.intensifyExp + "/" + _loc8_;
            }
            else
            {
               showLimit();
            }
         }
         else
         {
            showLimit();
         }
      }
      
      private function clacLucky(param1:ItemVo) : void
      {
         var _loc7_:RefineVo = null;
         var _loc2_:Array = null;
         var _loc4_:Array = null;
         var _loc6_:* = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:Number = NaN;
         var _loc3_:Number = 0;
         var _loc5_:Number = 0;
         _loc7_ = RefineModelManager.getIns().getRefineVoByLevel(param1.level + 1);
         btnStrengthen.buttonmc.visible = true;
         mainPanel.textMc.visible = true;
         if(_loc7_)
         {
            _loc2_ = _loc7_.refineValue.split(";");
            _loc4_ = _loc7_.quality.split(";");
            _loc6_ = ItemVoManager.getIns().getPropQuality(param1.id,2);
            _loc10_ = 0;
            while(_loc10_ < _loc4_.length)
            {
               if(_loc4_[_loc10_] == _loc6_)
               {
                  _loc6_ = _loc10_;
                  break;
               }
               _loc10_++;
            }
            _loc9_ = int(_loc2_[_loc6_]);
            if(luckyPropBody.prop)
            {
               _loc5_ = luckyPropBody.prop.propVo.attributV1;
            }
            if(stonePropBody.prop)
            {
               _loc3_ = stonePropBody.prop.propVo.attributV2 / _loc9_;
               addExp = stonePropBody.prop.propVo.attributV1;
            }
            if(_loc9_ > 0)
            {
               limitTxt.text = "";
               _loc8_ = Math.ceil(_loc3_ * (1 + _loc5_) * 100);
               if(_loc8_ > 100)
               {
                  _loc8_ = 100;
               }
               mainPanel.txt_xyl.text = _loc8_ + "%";
            }
            else
            {
               showLimit();
            }
         }
         else
         {
            showLimit();
         }
      }
      
      private function showLimit() : void
      {
         clearAttribute();
         mainPanel.textMc.visible = false;
         btnStrengthen.buttonmc.visible = false;
         limitTxt.text = "当前装备强化等级已达到上限";
      }
      
      private function clearAttribute() : void
      {
         progress.value = 0;
         mainPanel.txt_lh.text = "";
         mainPanel.txt_xyl.text = "";
         mainPanel.txt_exp.text = "";
      }
      
      private function removePropBody(param1:PropBody) : void
      {
         param1.removeProp();
         param1.visible = false;
      }
      
      public function clearPropBody() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(propMessage)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = propMessage.propBodys[_loc2_];
               if(_loc1_.prop)
               {
                  this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc1_.prop.itemVo.clone);
                  removePropBody(_loc1_);
               }
               _loc2_++;
            }
         }
         clearAttribute();
      }
      
      public function get removeSpirit() : int
      {
         return int(mainPanel.txt_lh.text);
      }
      
      public function update(param1:ItemVo) : void
      {
         this.vo = param1;
         playEffectExp();
         removePropBody(stonePropBody);
         removePropBody(luckyPropBody);
         removePropBody(targetPropBody);
         targetPropBody.addPropByItemVo(param1,5,5);
         targetPropBody.visible = true;
         if(isLuckySucceed)
         {
            if(timer)
            {
               timer.removeEventListener("timer",onTimer);
               timer = null;
            }
            nextLevExp = -1;
            timer = new Timer(50);
            timer.addEventListener("timer",onTimer);
            timer.start();
         }
         else
         {
            showNextLextValue(param1);
         }
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         var _loc7_:RefineVo = null;
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:* = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         if(nextLevExp == -1)
         {
            progress.value += 0.1;
         }
         if(progress.value >= 1 && nextLevExp == -1)
         {
            nextLevExp = 0;
            progress.value = 0;
         }
         if(nextLevExp != -1)
         {
            _loc7_ = RefineModelManager.getIns().getRefineVoByLevel(vo.level + 1);
            if(_loc7_)
            {
               _loc2_ = _loc7_.refineValue.split(";");
               _loc6_ = _loc7_.consumeSpirit.split(";");
               _loc3_ = _loc7_.quality.split(";");
               _loc4_ = ItemVoManager.getIns().getPropQuality(vo.id,2);
               _loc9_ = 0;
               while(_loc9_ < _loc3_.length)
               {
                  if(_loc3_[_loc9_] == _loc4_)
                  {
                     _loc4_ = _loc9_;
                     break;
                  }
                  _loc9_++;
               }
               _loc8_ = int(_loc2_[_loc4_]);
               _loc5_ = int(_loc6_[_loc4_]);
               if(_loc8_ > 0)
               {
                  nextLevExp += vo.intensifyExp / _loc8_ / 10;
                  progress.value = nextLevExp;
                  if(nextLevExp >= vo.intensifyExp / _loc8_)
                  {
                     timer.removeEventListener("timer",onTimer);
                     timer = null;
                     showNextLextValue(vo);
                  }
               }
               else
               {
                  timer.removeEventListener("timer",onTimer);
                  timer = null;
                  showLimit();
               }
            }
            else
            {
               timer.removeEventListener("timer",onTimer);
               timer = null;
               showLimit();
            }
         }
      }
      
      private function playEffectExp() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         if(isLuckySucceed)
         {
            effectExp = mainPanel.effect_exp_xy;
         }
         else
         {
            effectExp = mainPanel.effect_exp_pt;
         }
         var _loc3_:Array = [];
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            effectExp["num" + _loc4_].visible = false;
            _loc3_.push(effectExp["num" + _loc4_]);
            _loc4_++;
         }
         var _loc2_:Array = String(addExp).split("");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_[_loc4_].visible = true;
            _loc1_ = int(_loc2_[_loc4_]) + 1;
            _loc3_[_loc4_].gotoAndStop(_loc1_);
            _loc4_++;
         }
         effectExp.gotoAndPlay(1);
         addExp = 0;
      }
      
      override public function dispose() : void
      {
         mainPanel.hit_area.removeEventListener("mouseOver",onMouseOver);
         clearPropBody();
         removePropAll();
         propMessage = null;
         super.dispose();
      }
   }
}

