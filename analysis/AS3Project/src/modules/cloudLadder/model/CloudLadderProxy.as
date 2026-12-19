package modules.cloudLadder.model
{
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.CloudLadderHelpVo;
   import models.vo.module.ItemVoManager;
   
   public class CloudLadderProxy extends RequestProxy
   {
      
      public static const NAME:String = "CloudLadderProxy";
      
      private static var _helpVo:CloudLadderHelpVo;
      
      public static var cloudLadder:Object = {};
      
      public function CloudLadderProxy(param1:String = null, param2:Object = null)
      {
         super("CloudLadderProxy",param2);
      }
      
      public static function get helpVo() : CloudLadderHelpVo
      {
         if(_helpVo == null)
         {
            _helpVo = ItemVoManager.getIns().getConfigVoById(1,"CloudLadderHelp.xml") as CloudLadderHelpVo;
         }
         return _helpVo;
      }
      
      public static function get isGetAllReward() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         if(cloudLadder.hasOwnProperty("reward"))
         {
            _loc2_ = 0;
            for(var _loc3_:String in cloudLadder.reward)
            {
               _loc2_++;
            }
            if(_loc2_ == helpVo.rewardId.split(";").length)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      public static function get hasFreeNum() : Boolean
      {
         return false;
      }
      
      public static function get isCanGetReward() : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Object = {};
         if(cloudLadder.hasOwnProperty("pos"))
         {
            _loc3_ = int(cloudLadder.pos);
         }
         if(cloudLadder.hasOwnProperty("reward"))
         {
            _loc2_ = cloudLadder.reward;
         }
         var _loc1_:Array = helpVo.cloudLadder.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc4_ = int(_loc1_[_loc5_]);
            if(_loc3_ >= _loc4_)
            {
               if(!_loc2_.hasOwnProperty(_loc5_))
               {
                  return true;
               }
            }
            _loc5_++;
         }
         return false;
      }
      
      public static function get remain() : int
      {
         var _loc1_:int = 0;
         if(cloudLadder)
         {
            _loc1_ = helpVo.dayFreeCount - (cloudLadder.cloudLadderCount || 0);
         }
         return _loc1_;
      }
      
      public static function get hasLight() : Boolean
      {
         var _loc1_:Boolean = remain > 0;
         var _loc2_:Boolean = (cloudLadder.pos || 0) < helpVo.maxCount;
         return _loc1_ && _loc2_;
      }
      
      public function start(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.cloudLadder",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:CLDataVo = null;
         trace(param1);
         cloudLadder = param1.cloudLadder;
         var _loc2_:Array = [];
         var _loc5_:int = int(param1.operate.length);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = param1.operate[_loc6_];
            _loc4_ = new CLDataVo();
            _loc4_.buildFromObject(_loc3_);
            _loc4_.give = _loc3_.give;
            _loc2_.push(_loc4_);
            _loc6_++;
         }
         facade.sendNotification("CLSTART",_loc2_);
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
      }
      
      public function startTicket(param1:Object) : void
      {
         var data:Object = param1;
         var send:* = function():void
         {
            sendMessage("scene.holidayHandler.cloudLadderWithTicket",startTicketBack,data);
         };
         var ticket:int = helpVo.challengeAgainTicket;
         var id:int = 436;
         var str:String = ItemVoManager.getIns().getTipReplace(id,ticket);
         if(data.type == 0)
         {
            againSure(0,str).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  send();
               };
            })();
         }
         else
         {
            send();
         }
      }
      
      private function startTicketBack(param1:Object) : void
      {
         startBack(param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.getCloudLadderReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         cloudLadder = param1.cloudLadder;
         facade.sendNotification("UPDATE_REWARD");
      }
   }
}

