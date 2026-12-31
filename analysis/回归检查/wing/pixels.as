// 同一私桌进程、独立工厂。参照文件为沙盒内同字节副本，名称不命中优化路径。
private var sealQueue:Array=["man","skill"];
private var sealPath:String;
private var sealRef:Object;
private var sealRows:Array=[];
private function sealNext():void {
   if(!sealQueue.length){
      dump("seal-pixels.json",JSON.stringify(sealRows));
      script.unshift([0,"exit"]);
      return;
   }
   sealPath="assets/man/9300300/"+sealQueue.shift();
   sealLoad(sealPath+"_reference",true);
}
private function sealLoad(path:String,ref:Boolean):void {
   var factoryType:Class=domain.getDefinition("models.proxys.DragonFactory") as Class;
   var f:Object=new factoryType(null);
   domain.getDefinition("com.game.net.AssetManager")["getIns"]().loadAsset(path+".swf","bytes",function(...args):void {
      f.build13(path,function():void {
         if(ref){sealRef=f;sealLoad(sealPath,false);return;}
         var a:BitmapData=sealRef.getTextureAtlas("res")[0].bitmapData;
         var b:BitmapData=f.getTextureAtlas("res")[0].bitmapData;
         if(a===b || a.compare(b)!==0)throw new Error("图集不一致 "+path);
         if(path.indexOf("/man/9300300/man")>=0){
            sealClip(f,"res","idle",3);
            sealClip(f,"res","effect1",43);
         }else{
            var lengths:Array=[16,10,16,18,18];
            for(var i:int=0;i<lengths.length;i++){
               var key:String="zhouyineffect1_"+(i+1);
               sealClip(f,key,key,lengths[i]);
            }
         }
         f.dispose();sealRef.dispose();sealRef=null;
         sealNext();
      });
   });
}
private function sealClip(f:Object,key:String,action:String,count:int):void {
   var a:Object=sealRef.buildArmature(key), b:Object=f.buildArmature(key);
   var x:DisplayObject=a.display, y:DisplayObject=b.display;
   var nonempty:int=0, visibleFrames:int=0;
   a.animation.gotoAndPlay(action); b.animation.gotoAndPlay(action);
   for(var i:int=0;i<count;i++){
      var step:Number=i==0 ? 1/60 : 1/30;
      a.advanceTime(step); b.advanceTime(step);
      var r:Rectangle=x.getBounds(x);
      if(!r.equals(y.getBounds(y)))throw new Error("矩形 "+action+" "+i);
      var m:Matrix=new Matrix(1,0,0,1,2-Math.floor(r.left),2-Math.floor(r.top));
      var u:BitmapData=new BitmapData(Math.ceil(r.width)+5,Math.ceil(r.height)+5,true,0);
      var v:BitmapData=new BitmapData(u.width,u.height,true,0);
      u.draw(x,m);v.draw(y,m);
      if(u.compare(v)!==0)throw new Error("像素 "+action+" "+i);
      if(!r.isEmpty())nonempty++;
      if(!u.getColorBoundsRect(0xff000000,0,false).isEmpty())visibleFrames++;
      u.dispose();v.dispose();
   }
   sealRows.push([action,count,nonempty,visibleFrames]);
   a.dispose();b.dispose();
}

// 在游戏已加载的应用域中调用两次相同的生产绘制函数。只给第二次提供静帧提示。
private var pendingAssets:Array;
private var rasterChecks:Array=[];
private function checkNext():void {
   if(pendingAssets.length==0){
      dump("pixels.json",JSON.stringify(rasterChecks));
      script.unshift([0,"exit"]);
      return;
   }
   var path:String=pendingAssets.shift();
   domain.getDefinition("com.game.net.AssetManager")["getIns"]().loadAsset(path,"swf",inspectRaster);
}
private function inspectRaster(item:Object,... rest):void {
   var now:int=getTimer();
   var hints:Object=domain.getDefinition("com.game.engine.utils.StillFrames")["forAsset"](item);
   var checkedAt:int=getTimer();
   if(!hints)throw new Error("静帧未命中 "+item.url);
   var bitmap:Object=domain.getDefinition("com.game.engine.utils.BitmapUtils");
   var clips:Array=[];
   for(var key:String in hints){
      var type:Class=item.loaderInfo.applicationDomain.getDefinition(key) as Class;
      var start:int=getTimer();
      var original:Array=bitmap.drawMcToBitmapdatas(new type(),false,true,1,1);
      var mid:int=getTimer();
      var trial:Array=bitmap.drawMcToBitmapdatas(new type(),false,true,1,1,false,null,false,hints[key]);
      var end:int=getTimer();
      var count:int=original[0].length;
      if(count!=trial[0].length || count!=hints[key].length)throw new Error("长度 "+key);
      for(var i:int=0;i<count;++i){
         var a:BitmapData=original[0][i],b:BitmapData=trial[0][i];
         if(!a || !b || a.compare(b)!==0 || !original[1][i].equals(trial[1][i]) ||
            (i>0 && (a===original[0][i-1])!=(b===trial[0][i-1])))
            throw new Error(item.url+" "+key+" "+i);
         if(i+1==count || a!==original[0][i+1])a.dispose();
         if(i+1==count || b!==trial[0][i+1])b.dispose();
      }
      clips.push([key,count,hints[key].split("1").length-1,mid-start,end-mid]);
   }
   rasterChecks.push([item.url,checkedAt-now,clips]);
   checkNext();
}
