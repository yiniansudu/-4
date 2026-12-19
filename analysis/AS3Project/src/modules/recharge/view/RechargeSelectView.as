package modules.recharge.view
{
   import models.managers.RecordNewManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RechargeAddVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class RechargeSelectView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var btnmcs:Array = [];
      
      public var currId:int = -1;
      
      public function RechargeSelectView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McButton = null;
         this.moduleName = "recharge";
         mainPanel = getMovieClip("selectPanel");
         this.addChild(mainPanel);
         this.createTitleText(244,419,468,"",243);
         this.propMessage = this.createPropBodyMessage(300,231,4,4,43);
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = this.createMcButton(null,null,"btn_lq_one");
            _loc1_.name = String(_loc3_);
            this.addChild(_loc1_.buttonmc);
            btnmcs.push(_loc1_);
            _loc2_.push(_loc1_.buttonmc);
            _loc3_++;
         }
         Unify.displayRank(_loc2_,4,25,0,291,300);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         this.newDispatchEvent("GET_REWARD",{
            "id":currId,
            "index":_loc2_.name
         });
      }
      
      public function initData(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc5_:RechargeAddVo = null;
         var _loc3_:ItemVo = null;
         var _loc2_:McButton = null;
         currId = Number(param1.id);
         this.getMc("title").gotoAndStop(currId);
         var _loc7_:Vector.<RechargeAddVo> = ItemVoManager.getIns().rechargeAddVos;
         var _loc4_:Vector.<RechargeAddVo> = new Vector.<RechargeAddVo>();
         this.removePropBodyAll(propMessage);
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc6_];
            if(_loc5_.id == currId)
            {
               break;
            }
            _loc6_++;
         }
         if(_loc5_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_.itemIds.length)
            {
               _loc3_ = new ItemVo();
               _loc3_.id = _loc5_.itemIds[_loc6_];
               _loc3_.count = _loc5_.nums[_loc6_];
               if(_loc6_ < propMessage.propBodys.length)
               {
                  propMessage.propBodys[_loc6_].addPropByItemVo(_loc3_);
                  _loc2_ = btnmcs[_loc6_];
                  _loc2_.removeEvent();
                  _loc2_.addEvent();
                  _loc2_.buttonmc.gotoAndStop(1);
                  _loc2_.buttonIsEnabled(true);
               }
               _loc6_++;
            }
         }
         addPropBodyEvent(propMessage);
         this.show("btn_qblq");
         this.setData();
      }
      
      public function setData() : void
      {
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:McButton = null;
         var _loc4_:Object = RecordNewManager.getIns().rechargeAdd.giftList || {};
         var _loc3_:Array = _loc4_[currId] || [];
         if(_loc3_.length > 0)
         {
            _loc1_ = 0;
            _loc5_ = 0;
            while(_loc5_ < btnmcs.length)
            {
               _loc2_ = btnmcs[_loc5_];
               if(_loc3_.indexOf(_loc5_) >= 0)
               {
                  _loc2_.removeEvent();
                  _loc2_.buttonIsEnabled(false);
                  _loc2_.buttonmc.gotoAndStop(4);
                  _loc1_++;
               }
               _loc5_++;
            }
            if(_loc1_ === btnmcs.length)
            {
               this.hide("btn_qblq");
            }
         }
      }
   }
}

