package modules.shop.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.shop.model.ShopModelManager;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ShopArenaMediator extends Mediator
   {
      
      protected var _viewer:ShopArenaView;
      
      protected var container:Sprite;
      
      protected var buyNum:int = 1;
      
      public function ShopArenaMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         initView();
      }
      
      protected function initView() : void
      {
         _viewer = new ShopArenaView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("BUY",onSendMessage);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_close")
         {
            facade.sendNotification("CLOSE_SHOPMAIN");
         }
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         trace(param1.data);
         buyNum = param1.data.num || 1;
         var _loc2_:RequestVO = new RequestVO("scene.itemHandler.generalShop",param1.data,backBuyFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      protected function backBuyFunction(param1:Object) : void
      {
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:ItemVo = new ItemVo();
         _loc7_.buildFromObject(param1.addItem);
         var _loc8_:int = _loc7_.id;
         var _loc6_:UpdateVo = new UpdateVo();
         _loc6_.itemVo = _loc7_;
         _loc6_.type = 0;
         _loc6_.itemVo.isNew = true;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc6_);
         if(param1.hasOwnProperty("weekBuyGoodsNum"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().weekBuyGoodsNum = param1.weekBuyGoodsNum;
         }
         if(param1.hasOwnProperty("arenaCoin"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().arenaCoin = param1.arenaCoin;
         }
         if(param1.hasOwnProperty("yuanxiaoCoin"))
         {
            RecordNewManager.getIns().setYuanxiaoCoin(param1.yuanxiaoCoin);
         }
         if(param1.hasOwnProperty("petArenaCoin"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().petArenaCoin = param1.petArenaCoin;
            if(param1.goodsNum > 0)
            {
               RecordNewManager.getIns().shopBuyNum[param1.goodsId] = param1.goodsNum;
            }
            _viewer.weekBuyGoods(_loc8_);
         }
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         if(param1.hasOwnProperty("spirit"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().spirit = param1.spirit;
         }
         if(param1.hasOwnProperty("constribution"))
         {
            UnionModelManager.getIns().personData.totalContribution = param1.constribution;
            _viewer.weekBuyGoods(_loc8_);
         }
         if(param1.hasOwnProperty("consumeActivity"))
         {
            ShopModelManager.getIns().consumeActivity = param1.consumeActivity;
         }
         if(param1.hasOwnProperty("plantPoints"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().composeSeed.points = param1.plantPoints;
         }
         var _loc3_:ShopVo = ShopModelManager.getIns().getShopVoById(param1.goodsId);
         if(_loc3_.changeID != "-1")
         {
            CreateComponent.createAutoWarnBar("兑换成功");
            _loc5_ = _loc3_.changeID.split(";");
            _loc4_ = _loc3_.purchaseNum.split(";");
            _loc9_ = 0;
            while(_loc9_ < _loc5_.length)
            {
               _loc2_ = int(_loc5_[_loc9_]);
               _loc6_ = new UpdateVo();
               _loc6_.itemId = _loc2_;
               _loc6_.num = int(_loc4_[_loc9_]) * buyNum;
               _loc6_.type = 2;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc6_);
               _loc9_++;
            }
         }
         else
         {
            CreateComponent.createAutoWarnBar("购买成功");
         }
         _viewer.updateMoney();
         facade.sendNotification("NF_UPDATE_MONEY");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP_ARENA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SHOP_ARENA" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
   }
}

