package controllers
{
   import devlocal.OnlyLocal;
   import flash.events.IOErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.module.PropVo;
   import modules.mall.model.MallModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CollectPropListCmd extends SimpleCommand
   {
      
      private var url:String = "";
      
      private var data:Object;
      
      private var request:URLRequest;
      
      private var urlLoader:URLLoader;
      
      public function CollectPropListCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_PROPLIST_COLLECT";
         data = param1.getBody();
         var _loc2_:int = 0;
         setBuySell(2);
         switch(param1.getType())
         {
            case "scene.mallHandler.buyItem":
               setBuySell(1);
               _loc2_ = 0;
               while(_loc2_ < data.buyList.length)
               {
                  setBuyPropData(data.buyList[_loc2_]);
                  _loc2_++;
               }
               return;
            case "USE_PROPLIST":
               setUsePropData(data);
               break;
            case "scene.taskHandler.buyWantedTaskNum":
               createMallVo(900000011,100,1);
               break;
            case "scene.leagueHandler.playerDevoteLeague":
               if(data.type == 3)
               {
                  createMallVo(900000012,500,1);
               }
               break;
            case "scene.playerSecondHandler.sign":
               if(data.type == 2)
               {
                  createMallVo(900000014,50,1);
               }
               else if(data.type == 3)
               {
                  createMallVo(900000014,data.YB,1);
               }
               break;
            case "scene.itemHandler.buySecretStallNum":
               createMallVo(900000015,100,1);
               break;
            case "scene.equipHandler.fashionRenew":
               createMallVo(900000013,data.YB,1);
               break;
            case "scene.leagueHandler.unfreezeLeague":
               createMallVo(900000016,500,1);
               break;
            case "scene.vipHandler.vipOpenBlackMarket":
               createMallVo(900000017,300,1);
               break;
            case "AGAIN_FIGHT":
               createMallVo(data.itemId,data.YB,1);
               break;
            case "scene.equipHandler.dismantleEquip":
               createMallVo(900000018,100,1);
         }
      }
      
      private function setBuyPropData(param1:Object) : void
      {
         var _loc2_:MallVo = MallModelManager.getIns().getMallVoById(param1.id);
         if(_loc2_)
         {
            setMallData(_loc2_,param1.count);
         }
      }
      
      private function setUsePropData(param1:Object) : void
      {
         var _loc2_:MallVo = MallModelManager.getIns().getMallVoByItemId(param1.itemId);
         if(_loc2_)
         {
            createMallVo(param1.itemId,0,param1.count);
         }
      }
      
      private function createMallVo(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:MallVo = new MallVo();
         _loc4_.itemId = param1;
         _loc4_.consumeYB = param2;
         setMallData(_loc4_,param3);
      }
      
      private function setBuySell(param1:int) : void
      {
         var _loc2_:int = param1;
         var _loc3_:int = 100036512;
         var _loc4_:int = GameData.uid;
         url = "https://stat.api.4399.com/statistics_item/log.js?";
         url += "f=" + _loc2_ + "&g=" + _loc3_ + "&u=" + _loc4_;
      }
      
      private function setMallData(param1:MallVo, param2:int = 1) : void
      {
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc4_:PropVo = ItemVoManager.getIns().getPropVoById(param1.itemId);
         if(_loc4_)
         {
            _loc8_ = param1.consumeYB * param2;
            _loc10_ = UserModelManager.getIns().getCurretPlayerInfo().pointTicket - _loc8_;
            _loc7_ = _loc4_.id;
            _loc5_ = _loc4_.name;
            _loc9_ = param1.consumeYB;
            _loc11_ = param2;
            _loc3_ = _loc4_.itemType == "item" ? 1 : 2;
            _loc6_ = "对商城物品进行操作";
            url += "&gm=" + _loc8_ + "&rm=" + _loc10_ + "&pi=" + _loc7_ + "&pn=" + _loc5_ + "&pp=" + _loc9_ + "&pc=" + _loc11_ + "&pt=" + _loc3_ + "&m=" + _loc6_;
            sendMessage();
         }
      }
      
      private function sendMessage() : void
      {
         request = OnlyLocal.request(url);
         request.method = "GET";
         urlLoader = new URLLoader();
         urlLoader.load(request);
         urlLoader.addEventListener("ioError",onError);
      }
      
      private function onError(param1:IOErrorEvent) : void
      {
         trace("正试发布后就不会报错了");
      }
   }
}

