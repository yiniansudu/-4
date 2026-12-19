package com.ywxgame.controllers
{
   import controllers.UICommnd;
   import models.proxys.RequestProxy;
   import models.vo.module.FastBuyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.WarnBar;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FastBuyItemCmd extends UICommnd
   {
      
      private var data:Object;
      
      private var fastVo:FastBuyVo;
      
      private var mallVo:MallVo;
      
      private var itemId:int;
      
      private var money:int;
      
      private var count:int = 1;
      
      private var showTips:String = "";
      
      private var backFun:Function;
      
      private var cancelFunction:Function;
      
      private var params:Array;
      
      private var proxy:RequestProxy;
      
      private var errBackFunc:Function;
      
      public function FastBuyItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_FAST_BUY_ITEM";
         data = param1.getBody();
         proxy = new RequestProxy();
         backFun = data.backFun;
         cancelFunction = data.cancelFunction;
         params = data.params;
         itemId = data.itemId;
         fastVo = ItemVoManager.getIns().getConfigVoById(itemId,"FastBuy.xml") as FastBuyVo;
         if(fastVo == null)
         {
            Unify.alert(0,"快速购买时道具不足");
            Unify.log("快速购买表中未配置" + itemId);
            return;
         }
         mallVo = ItemVoManager.getIns().getConfigVoById(fastVo.mallId,"Mall.xml") as MallVo;
         money = mallVo.consumeYB;
         errBackFunc = data.errBackFunc;
         extractTips();
      }
      
      private function extractTips() : void
      {
         var _loc5_:int = Unify.getItemNumById(itemId);
         var _loc2_:int = int(data.totalNum || 1);
         count = _loc2_ - _loc5_;
         var _loc4_:Array = fastVo.describe.split("num");
         money *= count;
         switch(fastVo.numCount - 1)
         {
            case 0:
               showTips = _loc4_[0] + money + _loc4_[1];
               break;
            case 1:
               showTips = _loc4_[0] + money + _loc4_[1] + count + _loc4_[2];
               break;
            case 2:
               showTips = _loc4_[0] + _loc5_ + _loc4_[1] + money + _loc4_[2] + count + _loc4_[3];
               break;
            case 3:
               showTips = _loc4_[0] + _loc2_ + _loc4_[1] + _loc5_ + _loc4_[2] + money + _loc4_[3] + count + _loc4_[4];
         }
         var _loc1_:WarnBar = CreateComponent.createWarnBar(showTips,0);
         _loc1_.backFunction = onClickSure;
         _loc1_.cancelFunction = onClickCancel;
         _loc1_.setOtherData({
            "fontSize":18,
            "offx":20
         });
         var _loc3_:PropMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),1,1);
         _loc1_.addChild(_loc3_);
         _loc3_.x = 235;
         _loc3_.y = 235;
         if(fastVo.numCount == 1)
         {
            _loc3_.x = 270;
         }
         else if(fastVo.numCount == 2)
         {
            _loc3_.x = 280;
         }
         if(_loc3_.x + 60 > _loc1_.getTextX())
         {
            _loc3_.x = _loc1_.getTextX() - 65;
         }
         _loc3_.propBodys[0].addPropByItemVo(new ItemVo(itemId,0));
      }
      
      private function onClickCancel() : void
      {
         cancelFunction && cancelFunction();
      }
      
      private function onClickSure() : void
      {
         var _loc2_:Array = null;
         var _loc1_:int = mallVo.id;
         if(Unify.checkTicket(money))
         {
            _loc2_ = [{
               "id":_loc1_,
               "count":count
            }];
            proxy.buyMall({"buyList":_loc2_},buyBack,buyError);
         }
         else
         {
            errBackFunc && errBackFunc();
         }
      }
      
      private function buyError(param1:Object = null) : void
      {
         if(param1 && param1.code != 200 && errBackFunc != null)
         {
            errBackFunc.call(null,param1);
         }
         if(!param1 && errBackFunc != null)
         {
            errBackFunc.call(null,{});
         }
      }
      
      private function buyBack(param1:Object) : void
      {
         param1.items = param1.itemList;
         proxy.updateSaveData(param1);
         startBackFun();
      }
      
      private function startBackFun() : void
      {
         if(Boolean(backFun))
         {
            if(params)
            {
               if(params.length == 1)
               {
                  backFun(params[0]);
               }
               else if(params.length == 2)
               {
                  backFun(params[0],params[1]);
               }
               else if(params.length == 3)
               {
                  backFun(params[0],params[1],params[2]);
               }
            }
            else
            {
               backFun();
            }
         }
      }
   }
}

