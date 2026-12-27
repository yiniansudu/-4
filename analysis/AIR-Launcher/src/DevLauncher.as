package {
    import flash.desktop.NativeApplication;
    import flash.display.*;
    import flash.events.*;
    import flash.filesystem.*;
    import flash.net.URLRequest;
    import flash.system.*;
    import flash.utils.*;
    import flash.geom.*;
    import flash.media.SoundMixer;
    import flash.media.SoundTransform;
    import com.dusk.AUtils.fileHandler;
    [SWF(width="940",height="590",backgroundColor="#000000",frameRate="30")]
    public class DevLauncher extends Sprite {
        private var loader:Loader=new Loader();
        private var run:File;
        private var errors:int=0;
        private var game:MovieClip;
        private var script:Array;
        private var test:Boolean;
        private var start:int;
        private var domain:ApplicationDomain=new ApplicationDomain(ApplicationDomain.currentDomain);
        public function DevLauncher(){
            NativeApplication.nativeApplication.addEventListener(InvokeEvent.INVOKE,invoke);
        }
        private function invoke(e:InvokeEvent):void {
            if(run) return;
            var a:Array=e.arguments;
            fileHandler.start(a[0],a[2]);
            run=new File(File.applicationDirectory.nativePath).resolvePath("sessions/"+a[0]);
            if(!/^game-[a-f0-9]{16}\.swf$/.test(a[1])) throw new Error("game name");
            test=a[2]!="play";
            // Preload.fitDirectClient owns scaling and letterboxing, including mouse coordinates.
            stage.scaleMode = StageScaleMode.NO_SCALE;
            stage.align = StageAlign.TOP_LEFT;
            stage.nativeWindow.width+=940-stage.stageWidth;
            stage.nativeWindow.height+=590-stage.stageHeight;
            if(test) {
                SoundMixer.soundTransform=new SoundTransform(0);
                script=JSON.parse(a[3]) as Array;
                start=getTimer();
                setInterval(tick,100);
            } else {
                stage.nativeWindow.visible=true;
                stage.nativeWindow.activate();
                stage.nativeWindow.addEventListener(Event.CLOSING,finish);
            }
            loaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",failure);
            loader.contentLoaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",failure);
            loader.contentLoaderInfo.addEventListener("complete",loaded);
            loader.contentLoaderInfo.addEventListener("ioError",io);
            loader.contentLoaderInfo.addEventListener("securityError",io);
            fileHandler.note("AIR "+NativeApplication.nativeApplication.runtimeVersion+" "+stage.stageWidth+"x"+stage.stageHeight);
            loader.load(new URLRequest(a[1]),new LoaderContext(false,domain));
        }
        private function io(e:Event):void {errors++;fileHandler.note(String(e));}
        private function failure(e:UncaughtErrorEvent):void {
            e.preventDefault();
            errors++;
            var err:Error=e.error as Error;
            if(errors<=10) fileHandler.note("ERROR "+e.error+" "+(err?err.getStackTrace():""));
            if(err && err.errorID==1010 && test && domain.hasDefinition("LocalServerMethod")){
                var cur:Object=domain.getDefinition("LocalServerMethod")["curSave"];
                var saved:Array=domain.getDefinition("LocalHold")["saveInfo"];
                fileHandler.note("save diagnostic active="+saved[0].active+" linked="+(cur===saved[0].data)+
                    " currentBuffs="+(cur && cur.buffs is Array)+" firstSlotBuffs="+(saved[0].data && saved[0].data.buffs is Array));
                if(errors==1 && cur && cur.buffs===undefined && saved[0].active==1 && saved[0].data.buffs is Array) earlySave=true;
            }
        }
        private function loaded(e:Event):void {
            game=loader.content as MovieClip;
            fileHandler.note("loaded "+getQualifiedClassName(game));
            stage.addChild(game);
            game.play();
            fileHandler.note("on stage");
        }
        private function finish(e:Event=null):void {
            var blocks:Array=[];
            if(domain.hasDefinition("devlocal.OnlyLocal")) blocks=domain.getDefinition("devlocal.OnlyLocal")["denied"];
            var result:Object={entry:getQualifiedClassName(game),errors:errors,configs:fileHandler.configs,
                writes:fileHandler.writes,denied:fileHandler.denied,blocked:blocks.length,requests:blocks.slice(0,8)};
            fileHandler.note("finish "+JSON.stringify(result));
            dump("result.json",JSON.stringify(result));
            if(test) NativeApplication.nativeApplication.exit(errors?2:0);
        }
        private function dump(name:String,value:*):void {
            var f:FileStream=new FileStream();
            f.open(run.resolvePath(name),FileMode.WRITE);
            try {
                if(value is ByteArray) f.writeBytes(value);
                else f.writeUTFBytes(value);
            } finally {f.close();}
        }
        private function tree(d:DisplayObject,level:int=0):String {
            if(!d || !d.visible || d.alpha==0 || level>18) return "";
            var s:String="";
            if(!(d is Bitmap || d is Shape)) {
                var r:Rectangle=d.getBounds(stage);
                s=new Array(level+1).join(" ")+getQualifiedClassName(d)+" "+d.name+" "+
                    [int(r.x),int(r.y),int(r.width),int(r.height)].join(",")+"\n";
            }
            var c:DisplayObjectContainer=d as DisplayObjectContainer;
            if(c) for(var i:int=0;i<c.numChildren;i++) s+=tree(c.getChildAt(i),level+1);
            return s;
        }
        private function find(d:DisplayObject,target:String,parent:String=""):DisplayObject {
            if(!d.visible || d.alpha==0) return null;
            if((d.name==target || getQualifiedClassName(d)==target) && (!parent || d.parent.name==parent)) return d;
            var c:DisplayObjectContainer=d as DisplayObjectContainer;
            if(c) for(var i:int=0;i<c.numChildren;i++){
                var child:DisplayObject=find(c.getChildAt(i),target,parent);
                if(child) return child;
            }
            return null;
        }
        private var ready:int=-1;
        private var earlySave:Boolean=false;
        private function tick():void {
            if(ready<0 && domain.hasDefinition("models.GameData") && domain.getDefinition("models.GameData")["isLogin"] && game){
                ready=getTimer();
                fileHandler.note("login ready");
            }
            if(!script.length) return;
            if(ready<0 && getTimer()-start<18000 && !errors) return;
            if(getTimer()-(ready<0?start:ready)<script[0][0]) return;
            var a:Array=script.shift();
            if(a[1]=="exit"){finish();return;}
            if(errors && !(earlySave && errors==1) && a[1]!="shot") return;
            if(a[1]=="click"){
                var target:DisplayObject=find(stage,a[2],a[3]||"");
                if(!target) {fileHandler.note("not found "+a[2]);return;}
                fileHandler.note("click "+target.name+" "+getQualifiedClassName(target));
                target.dispatchEvent(new MouseEvent("mouseDown",true,false,1,1));
                target.dispatchEvent(new MouseEvent("mouseUp",true,false,1,1));
                target.dispatchEvent(new MouseEvent("click",true,false,1,1));
            }
            if(a[1]=="key"){
                fileHandler.note(a.join(" "));
                stage.dispatchEvent(new KeyboardEvent(a[2],true,false,0,a[3]));
            }
            if(a[1]=="shot"){
                var b:BitmapData=new BitmapData(940,590,false,0);
                b.draw(stage);
                dump(a[0]+".png",b.encode(b.rect,new PNGEncoderOptions()));
                b.dispose();
                try {dump(a[0]+".txt",tree(stage));}
                catch(ex:Error) {fileHandler.note("tree failed "+a[0]+" "+ex);}
                fileHandler.note("shot "+a[0]);
            }
        }
    }
}
