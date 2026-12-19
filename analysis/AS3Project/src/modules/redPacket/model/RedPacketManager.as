package modules.redPacket.model
{
   import com.game.utils.Singleton;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.module.RedPacketVo;
   import modules.utils.Unify;
   
   public class RedPacketManager extends Singleton
   {
      
      public var helpVo:RedPacketVo;
      
      public var redPacket:Object;
      
      public function RedPacketManager()
      {
         super();
      }
      
      public static function getIns() : RedPacketManager
      {
         return Singleton.getIns(RedPacketManager);
      }
      
      public function initData(param1:Object) : void
      {
         this.redPacket = param1.holidayRedPacket || {};
         if(helpVo == null)
         {
            helpVo = Unify.vo(CommonConfig.redPacketActivityId,"RedPacket.xml");
         }
      }
      
      private function checkNum() : void
      {
         if(this.maxNum > 0)
         {
         }
      }
      
      public function pushRecharge(param1:Object) : void
      {
         this.checkNum();
      }
      
      public function pushConsume(param1:Object) : void
      {
         this.redPacket = param1;
         this.checkNum();
      }
      
      public function get minNum() : int
      {
         var _loc1_:int = 0;
         if(helpVo)
         {
            _loc1_ = 0;
            if(redPacket.free)
            {
               _loc1_ = int(redPacket.free.cnt || 0);
            }
            return helpVo.freeGiftDayNum - _loc1_;
         }
         return 0;
      }
      
      public function get conNum() : int
      {
         var _loc2_:int = int(redPacket.consume.cnt);
         var _loc3_:int = Math.floor(consumeTicket / helpVo.consumeTicketGift);
         return int(_loc3_ - _loc2_);
      }
      
      public function get getMaxNum() : int
      {
         var _loc4_:int = int(redPacket.consume.cnt);
         var _loc3_:int = 0;
         var _loc1_:Object = redPacket.recharge;
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_.status == 2)
            {
               _loc3_++;
            }
         }
         return _loc4_ + _loc3_;
      }
      
      public function get recNum() : int
      {
         var _loc2_:Object = redPacket.recharge;
         var _loc1_:int = 0;
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_.status != 2)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public function get maxNum() : int
      {
         return conNum + recNum;
      }
      
      public function get conNum3() : int
      {
         var _loc2_:int = int(redPacket.consumeDay.cnt);
         var _loc3_:int = Math.floor(consumeTicket / helpVo.consumeTicketGiftSuper);
         return int(_loc3_ - _loc2_);
      }
      
      public function get getMaxNum3() : int
      {
         return int(redPacket.consumeDay.cnt);
      }
      
      public function get maxNum3() : int
      {
         return conNum3;
      }
      
      public function get hasGet() : Boolean
      {
         return minNum + maxNum > 0;
      }
      
      public function get consumeTicket() : Number
      {
         return redPacket.consume.total;
      }
      
      public function get logs() : Array
      {
         var _loc7_:Object = null;
         var _loc3_:String = null;
         var _loc9_:String = null;
         var _loc8_:String = null;
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc5_:Array = [];
         var _loc6_:Object = redPacket.recharge;
         for(var _loc1_:String in _loc6_)
         {
            _loc7_ = _loc6_[_loc1_];
            _loc3_ = _loc1_;
            _loc9_ = _loc3_.substr(0,4) + "年";
            _loc8_ = Number(_loc3_.substr(4,2)) + "月";
            _loc2_ = _loc3_.substr(6,2) + "日";
            _loc4_ = _loc9_ + _loc8_ + _loc2_ + " " + "累计充值" + _loc7_.total + "点券";
            _loc5_.push(_loc4_);
         }
         _loc6_ = redPacket.consume.log;
         for each(_loc7_ in _loc6_)
         {
            _loc3_ = DateModelManager.getIns().getFullDateTimeHz(_loc7_[0]);
            _loc4_ = _loc3_ + " " + "消耗" + _loc7_[1] + "点券";
            _loc5_.push(_loc4_);
         }
         return _loc5_;
      }
      
      public function get getRecId() : String
      {
         return "";
      }
      
      public function get onceOpenNum() : int
      {
         return helpVo.onceOpenNum;
      }
      
      public function get hasOpen() : Boolean
      {
         return !!redPacket.consume;
      }
      
      public function get hasReward() : Boolean
      {
         return minNum > 0 || maxNum > 0 || maxNum3 > 0;
      }
   }
}

