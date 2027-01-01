package modules.refine.view
{
   import modules.utils.PercentText;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.UserModelManager;
   import models.vo.module.ComposeVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.refine.model.RefineModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McCheckBox;
   
   public class CompoundView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var onePageNum:int = 4;
      
      protected var comPropBody:PropBody;
      
      protected var btnCompound:McButton;
      
      protected var setTime:Number;
      
      public var removeId:int = -1;
      
      private var btnCheck:McCheckBox;
      
      private var addSucceed:MovieClip;
      
      private var composeVo:ComposeVo;
      
      public var btnBatch:SimpleButton;
      
      public function CompoundView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "refine";
         mainPanel = getMovieClip("compound_panel");
         addSucceed = addSucceed = getMc("addSucceed");
         btnCheck = getMcCheckBox("btn_gx");
         btnBatch = this.getBtn("btn_batch");
         btnBatch.visible = false;
         hideAddSuccend();
         btnCompound = createMcButton("btn_hc");
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         createPropMessage();
      }
      
      private function getMcCheckBox(param1:String) : McCheckBox
      {
         var _loc2_:McCheckBox = new McCheckBox();
         _loc2_.buttonmc = addSucceed[param1];
         _loc2_.addEvent();
         _loc2_.isButtonModel = true;
         _loc2_.newAddEventListener("event-down",onMoonHandler2);
         return _loc2_;
      }
      
      protected function createPropMessage() : void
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
            if(_loc1_ != 0)
            {
               propMessage.propBodys[_loc1_].newAddEventListener("click",onMouseHandler);
            }
            _loc1_++;
         }
         comPropBody = propMessage.propBodys[0];
         comPropBody.resetPropBody(getMovieClip("red_propbody"));
         this.addChild(propMessage);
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
               propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
               propMessage.propBodys[_loc1_].newRemoveEventListener("click",onMouseHandler);
               _loc1_++;
            }
            propMessage.removePropAll();
         }
      }
      
      public function removeAllProp() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            removePropBody(propMessage.propBodys[_loc1_]);
            _loc1_++;
         }
         clearText();
         TipsManager.getIns().removeTips();
      }
      
      protected function hideAddSuccend() : void
      {
         addSucceed.visible = false;
      }
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click" && _loc2_.prop.itemVo)
         {
            this.toBag(_loc2_);
            removePropBody(_loc2_);
            removePropBody(comPropBody);
            clearText();
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      public function get isCanCheck() : Boolean
      {
         return !propMessage.propBodys[1].prop;
      }
      
      public function addPropBody(param1:ItemVo) : void
      {
         var _loc7_:int = 0;
         var _loc2_:PropBody = null;
         var _loc6_:Boolean = false;
         var _loc5_:ItemVo = null;
         var _loc3_:Array = null;
         _loc7_ = 1;
         while(_loc7_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc7_];
            if(_loc2_.prop == null)
            {
               param1.count = 1;
               _loc6_ = Unify.getItemNumByVo(param1) == 0;
               if(_loc6_)
               {
                  param1.count = 0;
               }
               _loc2_.addPropByItemVo(param1,5,5);
               _loc2_.visible = true;
               this.imageIsGray(_loc2_.prop,_loc6_);
               this.newDispatchEvent("DELETE_BAG_PROP");
               break;
            }
            _loc7_++;
         }
         var _loc4_:Array = [];
         _loc7_ = 1;
         while(_loc7_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc7_];
            if(_loc2_.prop)
            {
               _loc4_.push(_loc2_.prop.ID);
            }
            _loc7_++;
         }
         _loc4_.sort();
         if(propMessage.propBodys[onePageNum - 1].prop)
         {
            composeVo = RefineModelManager.getIns().getComposeVoByIds(_loc4_.join(","));
            if(composeVo)
            {
               mainPanel.txt_lh.text = composeVo.consumeSpirit + "";
               mainPanel.txt_cgl.text = PercentText.ratio(composeVo.probability);
               _loc5_ = new ItemVo();
               _loc5_.id = composeVo.id;
               _loc5_.count = 1;
               if(String(_loc5_.id).substr(0,1) == "3")
               {
                  _loc3_ = getTimes();
                  _loc5_.time = _loc3_[0];
                  _loc5_.startTime = _loc3_[1];
               }
               comPropBody.addPropByItemVo(_loc5_,5,5);
               comPropBody.visible = true;
               addSucceed.visible = composeVo.probabilityItem > 0;
            }
         }
         else
         {
            clearText();
         }
         checkBatch();
      }
      
      protected function getTimes() : Array
      {
         var selectItemVo:ItemVo;
         var itemVo:ItemVo;
         var times:Array;
         var arr:Array = [];
         var i:int = 1;
         while(i < onePageNum)
         {
            itemVo = propMessage.propBodys[i].prop.itemVo;
            arr.push(itemVo);
            if(itemVo.time == -1)
            {
               selectItemVo = itemVo;
            }
            i = i + 1;
         }
         if(selectItemVo == null)
         {
            arr.sort((function():*
            {
               var onSort:Function;
               return onSort = function(param1:ItemVo, param2:ItemVo):Number
               {
                  return param2.time - param1.time;
               };
            })());
            selectItemVo = arr[0];
         }
         times = new Array(selectItemVo.time,selectItemVo.startTime);
         return times;
      }
      
      protected function removePropBody(param1:PropBody) : void
      {
         if(param1)
         {
            param1.removeProp();
            param1.visible = false;
            checkBatch();
         }
      }
      
      public function clearPropBody(param1:Boolean = false) : void
      {
         var i:int;
         var propBody:PropBody;
         var isRemove:Boolean = param1;
         if(propMessage)
         {
            i = 0;
            while(i < onePageNum)
            {
               propBody = propMessage.propBodys[i];
               if(propBody.prop)
               {
                  if(i != 0 && isRemove == false)
                  {
                     this.toBag(propBody);
                  }
                  if(comPropBody != propBody)
                  {
                     removePropBody(propBody);
                  }
                  else
                  {
                     setTime = setTimeout((function():*
                     {
                        var delay:Function;
                        return delay = function():void
                        {
                           removeComPropBody();
                        };
                     })(),1500);
                  }
               }
               i = i + 1;
            }
         }
         clearText();
      }
      
      public function removeComPropBody() : void
      {
         clearTimeout(setTime);
         removePropBody(comPropBody);
      }
      
      protected function clearText() : void
      {
         if(mainPanel.txt_lh)
         {
            mainPanel.txt_lh.text = "";
            mainPanel.txt_cgl.text = "";
         }
         hideAddSuccend();
      }
      
      protected function onMoonHandler2(param1:MoonEvent) : void
      {
         if(btnCheck.index == 1)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(composeVo.probabilityItem) == null)
            {
               CreateComponent.createAutoWarnBar("道具不足");
               btnCheck.index = 0;
               return;
            }
            mainPanel.txt_cgl.text = "100%";
         }
         else
         {
            mainPanel.txt_cgl.text = PercentText.ratio(composeVo.probability);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var data:Object;
         var isTip:Boolean;
         var i:int;
         var propBody:PropBody;
         var itemVo:ItemVo;
         var part:String;
         var index:int;
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         if(propMessage.propBodys[1].prop == null)
         {
            return;
         }
         if(propItemVos.length != 3)
         {
            this.alert(0,"材料不足");
            return;
         }
         if(comPropBody.prop)
         {
            data = {
               "itemId":comPropBody.prop.ID,
               "pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum
            };
            removeId = propMessage.propBodys[1].prop.ID;
            data.material = [];
            i = 1;
            while(i < onePageNum)
            {
               propBody = propMessage.propBodys[i];
               itemVo = propBody.prop.itemVo;
               if(itemVo.level >= 1)
               {
                  isTip = true;
               }
               if(itemVo.entityId != null)
               {
                  data.material.push(itemVo.entityId);
                  if(itemVo.id.toString().substr(0,1) == "2")
                  {
                     part = ItemVoManager.getIns().getPropPart(itemVo.id);
                     if(part == "weapon" || part == "weaponTwo")
                     {
                        index = int(data.material.indexOf(itemVo.entityId));
                        data.material.unshift(data.material.splice(index,1)[0]);
                     }
                  }
               }
               i = i + 1;
            }
            if(isTip == true)
            {
               warnBar = CreateComponent.createWarnBar("存在有强化等级的装备，你确定合成吗？\n  （合成后新装备强化等级为0）");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarn:Function;
                  return onWarn = function(param1:*):void
                  {
                     newDispatchEvent("CLICK_COMPOUND",data);
                  };
               })());
               return;
            }
            data["useProbabilityItem"] = btnCheck.index;
            this.newDispatchEvent("CLICK_COMPOUND",data);
         }
      }
      
      public function get removeSpirit() : int
      {
         return int(mainPanel.txt_lh.text);
      }
      
      public function get checkStone() : int
      {
         var _loc2_:ItemVo = null;
         var _loc1_:PropBody = propMessage.propBodys[1];
         if(_loc1_.prop)
         {
            if(_loc1_.prop.propType == 6)
            {
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc1_.prop.ID);
               if(_loc2_ && _loc2_.count >= 3)
               {
                  return _loc1_.prop.ID;
               }
            }
         }
         return -1;
      }
      
      public function get propItemVos() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Prop = null;
         var _loc1_:Array = [];
         _loc3_ = 1;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc3_].prop;
            if(getPropOk(_loc2_))
            {
               _loc1_.push(_loc2_.itemVo);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get succeedItem() : int
      {
         if(btnCheck.index == 1)
         {
            return composeVo.probabilityItem;
         }
         return 0;
      }
      
      private function checkBatch() : void
      {
         var _loc1_:Object = null;
         if(btnBatch)
         {
            _loc1_ = batchData;
            btnBatch.visible = _loc1_.can;
         }
      }
      
      public function get batchData() : Object
      {
         var _loc1_:PropVo = null;
         var _loc5_:int = 0;
         var _loc4_:PropVo = null;
         var _loc2_:Boolean = false;
         var _loc3_:Array = [];
         if(propMessage)
         {
            _loc5_ = 1;
            while(_loc5_ < onePageNum)
            {
               if(propMessage.propBodys[_loc5_].prop)
               {
                  _loc3_.push(propMessage.propBodys[_loc5_].prop.propVo);
               }
               _loc5_++;
            }
            if(_loc3_.length == 3)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc4_ = _loc3_[_loc5_];
                  if(_loc4_ && _loc4_.batch == 1)
                  {
                     _loc2_ = true;
                     _loc1_ = _loc4_;
                  }
                  _loc5_++;
               }
            }
         }
         return {
            "can":false,
            "propVo":_loc1_
         };
      }
      
      public function openClear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         _loc2_ = 1;
         while(_loc2_ < onePageNum)
         {
            if(propMessage.propBodys[_loc2_].prop)
            {
               _loc1_ = propMessage.propBodys[_loc2_];
               this.toBag(_loc1_);
               removePropBody(_loc1_);
               removePropBody(comPropBody);
            }
            _loc2_++;
         }
         clearText();
         TipsManager.getIns().removeTips();
      }
      
      public function getPropOk(param1:Prop) : Boolean
      {
         return param1 && param1.filters.length == 0;
      }
      
      public function toBag(param1:PropBody) : void
      {
         var _loc2_:ItemVo = null;
         if(getPropOk(param1.prop))
         {
            _loc2_ = param1.prop.itemVo.clone;
            _loc2_.count = 1;
            this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_);
         }
      }
      
      override public function dispose() : void
      {
         clearPropBody();
         removePropAll();
         propMessage = null;
         super.dispose();
      }
   }
}

