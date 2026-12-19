package modules.dragonBoat.view
{
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.dragonBoat.model.DragonBoatManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class DragonBoatRewardView extends BasicView
   {
      
      private var propMessage:PropMessage;
      
      private var txt:TextField;
      
      private var rIds:Array = [];
      
      private var btnmcs:Array = [];
      
      public var id:int;
      
      public function DragonBoatRewardView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McButton = null;
         this.moduleName = "dragonBoat";
         mainPanel = getMovieClip("reward_panel");
         this.addChild(mainPanel);
         txt = CreateComponent.createTextMultiline(335,417,308,80,"none",18);
         this.addChild(txt);
         this.createTitleText(333,387,310,"",243,"center",16,16698113,true);
         propMessage = createPropBodyMessage(371,200,3,3,38,0);
         this.addChild(propMessage);
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc1_ = this.createMcButton(null,null,"btn_lq_one");
            _loc1_.name = String(_loc3_);
            this.addChild(_loc1_.buttonmc);
            btnmcs.push(_loc1_);
            _loc2_.push(_loc1_.buttonmc);
            _loc3_++;
         }
         Unify.displayRank(_loc2_,3,20,20,362,270);
      }
      
      public function addRemove(param1:McButton, param2:Boolean) : void
      {
         param1.removeEvent();
         param1.isButtonModel = param2;
         param1.buttonmc.gotoAndStop(param2 ? 1 : 4);
         if(param2)
         {
            param1.addEvent();
         }
      }
      
      public function addRemove2(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:McButton = null;
         _loc3_ = 0;
         while(_loc3_ < btnmcs.length)
         {
            _loc2_ = btnmcs[_loc3_];
            if(_loc2_.buttonmc.currentFrame == 1)
            {
               _loc2_.removeEvent();
               _loc2_.buttonIsEnabled(param1);
               if(param1)
               {
                  _loc2_.addEvent();
               }
            }
            _loc3_++;
         }
      }
      
      public function update(param1:Object) : void
      {
         var _loc12_:int = 0;
         var _loc16_:McButton = null;
         var _loc14_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:RewardVo = null;
         var _loc11_:ItemVo = null;
         id = param1.id;
         rIds = param1.rewardId.split(";");
         var _loc10_:Array = DragonBoatManager.getIns().reward;
         mainPanel.icon.visible = false;
         mainPanel.btn_lqjl.visible = true;
         var _loc8_:int = 0;
         _loc12_ = 0;
         while(_loc12_ < btnmcs.length)
         {
            _loc16_ = btnmcs[_loc12_];
            _loc16_.data = rIds[_loc12_];
            addRemove(_loc16_,true);
            _loc12_++;
         }
         _loc12_ = 0;
         while(_loc12_ < _loc10_.length)
         {
            _loc14_ = int(_loc10_[_loc12_]);
            _loc6_ = rIds.indexOf(String(_loc14_));
            if(_loc6_ >= 0)
            {
               _loc8_++;
               _loc16_ = btnmcs[_loc6_];
               addRemove(_loc16_,false);
            }
            _loc12_++;
         }
         if(_loc8_ == rIds.length)
         {
            mainPanel.icon.visible = true;
            mainPanel.btn_lqjl.visible = false;
         }
         mainPanel.title.gotoAndStop(param1.num);
         this.removePropBodyAll(propMessage);
         var _loc13_:Array = [];
         var _loc17_:Array = [];
         _loc12_ = 0;
         while(_loc12_ < rIds.length)
         {
            _loc9_ = ItemVoManager.getIns().getRewardById(rIds[_loc12_]);
            _loc13_.push(_loc9_.itemIds[0]);
            _loc17_.push(_loc9_.nums[0]);
            _loc12_++;
         }
         _loc12_ = 0;
         while(_loc12_ < _loc13_.length)
         {
            _loc11_ = new ItemVo();
            _loc11_.id = _loc13_[_loc12_];
            _loc11_.count = _loc17_[_loc12_];
            propMessage.propBodys[_loc12_].addPropByItemVo(_loc11_);
            _loc12_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc3_:* = param1.id / 10000000;
         _loc3_ = _loc3_ > 1 ? _loc3_ + "万" : int(_loc3_ * 10) + "千";
         var _loc7_:Boolean = DragonBoatManager.getIns().totalDistance >= param1.id;
         var _loc19_:Boolean = DragonBoatManager.getIns().myDevote >= param1.myDevote;
         var _loc18_:String = _loc7_ == true ? TipsManager.green("（已达到）") : TipsManager.red("（未达到）");
         var _loc15_:String = _loc19_ == true ? TipsManager.green("（已达到）") : TipsManager.red("（未达到）");
         var _loc5_:String = TipsManager.white("领取条件：");
         var _loc4_:String = TipsManager.white("龙舟达到：" + _loc3_ + "公里") + _loc18_;
         var _loc2_:String = TipsManager.white("我的贡献达到：" + param1.myDevote + "米") + _loc15_;
         txt.htmlText = _loc5_ + "<br>" + _loc4_ + "<br>" + _loc2_;
         btnIsMouseEnabled(getBtn("btn_lqjl"),false);
         addRemove2(false);
         if(_loc7_ && _loc19_)
         {
            btnIsMouseEnabled(getBtn("btn_lqjl"),true);
            addRemove2(true);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:McButton = param1.currentTarget as McButton;
         var _loc2_:int = rIds.indexOf(_loc3_.data);
         this.newDispatchEvent("event-click",{"index":_loc2_});
      }
      
      public function get indexs() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc3_:Array = [];
         var _loc2_:Array = DragonBoatManager.getIns().reward;
         _loc4_ = 0;
         while(_loc4_ < rIds.length)
         {
            _loc1_ = rIds[_loc4_];
            if(_loc2_.indexOf(_loc1_) == -1)
            {
               _loc3_.push(_loc4_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

