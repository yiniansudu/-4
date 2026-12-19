package models.managers
{
   import com.game.utils.Singleton;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.net.LoginSocketProxy;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.ApplicationFacade;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeAbstract;
   import modules.utils.time.TimeFactory;
   
   public class DateModelManager extends Singleton
   {
      
      public static const TIME_ONLINE:String = "time online";
      
      private var timer:ITime;
      
      private var time:Number = -1;
      
      public function DateModelManager()
      {
         super();
      }
      
      public static function getIns() : DateModelManager
      {
         return Singleton.getIns(DateModelManager);
      }
      
      public function setTimeoutRequest() : void
      {
         if(time > 0)
         {
            clearTimeout(time);
         }
         time = setTimeout(this.setTimeoutRequest,300000);
         this.requestTime();
      }
      
      public function requestTime(param1:Function = null) : void
      {
         var _loc2_:RequestProxy = null;
         if(_loc2_ == null)
         {
            _loc2_ = new RequestProxy("DateModelManager");
         }
         trace(_loc2_);
      }
      
      public function getFullDateTime(param1:Number) : String
      {
         var _loc2_:Date = getDateByTime(param1);
         return _loc2_.fullYear + "年" + (int(_loc2_.month + 1)) + "月" + _loc2_.date + "日 ";
      }
      
      public function onTheSameDay(param1:Number, param2:Number) : Boolean
      {
         return getFullDateTime(param1) == getFullDateTime(param2);
      }
      
      public function getDateTimeInt(param1:Number) : Number
      {
         var _loc2_:Date = getDateByTime(param1);
         _loc2_.setHours(0,0,0,0);
         return _loc2_.getTime();
      }
      
      public function getDateByTime(param1:Number) : Date
      {
         var _loc2_:Date = new Date();
         _loc2_.time = param1;
         return _loc2_;
      }
      
      public function getFullDatetime(param1:Number, param2:String = "-") : String
      {
         var _loc3_:Date = getDateByTime(param1);
         return _loc3_.fullYear + param2 + (int(_loc3_.month + 1)) + param2 + _loc3_.date + " " + numberFormat(_loc3_.hours) + ":" + numberFormat(_loc3_.minutes) + ":" + numberFormat(_loc3_.seconds);
      }
      
      public function getFullDateTimeHz(param1:Number) : String
      {
         var _loc2_:Date = getDateByTime(param1);
         return _loc2_.fullYear + "年" + (int(_loc2_.month + 1)) + "月" + _loc2_.date + "日" + numberFormat(_loc2_.hours) + "点" + numberFormat(_loc2_.minutes) + "分";
      }
      
      public function getEndTimeTip(param1:Number) : String
      {
         var _loc3_:String = "活动截止时间：";
         var _loc2_:String = getFullDateTimeHz(param1).split("日")[0] + "日";
         return _loc3_ + _loc2_;
      }
      
      public function getServeDate() : Date
      {
         return getDateByTime(GameData.time);
      }
      
      public function get isWeekend() : Boolean
      {
         var _loc1_:Date = getServeDate();
         if(_loc1_.day == 0 || _loc1_.day == 6)
         {
            return true;
         }
         return false;
      }
      
      public function get isWeek567() : Boolean
      {
         var _loc1_:Date = getServeDate();
         if(_loc1_.day == 0 || _loc1_.day == 5 || _loc1_.day == 6)
         {
            return true;
         }
         return false;
      }
      
      public function getLocalDate() : Date
      {
         return new Date();
      }
      
      public function getLocalFullDatetime(param1:String = "-") : String
      {
         var _loc2_:Date = new Date();
         return _loc2_.fullYear + param1 + (int(_loc2_.month + 1)) + param1 + _loc2_.date + " " + _loc2_.hours + ":" + _loc2_.minutes + ":" + _loc2_.seconds;
      }
      
      public function getTimeFormatByNum(param1:Number, param2:String = ":", param3:int = 3) : String
      {
         var _loc6_:* = null;
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         if(param3 == 1)
         {
            return numberFormat(param1);
         }
         if(param3 == 2)
         {
            _loc4_ = numberFormat(param1 / 60);
            _loc5_ = numberFormat(param1 % 60);
            return _loc4_ + param2 + _loc5_;
         }
         _loc7_ = numberFormat(param1 / 60 / 60 >> 0);
         _loc4_ = numberFormat(param1 / 60 % 60);
         _loc5_ = numberFormat(param1 % 60);
         return _loc7_ + param2 + _loc4_ + param2 + _loc5_;
      }
      
      public function getRemainTime(param1:Number) : Number
      {
         return (param1 - GameData.time) / 1000;
      }
      
      public function numberFormat(param1:int) : String
      {
         if(param1 >= 10)
         {
            return String(param1);
         }
         return "0" + param1;
      }
      
      public function get oneDayMillisecond() : Number
      {
         return 86400000;
      }
      
      public function initOnLineTime() : void
      {
         TimeFactory.getIns().removeTime("time online");
         timer = TimeFactory.getIns().createTime("time online","up");
         timer.setTimeStart(0);
      }
      
      public function get onLineTime() : Number
      {
         var _loc1_:int = 0;
         if(timer)
         {
            _loc1_ = int(TimeAbstract(timer).time);
         }
         return _loc1_;
      }
      
      public function getTimeNumByTimeStr(param1:String) : Number
      {
         var _loc2_:Date = new Date(param1);
         return _loc2_.getTime();
      }
      
      public function getFullDatetimeOther(param1:Number) : String
      {
         var _loc2_:Date = getDateByTime(param1);
         return _loc2_.fullYear + "/" + (int(_loc2_.month + 1)) + "/" + _loc2_.date + "-" + numberFormat(_loc2_.hours) + ":" + numberFormat(_loc2_.minutes) + ":" + numberFormat(_loc2_.seconds);
      }
      
      public function isTimeWithinByActivityId(param1:int) : Boolean
      {
         var _loc2_:ActivityVo = ItemVoManager.getIns().getActivityById(param1);
         return isTimeWithin(_loc2_.shelfTime,_loc2_.underTime);
      }
      
      public function isTimeWithin(param1:String, param2:String) : Boolean
      {
         param1 = param1.split("-")[0] + " " + param1.split("-")[1];
         param2 = param2.split("-")[0] + " " + param2.split("-")[1];
         var _loc4_:Date = new Date(param1);
         var _loc3_:Date = getServeDate();
         var _loc5_:Date = new Date(param2);
         if(_loc3_.getTime() >= _loc4_.getTime() && _loc3_.getTime() <= _loc5_.getTime())
         {
            return true;
         }
         return false;
      }
      
      public function getDateFormat(param1:String, param2:int = 0, param3:int = 2) : String
      {
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc6_:Array = param1.split("-")[0].split("/");
         _loc6_ = _loc6_.concat(param1.split("-")[1].split(":"));
         var _loc4_:Array = ["年","月","日","时","分","秒"];
         _loc5_ = "";
         _loc7_ = param2;
         while(_loc7_ <= param3)
         {
            _loc5_ += _loc6_[_loc7_] + _loc4_[_loc7_];
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function serverTimeGreaterThanTime(param1:String) : Boolean
      {
         var _loc4_:Array = param1.split("-");
         param1 = _loc4_[0] + " " + _loc4_[1];
         var _loc3_:Date = new Date(param1);
         var _loc2_:Date = getServeDate();
         return _loc2_ > _loc3_;
      }
      
      public function getMonthDateNum(param1:Number) : Number
      {
         var _loc2_:Date = new Date(param1);
         return _loc2_.month * 100 + _loc2_.date;
      }
      
      public function getSecondPassTime() : String
      {
         var _loc2_:* = null;
         var _loc8_:Number = UserModelManager.getIns().getRootPlayInfo().passwordExpiredTime;
         var _loc6_:Number = getServeDate().getTime();
         var _loc5_:Number = (_loc8_ - _loc6_) / 1000;
         var _loc7_:int = _loc5_ / 86400;
         var _loc4_:int = (_loc5_ - _loc7_ * 24 * 60 * 60) / 3600;
         var _loc1_:int = (_loc5_ - _loc7_ * 24 * 60 * 60 - _loc4_ * 3600) / 60;
         var _loc3_:String = " 剩余等待时间：";
         if(_loc7_ > 0)
         {
            _loc3_ += _loc7_ + "天" + _loc4_ + "小时";
         }
         else if(_loc4_ > 0)
         {
            _loc3_ += _loc4_ + "小时";
         }
         else if(_loc1_ > 0)
         {
            _loc3_ += _loc1_ + "分钟";
         }
         else
         {
            _loc3_ = "二级密码已重置，请刷新游戏";
         }
         return _loc3_;
      }
      
      public function getRemainDayHoursMinute(param1:Number) : Array
      {
         var _loc6_:Number = 86400;
         var _loc5_:int = param1 / _loc6_;
         var _loc4_:int = (param1 - _loc5_ * _loc6_) / 3600;
         var _loc2_:int = (param1 - _loc5_ * _loc6_ - _loc4_ * 3600) / 60;
         var _loc3_:int = param1 - _loc5_ * _loc6_ - _loc4_ * 3600 - _loc2_ * 60;
         return [_loc5_,_loc4_,_loc2_,_loc3_];
      }
      
      public function getRemainDayAndTime(param1:Number) : String
      {
         param1 = getRemainTime(param1);
         var _loc4_:Array = getRemainDayHoursMinute(param1);
         var _loc5_:int = int(_loc4_[0]);
         var _loc3_:int = int(_loc4_[1]);
         var _loc2_:int = int(_loc4_[2]);
         if(_loc5_ > 0)
         {
            return _loc5_ + "天" + _loc3_ + "小时";
         }
         if(_loc3_ > 0)
         {
            return _loc3_ + "小时" + _loc2_ + "分钟";
         }
         if(_loc2_ > 0)
         {
            return _loc2_ + "分钟";
         }
         return "过时";
      }
      
      public function getLastLoginTime(param1:Number) : String
      {
         var _loc2_:Number = (GameData.time - param1) / oneDayMillisecond;
         var _loc3_:Number = Math.floor((getDateTimeInt(GameData.time) - getDateTimeInt(param1)) / oneDayMillisecond);
         if(_loc3_ == 0)
         {
            return "今日已登录";
         }
         if(_loc2_ < 365)
         {
            return "离线" + _loc3_ + "天";
         }
         return "离线1年";
      }
      
      public function getServerTime(param1:Function) : void
      {
         var callBack:Function = param1;
         var p:LoginSocketProxy = ApplicationFacade.getInstance().retrieveProxy("LoginSocketProxy") as LoginSocketProxy;
         if(p)
         {
            p.request("scene.copyHandler.ping",{},function(param1:*):void
            {
               callBack && callBack(param1);
            });
         }
      }
   }
}

