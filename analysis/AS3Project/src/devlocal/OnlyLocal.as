package devlocal {
    import flash.net.URLRequest;
    public final class OnlyLocal {
        public static var denied:Array=[];
        public static function request(value:*):URLRequest {
            var u:String=String(value);
            var path:String=u.split("?")[0];
            if(path.substr(0,2)=="./") path=path.substr(2);
            if(path.indexOf("assets/")!=0 && path.indexOf("config/")!=0 && !/^background_[0-9_]+\.jpg$/.test(path)){
                denied.push("non-local");
                throw new Error("offline request denied");
            }
            if(path.indexOf("..")>=0 || /[%:\\#\x00]/.test(path)) {
                denied.push("path");
                throw new Error("unsafe relative path");
            }
            return new URLRequest(u);
        }
        public static function offline(... args):void {
            denied.push("external action");
            throw new Error("external action disabled");
        }
    }
}
