package com.dusk.AUtils {
    import flash.filesystem.*;
    import flash.utils.getTimer;
    public final class fileHandler {
        private static const root:File=new File(File.applicationDirectory.nativePath);
        private static var slot:File;
        private static var run:File;
        private static var hold:Object;
        private static var buffer:String="";
        public static var writes:int=0;
        public static var configs:int=0;
        public static var denied:int=0;
        public static function start(id:String,profile:String):void {
            if(run || !/^run-[0-9a-f]{12}$/.test(id) || !/^(test|play|new-[a-f0-9]{12})$/.test(profile)) deny();
            run=root.resolvePath("sessions/"+id);
            slot=root.resolvePath("test-data/"+profile+".json");
            if(!run.isDirectory) deny();
            note("start "+profile);
        }
        public static function getAppFloderFileUrl(path:String):String {
            if(path=="gameData/造梦西游4.json") return "save";
            if(path=="gameData/log.log") return "log";
            if(path.indexOf("造梦西游4/config/")==0) return path.substr("造梦西游4/".length);
            deny();
            return "";
        }
        private static function deny():void {
            denied++;
            throw new Error("development file access refused");
        }
        public static function append(text:String,path:String):void {
            if(path!="log") deny();
            buffer+=text.substr(0,350);
            if(buffer.length>16384) flush();
        }
        public static function flush():void {
            if(!buffer) return;
            var stream:FileStream=new FileStream();
            stream.open(run.resolvePath("events.log"),FileMode.APPEND);
            try {stream.writeUTFBytes(buffer);} finally {stream.close();}
            buffer="";
        }
        public static function note(text:String):void {
            append("\n["+getTimer()+"] "+text+"\n","log");
            flush();
        }
        private static function load(f:File):String {
            var stream:FileStream=new FileStream();
            stream.open(f,FileMode.READ);
            try {return stream.readUTFBytes(stream.bytesAvailable);} finally {stream.close();}
            return "";
        }
        private static function validate(s:String):void {
            var a:Array=JSON.parse(s) as Array;
            if(!a || a.length<10 || !a[9]) deny();
            for(var i:int=0;i<8;i++) if(!a[i] || !a[i].hasOwnProperty("active")) deny();
        }
        public static function read(path:String):String {
            if(path=="save"){
                note("read save exists="+slot.exists);
                if(!slot.exists) return "";
                var s:String=load(slot);
                validate(s);
                return s;
            }
            if(!/^config\/[^\/\\:%?#\x00]+$/.test(path) || path.indexOf("..")>=0) deny();
            var f:File=root.resolvePath(path);
            if(!f.exists) {note("missing "+path); deny();}
            configs++;
            return load(f);
        }
        public static function write(text:String,path:String):void {
            if(path!="save") deny();
            validate(text);
            var next:File=run.resolvePath("next.json");
            var stream:FileStream=new FileStream();
            stream.open(next,FileMode.WRITE);
            try {stream.writeUTFBytes(text);} finally {stream.close();}
            if(load(next)!=text) deny();
            if(slot.exists) {
                validate(load(slot));
                slot.copyTo(run.resolvePath("previous.json"),true);
            }
            next.moveTo(slot,true);
            note("save #"+(++writes));
        }
        public static function downloadSwf(... p):void {denied++;note("download refused "+p[1]);}
        public static function setGameHold(obj:Object):void {hold=obj;}
    }
}
