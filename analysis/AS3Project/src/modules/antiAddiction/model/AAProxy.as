package modules.antiAddiction.model
{
   import devlocal.OnlyLocal;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import models.constants.Const;
   import models.managers.RecordNewManager;
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   
   public class AAProxy extends RequestProxy
   {
      
      public static const NAME:String = "AAProxy";
      
      public function AAProxy(param1:String = null, param2:Object = null)
      {
         super("AAProxy",param2);
      }
      
      public function statusData(param1:Object) : void
      {
         var urlV:URLVariables;
         var urlLoader:URLLoader;
         var data:Object = param1;
         var onError:* = function(param1:Event):void
         {
            Unify.log("玩家实名状态接口,出错:" + param1);
         };
         var url:String = "http://save.api.4399.com/index.php?c=realname&ac=status&";
         var request:URLRequest = OnlyLocal.request(url);
         request.method = "GET";
         urlV = new URLVariables();
         urlV.uid = data;
         request.data = urlV;
         urlLoader = new URLLoader();
         urlLoader.load(request);
         urlLoader.addEventListener("ioError",onError);
         urlLoader.addEventListener("securityError",onError);
         urlLoader.addEventListener("complete",backStatusData);
      }
      
      private function backStatusData(param1:Event) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = String((param1.currentTarget as URLLoader).data);
         Unify.log(_loc3_);
         try
         {
            _loc2_ = JSON.parse(_loc3_);
            if(_loc2_.success == 1)
            {
               facade.sendNotification("COMPLETE_STATUS",{
                  "cert":_loc2_.cert,
                  "reconfirm":_loc2_.reconfirm
               });
            }
            else
            {
               alert(0,"您尚未登录，请先登录");
               facade.sendNotification(Const.CLOSE_MODULE);
            }
         }
         catch(err:Error)
         {
            trace(err,_loc3_,"不是json格式数据");
         }
      }
      
      public function sumbitData(param1:Object) : void
      {
         var urlV:URLVariables;
         var urlLoader:URLLoader;
         var data:Object = param1;
         var onError:* = function(param1:Event):void
         {
            Unify.log("玩家实名状态接口,出错:" + param1);
         };
         var url:String = "http://save.api.4399.com/index.php?c=realname&ac=submit&";
         var request:URLRequest = OnlyLocal.request(url);
         request.method = "POST";
         urlV = new URLVariables();
         urlV.uid = data.uid;
         urlV.realname = data.realname;
         urlV.idcard = data.idcard;
         request.data = urlV;
         urlLoader = new URLLoader();
         urlLoader.load(request);
         urlLoader.addEventListener("ioError",onError);
         urlLoader.addEventListener("securityError",onError);
         urlLoader.addEventListener("complete",backSumbitData);
      }
      
      private function backSumbitData(param1:Event) : void
      {
         var _loc2_:Object = null;
         var _loc4_:String = null;
         var _loc3_:String = String((param1.currentTarget as URLLoader).data);
         Unify.log(_loc3_);
         try
         {
            _loc2_ = JSON.parse(_loc3_);
            if(_loc2_.success == 1)
            {
               facade.sendNotification("COMPLETE_SUMBIT",{"reconfirm":_loc2_.reconfirm});
            }
            else
            {
               _loc4_ = _loc2_.desc || "无效的身份证号";
               alert(0,_loc4_);
            }
         }
         catch(err:Error)
         {
            trace(err,_loc3_,"不是json格式数据");
         }
      }
      
      public function statistics(param1:Object) : void
      {
         var urlV:URLVariables;
         var urlLoader:URLLoader;
         var data:Object = param1;
         var onError:* = function(param1:Event):void
         {
            Unify.log("玩家统计接口,出错:" + param1);
         };
         var url:String = "https://stat.api.4399.com/archive_statistics/log.js?game_id=" + data.gameId + "&";
         var request:URLRequest = OnlyLocal.request(url);
         request.method = "GET";
         urlV = new URLVariables();
         urlV.uid = data.uid;
         urlV.index = 0;
         urlV.a = data.a;
         request.data = urlV;
         urlLoader = new URLLoader();
         urlLoader.load(request);
         urlLoader.addEventListener("ioError",onError);
         urlLoader.addEventListener("securityError",onError);
         urlLoader.addEventListener("complete",backStatistics);
      }
      
      public function backStatistics(param1:Event) : void
      {
         trace("返回统计接口");
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.playerHandler.rewardGiftByFree",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         var _loc2_:Object = JSON.parse(param1.error);
         RecordNewManager.getIns().activeList[_loc2_.activeId] = 1;
         facade.sendNotification("CMD_GET_REWARD",_loc2_);
         facade.sendNotification(Const.UPDATE_RECORD_NEW);
         facade.sendNotification(Const.CLOSE_MODULE);
      }
   }
}

