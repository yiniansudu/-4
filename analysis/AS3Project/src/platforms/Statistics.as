package platforms
{
   import devlocal.OnlyLocal;
   import flash.display.Stage;
   import flash.events.IOErrorEvent;
   import flash.external.ExternalInterface;
   import devlocal.SessionStore;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.Capabilities;
   import org.idream.pomelo.MD5;
   
   public class Statistics
   {
      
      private static var _ins:Statistics;
      
      public function Statistics()
      {
         super();
      }
      
      public static function SubmitAdvStatistics(param1:Stage, param2:String, param3:int) : void
      {
         if(!_ins)
         {
            _ins = new Statistics();
         }
         _ins.submitAdvStatistics(param1,param2,param3);
      }
      
      public function submitAdvStatistics(param1:Stage, param2:String, param3:int) : void
      {
         var _loc10_:Date = null;
         var _loc8_:String = null;
         var _loc6_:Array = null;
         var _loc9_:String = null;
         var _loc7_:String = null;
         var _loc19_:String = param1.loaderInfo.loaderURL;
         var _loc4_:String = Capabilities.os;
         var _loc18_:String = Capabilities.language;
         var _loc13_:String = Capabilities.screenResolutionX + "x" + Capabilities.screenResolutionY;
         var _loc14_:String = Capabilities.version;
         var _loc15_:String = "";
         var _loc16_:SessionStore = SessionStore.getLocal("seed4399Value","/");
         if(_loc16_.data.seedValue == undefined)
         {
            _loc10_ = new Date();
            _loc8_ = _loc10_.time.toString();
            _loc6_ = [random(9),random(9),random(9),random(9),random(9)];
            _loc9_ = _loc6_.join();
            _loc7_ = getSendValue(_loc8_,_loc9_,_loc19_,_loc4_,_loc18_,_loc13_,_loc14_);
            _loc15_ = MD5.hash(_loc7_);
            _loc16_.data.seedValue = _loc15_;
            _loc16_.flush();
         }
         else
         {
            _loc15_ = _loc16_.data.seedValue;
         }
         var _loc5_:String = userAgent();
         if(_loc5_ == null)
         {
            _loc5_ = "-1";
         }
         var _loc17_:String = getRefer();
         if(_loc17_ == null)
         {
            _loc17_ = _loc19_;
         }
         var _loc12_:String = "https://stat.api.4399.com/flashflowstatis/submitflowstatis.php";
         _loc12_ = _loc12_ + ("?gameid=" + param2.toString());
         _loc12_ = _loc12_ + ("&seedvalue=" + _loc15_);
         _loc12_ = _loc12_ + ("&adid=" + param3);
         _loc12_ = _loc12_ + "&gamekey=asdf";
         _loc12_ = _loc12_ + ("&nocache=" + _loc8_);
         _loc12_ = _loc12_ + ("&os=" + _loc4_);
         _loc12_ = _loc12_ + ("&lng=" + _loc18_);
         _loc12_ = _loc12_ + ("&hosturl=" + delFlag("#",_loc17_));
         _loc12_ = _loc12_ + ("&scres=" + _loc13_);
         _loc12_ = _loc12_ + ("&playurl=" + delFlag("#",_loc19_));
         _loc12_ = _loc12_ + ("&fp=" + _loc14_);
         _loc12_ = _loc12_ + "&adLoadTime=0";
         _loc12_ = _loc12_ + "&adPlayTime=0";
         _loc12_ = _loc12_ + ("&browser=" + _loc5_);
         _loc12_ = _loc12_ + "&ctrVer=5";
         var _loc11_:URLLoader = new URLLoader(OnlyLocal.request(_loc12_));
         _loc11_.addEventListener("ioError",onurlloaderIoerr);
      }
      
      protected function onurlloaderIoerr(param1:IOErrorEvent) : void
      {
      }
      
      private function random(param1:Number) : Number
      {
         return Math.random() * param1;
      }
      
      private function getRandSeed() : String
      {
         var _loc1_:String = "1234567890abcdefghijklmnopqrstuvwxyz~!@#$%^&*()_+|";
         var _loc2_:int = _loc1_.length - 1;
         return _loc1_.charAt(random(_loc2_));
      }
      
      private function getSendValue(param1:String, param2:String, param3:String, param4:String, param5:String, param6:String, param7:String) : String
      {
         return param1 + getRandSeed() + param2 + getRandSeed() + param3 + getRandSeed() + param4 + getRandSeed() + param5 + getRandSeed() + param6 + getRandSeed() + param7;
      }
      
      private function delFlag(param1:String, param2:String) : String
      {
         if(param2 == null && param2.length <= 1)
         {
            return param2;
         }
         var _loc4_:Array = param2.split(param1);
         return String(_loc4_[0]);
      }
      
      public function getRefer() : String
      {
         var _loc1_:String = null;
         if(ExternalInterface.available)
         {
            try
            {
               _loc1_ = ExternalInterface.call("eval","window.location.href");
            }
            catch(e:Error)
            {
               trace("获取游戏文件所在的地址栏地址失败!");
            }
         }
         return _loc1_;
      }
      
      public function userAgent() : String
      {
         var _loc1_:String = null;
         if(ExternalInterface.available)
         {
            try
            {
               _loc1_ = ExternalInterface.call("eval","window.navigator.userAgent");
            }
            catch(e:Error)
            {
               trace("获取浏览器版本标志失败!");
            }
         }
         return _loc1_;
      }
   }
}

