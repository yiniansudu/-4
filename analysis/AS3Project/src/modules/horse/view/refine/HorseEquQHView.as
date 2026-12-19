package modules.horse.view.refine
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.horse.HorseEquRefineVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class HorseEquQHView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var onePageNum:int = 4;
      
      protected var comPropBody:PropBody;
      
      protected var btnCompound:McButton;
      
      protected var refineVo:HorseEquRefineVo;
      
      protected var text:TextField;
      
      protected var mustLevel:Boolean;
      
      protected var mustProp:Boolean;
      
      protected var currLevText:TextField;
      
      protected var currText:TextField;
      
      protected var nextLevText:TextField;
      
      protected var nextText:TextField;
      
      protected var _param:Object;
      
      protected var _btnCancel:SimpleButton;
      
      public function HorseEquQHView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "horse";
         onePageNum = 4;
         createView("qh_panel");
         btnCancel.x = btnAllDo.x;
         btnCancel.visible = false;
      }
      
      override protected function render() : void
      {
         btnCancel && stage.addChild(btnCancel);
      }
      
      public function get btnCancel() : SimpleButton
      {
         _btnCancel = this.getBtn("btn_cancel");
         return _btnCancel;
      }
      
      public function get btnAllDo() : SimpleButton
      {
         return this.getBtn("btn_allDo");
      }
      
      protected function createView(param1:String) : void
      {
         mainPanel = getMovieClip(param1);
         this.addChild(mainPanel);
         btnCompound = createMcButton("btn_go");
         text = getTextField(333,378,270,25,16777011,false,"center");
         if(param1 == "qh_panel")
         {
            currLevText = getTextField(247,242,152,25,16750848);
            currText = getTextField(247,269,200,100,16777011,true);
            nextLevText = getTextField(524,242,152,25,16750848);
            nextText = getTextField(524,269,200,100,16777011,true);
         }
         createPropMessage();
      }
      
      protected function getTextField(param1:int, param2:int, param3:int, param4:int, param5:uint = 16777011, param6:Boolean = false, param7:String = "left") : TextField
      {
         var _loc8_:TextField = null;
         if(param6 == true)
         {
            _loc8_ = CreateComponent.createTextMultiline(param1,param2,param3,param4,"none",16,param5);
         }
         else
         {
            _loc8_ = CreateComponent.createTextField(param1,param2,param3,param4,param7,16,param5);
         }
         mainPanel.addChild(_loc8_);
         return _loc8_;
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
            _loc1_++;
         }
         comPropBody = propMessage.propBodys[0];
         this.addChild(propMessage);
      }
      
      protected function removePropAll(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         if(propMessage)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               propMessage.propBodys[_loc2_].visible = false;
               if(param1)
               {
                  propMessage.propBodys[_loc2_].removeEvent();
                  propMessage.propBodys[_loc2_].newRemoveEventListener("mouseOver",onMouseHandler);
                  propMessage.propBodys[_loc2_].newRemoveEventListener("click",onMouseHandler);
               }
               _loc2_++;
            }
            propMessage.removePropAll();
         }
      }
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      public function addPropBody(param1:ItemVo) : void
      {
         var _loc7_:Prop = null;
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:ItemVo = null;
         var _loc10_:int = 0;
         var _loc4_:PropBody = null;
         var _loc5_:uint = 0;
         currLevText.text = "";
         nextLevText.text = "";
         currText.text = nextText.text = "";
         refineVo = ItemVoManager.getIns().getHorseEquRefineVoById(param1.id);
         mustProp = true;
         if(param1.level >= refineVo.itemIds.length)
         {
            removePropAll(false);
            text.text = "目前已经是最高等级无法再强化";
            btnCompound.buttonmc.visible = false;
            btnAllDo.visible = false;
            btnCancel.visible = false;
         }
         else
         {
            btnCompound.buttonmc.visible = true;
            btnAllDo.visible = true;
            _loc3_ = String(refineVo.itemIds[param1.level]).split(",");
            _loc6_ = String(refineVo.nums[param1.level]).split(",");
            _loc11_ = 0;
            while(_loc11_ < _loc3_.length)
            {
               _loc9_ = int(_loc3_[_loc11_]);
               _loc2_ = int(_loc6_[_loc11_]);
               _loc8_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc9_);
               _loc10_ = 0;
               if(_loc8_)
               {
                  _loc10_ = _loc8_.count;
               }
               _loc7_ = new Prop(_loc9_);
               _loc4_ = propMessage.propBodys[_loc11_ + 1];
               _loc4_.addProp(_loc7_,5,5);
               _loc4_.visible = true;
               _loc5_ = uint(_loc10_ >= _loc2_ ? 16777215 : 16711680);
               _loc4_.addFenShu(_loc10_ + "/" + _loc2_,_loc5_);
               if(_loc5_ == 16711680)
               {
                  mustProp = false;
               }
               _loc11_++;
            }
            text.text = "由" + param1.level + "级强化到" + (int(param1.level + 1)) + "级，需要消耗";
         }
         _loc7_ = new Prop(param1.id);
         _loc7_.itemVo = param1;
         comPropBody.visible = true;
         comPropBody.addProp(_loc7_,5,5);
         if(param1.level < refineVo.itemIds.length)
         {
            updateText(_loc7_);
         }
      }
      
      private function updateText(param1:Prop) : void
      {
         var _loc8_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:int = param1.itemVo.level;
         var _loc3_:Array = AttributeValue.getNameValues(param1.equipmentVo,_loc4_);
         var _loc2_:Array = AttributeValue.getNameValues(param1.equipmentVo,_loc4_ + 1);
         currLevText.text = "当前" + _loc4_ + "级";
         nextLevText.text = "强化后" + (int(_loc4_ + 1)) + "级";
         currText.text = nextText.text = "";
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc8_];
            currText.text += _loc6_.name + _loc6_.sign + _loc6_.num + "\n";
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               _loc5_ = _loc2_[_loc7_];
               if(_loc6_.name == _loc5_.name)
               {
                  _loc5_.num = String(_loc6_.num).split("(")[0] + "(" + String(_loc5_.num).split("(")[1];
               }
               _loc7_++;
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc8_];
            nextText.appendText(_loc6_.name + _loc6_.sign + _loc6_.num + "\n");
            _loc8_++;
         }
      }
      
      protected function removePropBody(param1:PropBody) : void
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
                  removePropBody(_loc1_);
               }
               _loc2_++;
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(checkProp)
         {
            this.newDispatchEvent("EQU_REFINE",_param);
         }
      }
      
      public function get checkProp() : Boolean
      {
         if(comPropBody.prop)
         {
            if(mustProp != false)
            {
               _param = {"hEntityId":HorseModelManager.getIns().currentHorse.horseItemVo.entityId};
               _param.part = comPropBody.prop.equipmentVo.part;
               return true;
            }
            CreateComponent.createAutoWarnBar("道具不足");
         }
         return false;
      }
      
      public function get param() : Object
      {
         return _param;
      }
      
      public function getPropNums() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:String = null;
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            if(_loc1_.prop)
            {
               _loc2_ = _loc1_.getNumTxtString();
               _loc3_.push({
                  "num":int(_loc2_.split("/")[1]),
                  "id":_loc1_.prop.ID
               });
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         super.removeFromParent(param1);
         _btnCancel && (_btnCancel.visible = false);
      }
      
      override public function dispose() : void
      {
         if(_btnCancel && _btnCancel.parent)
         {
            _btnCancel.parent.removeChild(_btnCancel);
            _btnCancel = null;
         }
         clearPropBody();
         removePropAll();
         propMessage = null;
         super.dispose();
      }
   }
}

