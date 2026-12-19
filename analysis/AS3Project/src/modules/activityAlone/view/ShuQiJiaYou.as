package modules.activityAlone.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.RecordNewManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.mall.model.MallModelManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class ShuQiJiaYou extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      protected var btnBuy:McMoreButton;
      
      protected var propMessage2:PropMessage;
      
      protected var mallVo:MallVo;
      
      protected var proxy:RequestProxy;
      
      public function ShuQiJiaYou()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.setMainPanel();
         super.render();
         this.setView();
      }
      
      protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("shuQiJiaYou");
      }
      
      override protected function initView() : void
      {
         super.initView();
         btnGetReward = createMcMoreButton("btn_getReward");
         btnBuy = createMcMoreButton("btn_buy");
      }
      
      protected function setActiveId() : void
      {
         setConfigVo(CommonConfig.shuQiJiaYouId);
      }
      
      protected function setView() : void
      {
         initView();
         setActiveId();
         createProp();
         createText();
      }
      
      protected function createText() : void
      {
         var _loc1_:TextField = createTitleText(342,538,252,"",0,"center",20,16764949,true);
         _loc1_.text = Unify.getEndTime(vo);
         _loc1_ = createTitleText(379,432,178,"",0,"center",18);
         _loc1_.text = mallVo.consumeYB + "点券，限购1次";
         _loc1_ = this.createtTitleTextMultiline(246,130,436,90,"",1,20,16777215,true);
         _loc1_.htmlText = TipsManager.align(Unify.tip(471));
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         if(_loc2_ == btnGetReward)
         {
            callGetReward();
         }
         else
         {
            buyMall();
         }
      }
      
      private function buyMall() : void
      {
         var price:Number = mallVo.consumeYB;
         if(Unify.checkGem(price))
         {
            this.againSure(0,"你确定花费" + price + "点券购买 ？").backFunction = function():void
            {
               proxy = new RequestProxy();
               proxy.buySpecialItem({"buyList":[{
                  "id":mallVo.id,
                  "count":1
               }]},buyCallBack);
            };
         }
      }
      
      private function buyCallBack(param1:*) : void
      {
         Unify.updateLimit(param1);
         proxy.updateSaveData({"items":param1.itemList});
         updateItem();
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getActivityById(param1);
         mallVo = MallModelManager.getIns().getMallVoById(Number(vo.childId));
         _data = {"activeId":param1};
         updateItem();
      }
      
      override public function updateItem() : void
      {
         if(RecordNewManager.getIns().activeList[Unify.rid + "_" + vo.id] == 1)
         {
            if(btnGetReward)
            {
               removeMcBtnEvent(btnGetReward);
               btnGetReward.buttonmc.gotoAndStop(4);
            }
         }
         if(MallModelManager.getIns().getNumLimit(mallVo) == 0)
         {
            removeMcBtnEvent(btnBuy);
            btnBuy.buttonmc.gotoAndStop(4);
         }
      }
      
      protected function createProp() : void
      {
         var _loc6_:int = 0;
         var _loc3_:ItemVo = null;
         propMessage = this.createPropBodyMessage(400,230,4,4,20);
         propMessage2 = this.createPropBodyMessage(400,365,4,4,20);
         var _loc5_:RewardVo = Unify.vo(vo.rewardId,"Reward.xml");
         var _loc4_:int = int(_loc5_.itemIds.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = new ItemVo(_loc5_.itemIds[_loc6_],_loc5_.nums[_loc6_]);
            propMessage.propBodys[_loc6_].addPropByItemVo(_loc3_);
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
         var _loc1_:Array = mallVo.giveId.split(";");
         var _loc2_:Array = mallVo.giveNum.split(";");
         _loc1_.unshift(mallVo.itemId);
         _loc2_.unshift(1);
         _loc4_ = int(_loc1_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = new ItemVo(_loc1_[_loc6_],_loc2_[_loc6_]);
            propMessage2.propBodys[_loc6_].addPropByItemVo(_loc3_);
            _loc6_++;
         }
         addPropBodyEvent(propMessage2);
      }
      
      override public function dispose() : void
      {
         if(propMessage2)
         {
            removePropBodyAll(propMessage2);
            propMessage2 = null;
            proxy = null;
            mallVo = null;
         }
         super.dispose();
      }
   }
}

