package com.dusk.AUtils
{
   import flash.filesystem.*;
   import flash.utils.getTimer;
   
   public final class fileHandler
   {
      
      private static var slot:File;
      
      private static var run:File;
      
      private static var hold:Object;
      
      private static const root:File = new File(File.applicationDirectory.nativePath);
      
      private static var buffer:String = "";
      
      public static var writes:int = 0;
      
      public static var configs:int = 0;
      
      public static var denied:int = 0;
      
      public function fileHandler()
      {
         super();
      }
      
      public static function start(param1:String, param2:String) : void
      {
         if(Boolean(run) || Boolean(!/^run-[0-9a-f]{12}$/.test(param1)) || !/^(test|play|new-[a-f0-9]{12})$/.test(param2))
         {
            deny();
         }
         run = root.resolvePath("sessions/" + param1);
         slot = root.resolvePath("test-data/" + param2 + ".json");
         if(!run.isDirectory)
         {
            deny();
         }
         note("start " + param2);
      }
      
      public static function getAppFloderFileUrl(param1:String) : String
      {
         if(param1 == "gameData/造梦西游4.json")
         {
            return "save";
         }
         if(param1 == "gameData/log.log")
         {
            return "log";
         }
         if(param1.indexOf("造梦西游4/config/") == 0)
         {
            return param1.substr("造梦西游4/".length);
         }
         deny();
         return "";
      }
      
      private static function deny() : void
      {
         var _loc2_:int = int(denied + 1);
         denied = _loc2_;
         throw new Error("development file access refused");
      }
      
      public static function append(param1:String, param2:String) : void
      {
         if(param2 != "log")
         {
            deny();
         }
         buffer += param1.substr(0,350);
         if(buffer.length > 16384)
         {
            flush();
         }
      }
      
      public static function flush() : void
      {
         var stream:FileStream;
         if(!buffer)
         {
            return;
         }
         stream = new FileStream();
         stream.open(run.resolvePath("events.log"),FileMode.APPEND);
         try
         {
            stream.writeUTFBytes(buffer);
         }
         finally
         {
            stream.close();
         }
         buffer = "";
      }
      
      public static function note(param1:String) : void
      {
         append("\n[" + getTimer() + "] " + param1 + "\n","log");
         flush();
      }
      
      private static function load(param1:File) : String
      {
         var f:File = param1;
         var stream:FileStream = new FileStream();
         stream.open(f,FileMode.READ);
         try
         {
            var value:String = stream.readUTFBytes(stream.bytesAvailable);
         }
         finally
         {
            stream.close();
         }
         return value;
      }
      
      private static function validate(param1:String) : void
      {
         var _loc2_:Array = JSON.parse(param1) as Array;
         if(!_loc2_ || _loc2_.length < 10 || !_loc2_[9])
         {
            deny();
         }
         var _loc3_:int = 0;
         while(_loc3_ < 8)
         {
            if(!_loc2_[_loc3_] || !_loc2_[_loc3_].hasOwnProperty("active"))
            {
               deny();
            }
            _loc3_++;
         }
      }
      
      public static function read(param1:String) : String
      {
         var _loc3_:String = null;
         if(param1 == "save")
         {
            note("read save exists=" + slot.exists);
            if(!slot.exists)
            {
               return "";
            }
            _loc3_ = load(slot);
            validate(_loc3_);
            return _loc3_;
         }
         if(!/^config\/[^\/\\:%?#\x00]+$/.test(param1) || param1.indexOf("..") >= 0)
         {
            deny();
         }
         var _loc2_:File = root.resolvePath(param1);
         if(!_loc2_.exists)
         {
            note("missing " + param1);
            deny();
         }
         var _loc5_:int = int(configs + 1);
         configs = _loc5_;
         return load(_loc2_);
      }
      
      public static function write(param1:String, param2:String) : void
      {
         var next:File;
         var stream:FileStream;
         var text:String = param1;
         var path:String = param2;
         if(path != "save")
         {
            deny();
         }
         validate(text);
         next = run.resolvePath("next.json");
         stream = new FileStream();
         stream.open(next,FileMode.WRITE);
         try
         {
            stream.writeUTFBytes(text);
         }
         finally
         {
            stream.close();
         }
         if(load(next) != text)
         {
            deny();
         }
         if(slot.exists)
         {
            validate(load(slot));
            slot.copyTo(run.resolvePath("previous.json"),true);
         }
         next.moveTo(slot,true);
         note("save #" + ++writes);
      }
      
      public static function downloadSwf(... rest) : void
      {
         var _loc3_:int = int(denied + 1);
         denied = _loc3_;
         note("download refused " + rest[1]);
      }
      
      public static function setGameHold(param1:Object) : void
      {
         hold = param1;
      }
   }
}

