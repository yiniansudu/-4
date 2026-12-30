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
