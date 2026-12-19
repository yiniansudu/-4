package modules.refine.view
{
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class FuseView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var onePageNum:int = 4;
      
      protected var comPropBody:PropBody;
      
      protected var btnCompound:McButton;
      
      protected var isCanFuse:Boolean;
      
      protected var setTime:Number;
      
      public function FuseView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "refine";
         mainPanel = getMovieClip("fuse_panel");
         btnCompound = createMcButton("btn_hc");
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         createPropMessage();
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
            if(_loc1_ != 0 && _loc1_ != 3)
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
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click" && _loc2_.prop.itemVo)
         {
            this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
            removePropBody(_loc2_);
            removePropBody(comPropBody);
            removePropBody(propMessage.propBodys[3]);
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      public function addPropBody(param1:ItemVo) : void
      {
         var _loc8_:int = 0;
         var _loc2_:PropBody = null;
         var _loc5_:ItemVo = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:ItemVo = null;
         if(String(param1.id).substr(0,1) != "2")
         {
            CreateComponent.createAutoWarnBar("法宝或道具不能熔合");
            return;
         }
         if(propMessage.propBodys[1].prop != null && propMessage.propBodys[2].prop != null)
         {
            trace("都有准备了");
            return;
         }
         if(param1.inlayInfo.length > 0)
         {
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(106));
            return;
         }
         var _loc3_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param1.id);
         if(_loc3_.fuseItemId == -1)
         {
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(107));
            return;
         }
         if(propMessage.propBodys[1].prop != null)
         {
            if(param1.id != propMessage.propBodys[1].prop.ID)
            {
               CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(110));
               return;
            }
         }
         else if(propMessage.propBodys[2].prop != null)
         {
            if(param1.id != propMessage.propBodys[2].prop.ID)
            {
               CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(110));
               return;
            }
         }
         _loc8_ = 1;
         while(_loc8_ <= 2)
         {
            _loc2_ = propMessage.propBodys[_loc8_];
            if(_loc2_.prop == null)
            {
               param1.count = 1;
               _loc2_.addPropByItemVo(param1,5,5);
               _loc2_.visible = true;
               this.newDispatchEvent("DELETE_BAG_PROP");
               break;
            }
            _loc8_++;
         }
         if(propMessage.propBodys[1].prop != null && propMessage.propBodys[2].prop != null)
         {
            _loc2_ = propMessage.propBodys[3];
            _loc2_.visible = true;
            _loc5_ = new ItemVo();
            _loc5_.id = _loc3_.fuseItemId;
            _loc2_.addPropByItemVo(_loc5_,5,5);
            _loc4_ = _loc3_.fuseItemNum;
            _loc6_ = 0;
            _loc7_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc5_.id);
            if(_loc7_)
            {
               _loc6_ = _loc7_.count;
            }
            if(_loc6_ >= _loc4_)
            {
               _loc2_.addFenShu(_loc6_ + "/" + _loc4_);
               isCanFuse = true;
            }
            else
            {
               _loc2_.addFenShu(_loc6_ + "/" + _loc4_,16711680);
               isCanFuse = false;
            }
            _loc2_ = propMessage.propBodys[0];
            _loc2_.visible = true;
            _loc5_ = getFuseItemVo(propMessage.propBodys[1].prop,propMessage.propBodys[2].prop);
            _loc5_.id = param1.id;
            _loc5_.count = 1;
            _loc2_.addPropByItemVo(_loc5_,5,5);
         }
      }
      
      private function getFuseItemVo(param1:Prop, param2:Prop) : ItemVo
      {
         var _loc11_:int = 0;
         var _loc17_:Object = null;
         var _loc10_:int = 0;
         var _loc18_:Object = null;
         var _loc5_:String = null;
         var _loc21_:Number = NaN;
         var _loc3_:String = null;
         var _loc20_:Number = NaN;
         var _loc19_:Object = null;
         var _loc16_:String = null;
         var _loc4_:Number = NaN;
         var _loc7_:String = null;
         var _loc13_:Number = NaN;
         var _loc8_:Array = AttributeValue.getNameValuesNumber(param1.equipmentVo,param1.itemVo.level);
         var _loc6_:Array = AttributeValue.getNameValuesNumber(param2.equipmentVo,param2.itemVo.level);
         var _loc14_:int = param1.itemVo.level;
         var _loc12_:int = param2.itemVo.level;
         var _loc15_:int = _loc14_ > _loc12_ ? _loc14_ : _loc12_;
         var _loc9_:ItemVo = new ItemVo();
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc17_ = _loc8_[_loc11_];
            _loc10_ = 0;
            while(_loc10_ < _loc6_.length)
            {
               _loc18_ = _loc6_[_loc10_];
               if(_loc17_.name == _loc18_.name)
               {
                  _loc5_ = String(_loc17_.num);
                  _loc21_ = 0;
                  _loc3_ = String(_loc18_.num);
                  _loc20_ = 0;
                  if(_loc5_.split("%").length >= 2)
                  {
                     _loc21_ = Number(_loc5_.split("%")[0]);
                     _loc21_ = _loc21_ / 100;
                  }
                  else if(_loc5_.split("(").length >= 2)
                  {
                     _loc21_ = Number(_loc5_.split("(")[0]);
                  }
                  else
                  {
                     _loc21_ = int(_loc5_);
                  }
                  if(_loc3_.split("%").length >= 2)
                  {
                     _loc20_ = Number(_loc3_.split("%")[0]);
                     _loc20_ = _loc20_ / 100;
                  }
                  else if(_loc3_.split("(").length >= 2)
                  {
                     _loc20_ = Number(_loc3_.split("(")[0]);
                  }
                  else
                  {
                     _loc20_ = int(_loc3_);
                  }
                  _loc19_ = _loc14_ > _loc12_ ? _loc17_ : _loc18_;
                  _loc16_ = String(_loc19_.num);
                  _loc4_ = 0;
                  if(_loc16_.split("+").length >= 2)
                  {
                     _loc7_ = _loc16_.split("+")[1];
                     if(_loc7_.split("%").length >= 2)
                     {
                        _loc4_ = Number(_loc7_.split("%")[0]);
                        _loc4_ = _loc4_ / 100;
                     }
                     else if(_loc7_.split(")").length >= 2)
                     {
                        _loc4_ = Number(_loc7_.split(")")[0]);
                     }
                  }
                  _loc13_ = _loc21_ > _loc20_ ? _loc21_ : _loc20_;
                  _loc9_.level = _loc15_;
                  _loc9_[_loc17_.numName] = _loc13_ + _loc4_;
               }
               _loc10_++;
            }
            _loc11_++;
         }
         return _loc9_;
      }
      
      protected function removePropBody(param1:PropBody) : void
      {
         if(param1)
         {
            param1.removeProp();
            param1.visible = false;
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
                  if(i != 0 && i != 3 && isRemove == false)
                  {
                     this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",propBody.prop.itemVo.clone);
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
      }
      
      public function removeComPropBody() : void
      {
         clearTimeout(setTime);
         removePropBody(comPropBody);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         if(propMessage.propBodys[1].prop == null)
         {
            return;
         }
         if(comPropBody.prop)
         {
            if(isCanFuse == false)
            {
               CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(108));
               return;
            }
            _loc3_ = {};
            _loc3_.eIds = [];
            _loc4_ = 1;
            while(_loc4_ <= 2)
            {
               _loc2_ = propMessage.propBodys[_loc4_];
               _loc3_.eIds.push(_loc2_.prop.itemVo.entityId);
               _loc4_++;
            }
            this.newDispatchEvent("CLICK_COMPOUND",_loc3_);
         }
      }
      
      public function get removeSpirit() : int
      {
         return 0;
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
      
      override public function dispose() : void
      {
         clearPropBody();
         removePropAll();
         propMessage = null;
         super.dispose();
      }
   }
}

