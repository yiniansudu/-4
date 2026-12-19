package modules.refine.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentPromoteVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.refine.model.RefineModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class PromoteView extends CompoundView
   {
      
      protected var targetItemVo:ItemVo;
      
      protected var txts:Vector.<TextField>;
      
      protected var hasItem:Boolean = false;
      
      protected var szQhBtn:McMoreButton;
      
      protected var btn_ts2:SimpleButton;
      
      public function PromoteView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         onePageNum = 3;
         this.moduleName = "refine";
         mainPanel = getMovieClip("promote_panel");
         this.addChild(mainPanel);
         createText();
         setButton();
         szQhBtn.buttonmc.visible = false;
         btn_ts2.visible = false;
      }
      
      protected function setButton() : void
      {
         getBtn("btn_ts").addEventListener("mouseOver",onOver);
         createMcButton("btn_sz");
         szQhBtn = createMcMoreButton("btn_sz_qh",mainPanel);
         btn_ts2 = getBtn("btn_ts2");
         btn_ts2.addEventListener("mouseOver",onOver);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(propMessage.propBodys[1].prop == null)
         {
            return;
         }
         if(hasItem == false)
         {
            CreateComponent.createAutoWarnBar("道具不足");
            return;
         }
         if(targetItemVo)
         {
            _loc2_ = {"entityId":targetItemVo.entityId};
            this.newDispatchEvent("CLICK_PROMOTE",_loc2_);
         }
      }
      
      protected function createText() : void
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
         createTextField(199,562,216,22,"right",16,16763904,false,0,"烛时及以上装备才能进行重铸");
      }
      
      protected function setText(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TextField = null;
         _loc3_ = 0;
         while(_loc3_ < txts.length)
         {
            _loc2_ = txts[_loc3_];
            _loc2_.text = "";
            _loc3_++;
         }
         if(param1)
         {
            txts[0].htmlText = TipsManager.setColor(comPropBody.prop.Name,comPropBody.prop.Quality.color);
            txts[1].text = "装备属性变化";
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               txts[_loc3_ + 2].text = param1[_loc3_];
               _loc3_++;
            }
         }
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(114);
         _loc2_ = TipsManager.line(TipsManager.white(_loc2_),3);
         TipsManager.getIns().showSimple(_loc2_,getBtn("btn_ts"));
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
            _loc1_++;
         }
         comPropBody = propMessage.propBodys[0];
         comPropBody.resetPropBody(getMovieClip("red_propbody"));
         this.addChild(propMessage);
      }
      
      override protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         super.onMouseHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            _loc3_ = 0;
            while(_loc3_ < onePageNum)
            {
               removePropBody(propMessage.propBodys[_loc3_]);
               _loc3_++;
            }
            setText(null);
         }
      }
      
      override protected function clearText() : void
      {
         setText(null);
      }
      
      override public function clearPropBody(param1:Boolean = false) : void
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
                  if(i == 1)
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
         clearText();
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
         var _loc5_:EquipmentPromoteVo = RefineModelManager.getIns().getEquipmentPromteVoById(param1.id);
         if(_loc5_)
         {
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
         }
         else
         {
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(115));
         }
      }
      
      override public function dispose() : void
      {
         if(btn_ts2)
         {
            getBtn("btn_ts").removeEventListener("mouseOver",onOver);
            btn_ts2.removeEventListener("mouseOver",onOver);
         }
         super.dispose();
      }
   }
}

