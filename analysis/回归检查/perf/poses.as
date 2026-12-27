// Private harness only. Sync to the role's own local animation frame, not elapsed time.
private var poseFrames:Array=[];
private var poseImages:Array=[];
private var posed:Object={};
private var poseState:int=-1;
private var poseCast:int=0;
private var poseCombo:int=0;

private function samplePose(role:Object, now:int):void {
   var action:int=int(role.currentActionState);
   var label:String="";
   var localFrame:int=-1;
   var combo:int=int(manager.hitCombo);
   if(action==72 && poseState!=72) poseCast++;
   if(action==75 && poseState!=75) poseCast++;
   if(action==41 || action==72 || action==75) {
      localFrame=role.getAnimationCurrentFrame();
      if(action==41 && (localFrame==2 || localFrame==4 || localFrame==6)) {
         label="attack-"+localFrame;
      } else if(action==75 && (poseCast==1 || poseCast==2) &&
            (localFrame==1 || localFrame==3 || localFrame==5 || localFrame==7 || localFrame==11 ||
             localFrame==18 || localFrame==24 || localFrame==31 || localFrame==37 || localFrame==39 ||
             localFrame==46 ||
             localFrame==54 || localFrame==57)) {
         label=(poseCast==1 ? "skill-" : "strike-")+localFrame;
      } else if(action==72 && poseCast==1 &&
            (localFrame==1 || localFrame==3 || localFrame==5 || localFrame==7 ||
             localFrame==10 || localFrame==13 || localFrame==16 || localFrame==19)) {
         label="skill-"+localFrame;
      }
   } else if((poseState==72 || poseState==75) && poseCast==1) {
      label="recovery";
   }
   if(!label && combo>poseCombo && combo>0) label="combo";
   if(!label && action==75 && poseCast==2 && combo>0 && !posed["combo"]) label="combo";
   poseState=action;
   poseCombo=combo;
   if(!label || posed[label]) return;
   posed[label]=true;
   var image:BitmapData=new BitmapData(940,590,false,0);
   image.draw(stage);
   poseFrames.push([label,now,frames.length,action,localFrame,
                    int(role.position.x),int(role.position.y),int(role.userVo.mp),combo]);
   poseImages.push(image);
}

private function dumpPoses():void {
   dump("poses.json",JSON.stringify(poseFrames));
   for(var i:int=0;i<poseImages.length;i++) {
      var image:BitmapData=poseImages[i];
      dump(poseFrames[i][0]+".png",image.encode(image.rect,new PNGEncoderOptions()));
      image.dispose();
   }
}
