package devlocal {
    import flash.events.EventDispatcher;
    import flash.utils.Dictionary;
    public final class SessionStore extends EventDispatcher {
        private static const all:Dictionary=new Dictionary();
        public var data:Object={};
        public static function getLocal(key:String,path:String=null,secure:Boolean=false):SessionStore {
            var k:String=String(path)+"|"+key;
            if(!all[k]) all[k]=new SessionStore();
            return all[k];
        }
        public function clear():void {data={};}
        public function flush(bytes:int=0):String {return "flushed";}
    }
}
