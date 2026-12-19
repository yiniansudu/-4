package modules.wing.view
{
   import flash.display.DisplayObject;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import modules.wing.model.WingModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McRLPageBar;
   
   public class WingListView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var propNum:int = 5;
      
      protected var mcNumberBar:McRLPageBar;
      
      protected var wingVo:WingVo;
      
      public function WingListView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "wing";
         mainPanel = getMovieClip("list_panel");
         this.addChild(mainPanel);
         propMessage = createPropBodyMessage(183,166,propNum,1,0,6);
         initPropBodyRed();
         createChangePropBg();
         var _loc1_:int = ItemVoManager.getIns().wingVos.length / propNum;
         mcNumberBar = getMcNumberBar(_loc1_);
         onRLpageBar(null);
      }
      
      private function initPropBodyRed() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < propNum)
         {
            propMessage.propBodys[_loc1_].data = Unify.redPoint();
            _loc1_++;
         }
      }
      
      private function createChangePropBg() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < propNum)
         {
            propMessage.propBodys[_loc1_].resetPropBody(getMovieClip("newPropBg"),-5,-5);
            _loc1_++;
         }
         propMessage.propBodys[0].getPropBg().gotoAndStop(3);
      }
      
      public function initWing() : void
      {
         wingVo = WingModelManager.getIns().wingVos[0];
         createChangePropBg();
         sendWing();
      }
      
      public function update(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         wingVo = ItemVoManager.getIns().getWingVoById(param1);
         _loc3_ = 0;
         while(_loc3_ < propMessage.propBodys.length)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            if(_loc2_.prop)
            {
               if(_loc2_.prop.ID == wingVo.prevWingId)
               {
                  _loc2_.removeProp();
                  _loc2_.addProp(new Prop(wingVo.id));
               }
            }
            _loc3_++;
         }
         sendWing();
      }
      
      private function getMcNumberBar(param1:int) : McRLPageBar
      {
         var _loc4_:McRLPageBar = new McRLPageBar();
         var _loc3_:McButton = new McButton();
         _loc3_.buttonmc = getMovieClip("btn_up");
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = getMovieClip("btn_down");
         mainPanel.addChild(_loc3_.buttonmc);
         mainPanel.addChild(_loc2_.buttonmc);
         _loc3_.buttonmc.x = 191;
         _loc3_.buttonmc.y = 117;
         _loc2_.buttonmc.x = 191;
         _loc2_.buttonmc.y = 490;
         _loc4_.addMcItem(_loc3_,"remove");
         _loc4_.addMcItem(_loc2_,"add");
         _loc4_.maxValue = 8;
         _loc4_.totalPage = param1;
         _loc4_.initBtnRight();
         _loc4_.newAddEventListener("chage",onRLpageBar);
         return _loc4_;
      }
      
      public function onRLpageBar(param1:MoonEvent = null) : void
      {
         var _loc3_:DisplayObject = null;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:PropBody = null;
         var _loc6_:WingVo = null;
         removePropBodyAll(propMessage);
         _loc8_ = 0;
         while(_loc8_ < propMessage.propBodys.length)
         {
            _loc4_ = propMessage.propBodys[_loc8_];
            _loc4_.getPropBg().gotoAndStop(1);
            _loc3_ = DisplayObject(_loc4_.data);
            if(_loc4_.contains(_loc3_))
            {
               _loc4_.removeChild(_loc3_);
            }
            _loc8_++;
         }
         var _loc5_:Vector.<WingVo> = WingModelManager.getIns().wingVos;
         var _loc7_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < propNum)
         {
            _loc2_ = _loc8_ + (mcNumberBar.currentPage - 1) * propNum;
            if(_loc2_ < _loc5_.length)
            {
               _loc7_.push(_loc5_[_loc2_]);
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc4_ = propMessage.propBodys[_loc8_];
            _loc6_ = _loc7_[_loc8_];
            _loc4_.addProp(new Prop(_loc6_.id));
            this.updateRed(_loc4_,_loc6_);
            _loc8_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function updateRed(param1:PropBody, param2:WingVo) : void
      {
         var _loc4_:ItemVo = Unify.currPlayer.wingListVo.getWingItemVoById(param2.id);
         var _loc3_:DisplayObject = DisplayObject(param1.data);
         if(param1.contains(_loc3_))
         {
            param1.removeChild(_loc3_);
         }
         if(!_loc4_)
         {
            if(Unify.getItemNumById(param2.consumeItemId) >= param2.num)
            {
               param1.addChild(_loc3_);
            }
         }
      }
      
      public function selectByIndex(param1:int) : void
      {
         var _loc4_:int = Math.ceil(param1 / propNum);
         var _loc3_:int = param1 % propNum;
         mcNumberBar.currentPage = _loc4_;
         this.onRLpageBar();
         var _loc2_:PropBody = propMessage.propBodys[_loc3_];
         wingVo = ItemVoManager.getIns().getWingVoById(_loc2_.prop.ID);
         sendWing();
         selectLight(_loc2_);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            if(_loc2_.getPropBg().currentFrame != 3)
            {
               wingVo = ItemVoManager.getIns().getWingVoById(_loc2_.prop.ID);
               sendWing();
               selectLight(_loc2_);
            }
         }
      }
      
      private function selectLight(param1:PropBody) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < propNum)
         {
            propMessage.propBodys[_loc2_].getPropBg().gotoAndStop(1);
            _loc2_++;
         }
         param1.getPropBg().gotoAndStop(3);
      }
      
      protected function sendWing() : void
      {
         this.newDispatchEvent("SELECT_WING",wingVo);
      }
      
      override public function dispose() : void
      {
         propMessage.removeFromParent(true);
         propMessage = null;
         mcNumberBar.dispose();
         mcNumberBar = null;
         wingVo = null;
         super.dispose();
      }
   }
}

