package models.proxys
{
   import com.game.net.AssetManager;
   import controllers.SecondPassWordCmd;
   import flash.display.MovieClip;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.ClickRoleHead;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ShopVo;
   import modules.shop.model.ShopModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.WarnBar;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class RequestProxy extends Proxy
   {
      
      protected var countdown:int = 10;
      
      protected var asset:AssetManager = AssetManager.getIns();
      
      protected var playerInfo:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
      
      protected var delayObject:Object = {};
      
      public function RequestProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function sendMessageSPWByType(param1:String, param2:Function, param3:Object, param4:Boolean = false, param5:* = null) : void
      {
         if(param4)
         {
            sendMessageSPW(param1,param2,param3);
         }
         else
         {
            sendMessage(param1,param2,param3);
         }
      }
      
      public function sendMessageSPW(param1:String, param2:Function, param3:Object = null, param4:* = null) : void
      {
         if(SecondPassWordCmd.doSecond(param1,param3,param2))
         {
            sendMessage(param1,param2,param3,param4);
         }
      }
      
      public function sendSPWByCb(param1:* = null) : void
      {
         if(SecondPassWordCmd.doSecond(null,{},null,param1))
         {
            param1();
         }
      }
      
      public function sendMessage(param1:String, param2:Function, param3:Object = null, param4:* = null) : void
      {
         if(param3 == null)
         {
            param3 = {};
         }
         delayObject["route"] = param1;
         delayObject["data"] = param3;
         delayObject["backFun"] = param2;
         delayObject["allwayCallBack"] = param4;
         if(pauseMessage(param1))
         {
            this.alert(0,"功能优化中");
            return;
         }
         this.sendHandler();
      }
      
      private function checkCallBack(param1:Boolean) : void
      {
         if(param1)
         {
            this.sendHandler();
         }
         else
         {
            this.alert(0,"输入内容有敏感词");
         }
      }
      
      private function sendHandler() : void
      {
         var _loc1_:RequestVO = new RequestVO(delayObject["route"],delayObject["data"],delayObject["backFun"]);
         _loc1_.allwayCallBack = delayObject["allwayCallBack"];
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      public function pauseMessage(param1:String) : Boolean
      {
         return false;
      }
      
      public function hasInputMessage(param1:String) : Boolean
      {
         switch(param1)
         {
            case "league.leagueHandler.chatInLeague":
            case "scene.leagueHandler.updateLeagueName":
            case "scene.leagueHandler.changeAnnouncement":
            case "scene.leagueHandler.createLeague":
            case "league.leagueHandler.changeInviteNotice":
            case "scene.socialHandler.setDescirbe":
            case "scene.socialHandler.chat":
            case "scene.animalHandler.changeAnimalName":
               break;
            default:
               return false;
         }
         return true;
      }
      
      public function openModule(param1:String, param2:Object = null, param3:Boolean = false) : void
      {
         if(param3)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
         if(param1 == "CMD_CREATE_ACTIVITY")
         {
            facade.sendNotification(param1,param2);
         }
         else if(param1 == "dungeon")
         {
            this.goFight(Number(param2));
         }
         else
         {
            facade.sendNotification("CMD_CREATE_MODULE",param2,param1);
         }
      }
      
      public function alert(param1:int = 0, param2:String = "") : void
      {
         var _loc3_:String = null;
         if(param1 > 0)
         {
            _loc3_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc3_ = param2;
         }
         CreateComponent.createAutoWarnBar(_loc3_);
      }
      
      public function againSure(param1:int = 0, param2:String = "", param3:Boolean = false) : WarnBar
      {
         var _loc4_:String = null;
         if(param1 > 0)
         {
            _loc4_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc4_ = param2;
         }
         return CreateComponent.createWarnBar(_loc4_,param1,param3);
      }
      
      public function buyMall(param1:Object, param2:Function, param3:Function = null) : void
      {
         if(SecondPassWordCmd.doSecond("scene.mallHandler.buyItem",param1,param2,null,param3))
         {
            sendMessage("scene.mallHandler.buyItem",param2,param1,param3);
         }
      }
      
      public function buySpecialItem(param1:Object, param2:Function) : void
      {
         if(SecondPassWordCmd.doSecond("scene.mallHandler.buySpecialItem",param1,param2))
         {
            sendMessage("scene.mallHandler.buySpecialItem",param2,param1);
         }
      }
      
      public function buyShop(param1:Object) : void
      {
         sendMessage("scene.itemHandler.generalShop",backBuyShop,param1);
      }
      
      protected function backBuyShop(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:Array = null;
         var _loc2_:ShopVo = ShopModelManager.getIns().getShopVoById(param1.goodsId);
         if(_loc2_.changeID != "-1" && !param1.hasOwnProperty("removeItems"))
         {
            _loc5_ = 1;
            if(param1["addItem"])
            {
               _loc5_ = int(param1.addItem.count || 1);
            }
            _loc4_ = _loc2_.changeID.split(";");
            _loc3_ = _loc2_.purchaseNum.split(";");
            param1["removeItems"] = [{
               "id":int(_loc4_[0]),
               "num":int(_loc3_[0]) * _loc5_
            }];
         }
         if(param1.goodsNum > 0)
         {
            RecordNewManager.getIns().shopBuyNum[param1.goodsId] = param1.goodsNum;
         }
         updateSaveData(param1);
      }
      
      public function updateSaveData(param1:Object) : void
      {
         if(param1.hasOwnProperty("removeItems"))
         {
            facade.sendNotification("CMD_REMOVE_PROP",param1);
         }
         if(param1.hasOwnProperty("spirit"))
         {
            ClickRoleHead.playerInfo.spirit = param1.spirit;
         }
         if(param1.hasOwnProperty("gem"))
         {
            ClickRoleHead.playerInfo.pointTicket = param1.gem;
         }
         facade.sendNotification("CMD_GET_REWARD",param1);
         facade.sendNotification("UPDATE_REWARD",param1);
      }
      
      public function getTimerCountDown(param1:String, param2:int) : ITime
      {
         param2 += 1;
         var _loc3_:ITime = TimeFactory.getIns().createTime(param1);
         if(_loc3_.time == 0)
         {
            _loc3_.setTimeStart(param2);
         }
         return _loc3_;
      }
      
      public function playEffect(param1:String, param2:String, param3:Object = null) : void
      {
         var _loc6_:Class = asset.getClass(param1,"effectPanel");
         var _loc4_:MovieClip = new _loc6_();
         var _loc5_:Object = {
            "label":param2,
            "effect":_loc4_,
            "other":param3
         };
         facade.sendNotification("OPEN_EFFECT",_loc5_);
      }
      
      public function saveToServer(param1:String, param2:String, param3:Function = null) : void
      {
         sendMessage("scene.playerHandler.saveClientStore",param3,{
            "key":param1,
            "value":param2
         });
      }
      
      public function useItem(param1:Object) : void
      {
         sendMessage("scene.playerHandler.useItem1",useItemBack,param1);
      }
      
      protected function useItemBack(param1:Object) : void
      {
         param1["removeItems"] = [{
            "id":param1.itemId,
            "num":1
         }];
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function fastBuyItem(param1:Object) : void
      {
         facade.sendNotification("CMD_FAST_BUY_ITEM",param1);
      }
      
      public function buyDungeonNum(param1:int, param2:Function = null) : void
      {
         var id:int = param1;
         var backCall:Function = param2;
         var callBallBuy:* = function(param1:Object):void
         {
            ClickRoleHead.playerInfo.pointTicket = param1.gem;
            vo.addCount();
            backCall && backCall();
         };
         var vo:LevelConfigVO = ItemVoManager.getIns().getLevelById(id);
         againSure(0,Unify.tip(403,vo.ticket)).backFunction = function():void
         {
            sendMessageSPW("scene.copyHandler.buyActDungeonCountDay",callBallBuy,{"id":id});
         };
      }
      
      public function goFight(param1:int) : void
      {
         facade.sendNotification(Const.CLOSE_MODULE);
         facade.sendNotification("cmdCreateBattle",param1);
      }
   }
}

