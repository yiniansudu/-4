package modules.stoneMelt.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.GemResolveVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class StoneMeltView extends BasicView
   {
      
      private var itemVos:Array = [];
      
      private var onePageNum:int = 25;
      
      private var propMessage:PropMessage;
      
      private var numPagebar:McTabBar;
      
      private var recordPage:int = 0;
      
      private var targetPropMessage:PropMessage;
      
      private var noStoneTxt:TextField;
      
      private var haveStoneTxt:TextField;
      
      private var moneyTxt:TextField;
      
      private var itemNumMc:MovieClip;
      
      private var itemCount:int = 9;
      
      public function StoneMeltView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "stoneJoinMelt";
         mainPanel = getMovieClip("melt_panel");
         itemNumMc = this.getMc("itemNumMc");
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         createPropMessage();
         createTargetProp();
         createText();
         searchStone();
         createNumPageBar();
      }
      
      private function createText() : void
      {
         moneyTxt = createTextField(199,487,100,30,"left",20,16763904);
         noStoneTxt = createTextField(154,396,297,30,"center",18,15181908);
         haveStoneTxt = CreateComponent.createTextField(120,0,240,50,"left",18,16750848);
         itemNumMc.addChild(haveStoneTxt);
         updateText();
         updateMoney();
      }
      
      private function updateText() : void
      {
         var _loc6_:int = 0;
         var _loc2_:PropBody = null;
         var _loc5_:GemResolveVo = null;
         var _loc4_:Array = null;
         noStoneTxt.text = haveStoneTxt.text = "";
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < itemCount)
         {
            _loc2_ = targetPropMessage.propBodys[_loc6_];
            if(_loc2_.hasProp)
            {
               _loc5_ = Unify.getObjByArray(ItemVoManager.getIns().gemResolveVos,"id",_loc2_.prop.ID) as GemResolveVo;
               _loc4_ = _loc5_.num.split(";");
               _loc1_ += Number(_loc4_[0]);
               _loc3_ += Number(_loc4_[_loc4_.length - 1]);
            }
            _loc6_++;
         }
         if(_loc1_ > 0)
         {
            haveStoneTxt.text = _loc1_ + "-" + _loc3_ + "个";
         }
         else
         {
            noStoneTxt.text = "请单击右边的宝石放入分解栏";
         }
         itemNumMc.visible = haveStoneTxt.text != "";
      }
      
      public function updateMoney() : void
      {
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(173000001);
         var _loc1_:int = 0;
         if(_loc2_)
         {
            _loc1_ = _loc2_.count;
         }
         moneyTxt.text = "" + _loc1_;
      }
      
      private function createTargetProp() : void
      {
         targetPropMessage = this.createPropBodyMessage(204,156,itemCount,3,14,14);
      }
      
      private function searchStone() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:int = 0;
         var _loc4_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            _loc1_ = ItemVoManager.getIns().getPropPropType(_loc2_.id);
            if(_loc1_ >= 200 && _loc1_ <= 299)
            {
               itemVos.push(_loc2_.clone);
            }
            _loc3_++;
         }
      }
      
      private function createPropMessage() : void
      {
         propMessage = new PropMessage(getClass("propBody"),onePageNum,5,6,7);
         this.addChild(propMessage);
         propMessage.x = 462;
         propMessage.y = 155;
      }
      
      private function createNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc1_:int = Math.ceil(itemVos.length / onePageNum);
         if(_loc1_ >= 2)
         {
            numPagebar = getNumMcTabBar(616,466,_loc1_);
            numPagebar.tabbarIndex = 0;
         }
         else
         {
            onNumTabBarHandler(null);
         }
      }
      
      public function updateBag() : void
      {
         this.removePropBodyAll(targetPropMessage);
         onNumTabBarHandler(null);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         if(numPagebar)
         {
            recordPage = numPagebar.tabbarIndex;
         }
         else
         {
            recordPage = 0;
         }
         var _loc2_:Array = Unify.getPartArray(recordPage,onePageNum,itemVos);
         removePropAll();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_[_loc3_]);
            propMessage.propBodys[_loc3_].addEvent();
            propMessage.propBodys[_loc3_].newAddEventListener("click",onMouseHandler);
            propMessage.propBodys[_loc3_].newAddEventListener("mouseOver",onMouseHandler);
            _loc3_++;
         }
         updateText();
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
         if(_loc2_.prop)
         {
            if(param1.type == "click")
            {
               TipsManager.getIns().removeTips();
               addTargetProp(_loc2_.prop.itemVo);
            }
            else if(param1.type == "mouseOver")
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
            }
         }
      }
      
      private function removeTargetProp(param1:PropBody) : void
      {
         var _loc2_:int = param1.prop.ID;
         var _loc3_:ItemVo = Unify.getObjByArray(itemVos,"id",_loc2_) as ItemVo;
         if(_loc3_)
         {
            _loc3_.count++;
         }
         else
         {
            _loc3_ = new ItemVo();
            _loc3_.setItemIdNum(_loc2_,1);
            itemVos.push(_loc3_);
         }
         param1.removeProp();
         this.removePropEvent(param1);
         onNumTabBarHandler(null);
      }
      
      private function addTargetProp(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         var _loc4_:ItemVo = param1.clone;
         _loc4_.count = 1;
         if(targetPropMessage.hasEmpty)
         {
            _loc3_ = 0;
            while(_loc3_ < itemCount)
            {
               _loc2_ = targetPropMessage.propBodys[_loc3_];
               this.removePropEvent(_loc2_);
               _loc3_++;
            }
            _loc2_ = targetPropMessage.nextEmpty;
            _loc2_.addPropByItemVo(_loc4_);
            param1 = Unify.getObjByArray(itemVos,"id",_loc4_.id) as ItemVo;
            param1.count--;
            if(param1.count == 0)
            {
               itemVos.splice(itemVos.indexOf(param1),1);
            }
            onNumTabBarHandler(null);
            this.addPropBodyEvent(targetPropMessage);
         }
         else
         {
            this.alert(0,"栏位已满");
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            TipsManager.getIns().removeTips();
            removeTargetProp(_loc2_);
         }
      }
      
      public function get data() : Object
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < itemCount)
         {
            _loc1_ = targetPropMessage.propBodys[_loc3_];
            if(_loc1_.hasProp)
            {
               _loc2_.push(_loc1_.prop.ID);
            }
            _loc3_++;
         }
         return {"eIds":_loc2_};
      }
      
      override public function dispose() : void
      {
         if(targetPropMessage)
         {
            propMessage.removeFromParent(true);
            targetPropMessage.removeFromParent(true);
            propMessage = null;
            targetPropMessage = null;
         }
         itemVos.length = 0;
         itemVos = null;
         super.dispose();
      }
   }
}

