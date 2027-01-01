package
{
   import com.dusk.AUtils.fileHandler;
   import flash.desktop.NativeApplication;
   import flash.display.*;
   import flash.events.*;
   import flash.filesystem.*;
   import flash.geom.*;
   import flash.media.SoundMixer;
   import flash.media.SoundTransform;
   import flash.net.URLRequest;
   import flash.system.*; import flash.text.TextField; import flash.text.TextFormat;
   import flash.utils.*;

   [SWF(width="940",height="590",backgroundColor="#000000",frameRate="30")]
   public class DevLauncher extends Sprite
   {

      private var loader:Loader = new Loader();

      private var run:File;

      private var errors:int = 0;

      private var game:MovieClip;

      private var script:Array;

      private var test:Boolean;

      private var start:int;

      private var domain:ApplicationDomain = new ApplicationDomain(ApplicationDomain.currentDomain);

      private var ready:int = -1;

      private var earlySave:Boolean = false;
      private var frames:Array = [];
      private var lastFrame:int;
      private function recordClick(e:MouseEvent):void {
         fileHandler.note("physical-click " + e.stageX + " " + e.stageY);
         var itemBag:Object = find(stage,"modules.backPack::BackPackModule");
         if(itemBag) setTimeout(function():void {
            // Closing destroys the tab bar before this deferred observation.
            if(itemBag.stage && itemBag.stage == stage) recordBag(itemBag);
         },45);
      }

      private function recordBag(bag:Object,label:String = null):void {
         var positions:Object = {};
         for each(var n:String in ["btn_dj","btn_zb","btn_close"]) {
            var b:DisplayObject = find(bag as DisplayObject,n);
            if(b) {
               var r:Rectangle = b.getBounds(stage);
               positions[n] = [r.x + r.width / 2,r.y + r.height / 2];
            }
         }
         var slots:Array = [];
         collectSlots(bag as DisplayObject,slots);
         var bar:Object = find(bag as DisplayObject,"org.moon.sun::McNextPrevNumBar");
         var grid:DisplayObject = find(bag as DisplayObject,"modules.utils.prop::PropMessage");
         dump(label ? "obs-" + label + ".json" : "bag-live.json",
             JSON.stringify({tab:bag.tabbarIndex,buttons:positions,slots:slots,
             page:bar ? bar.getCurrentPaget() : 0,alpha:grid ? grid.alpha : null,
             drag:find(stage,"bag_drag_ghost") != null,menu:find(stage,"::BackpackMenu") != null}));
      }

      private function collectSlots(node:DisplayObject,list:Array):void {
         if(getQualifiedClassName(node)=="modules.utils.prop::PropBody" && Object(node).prop && node.parent.x >= 500) {
            var r:Rectangle=node.getBounds(stage);
            list.push([r.x+r.width/2,r.y+r.height/2,Object(node).prop.ID]);
         }
         var dc:DisplayObjectContainer = node as DisplayObjectContainer;
         if(dc) for(var j:int=0;j<dc.numChildren;j++) collectSlots(dc.getChildAt(j),list);
      }

      private function frame(e:Event):void {
         var now:int = getTimer();
         if(lastFrame && frames.length < 3600) frames.push([now,now-lastFrame]);
         lastFrame=now;
      }

      public function DevLauncher()
      {
         super();
         NativeApplication.nativeApplication.addEventListener(InvokeEvent.INVOKE,this.invoke);
      }

      private function invoke(param1:InvokeEvent) : void
      {
         if(this.run)
         {
            return;
         }
         var _loc3_:Array = param1.arguments;
         if(!_loc3_[2] || !/^new-[0-9a-f]{12}$/.test(_loc3_[2]))
         {
            throw new Error("Regression requires a disposable profile");
         }
         fileHandler.start(_loc3_[0],_loc3_[2]);
         this.run = new File(File.applicationDirectory.nativePath).resolvePath("sessions/" + _loc3_[0]);
         if(!/^game-[a-f0-9]{16}\.swf$/.test(_loc3_[1]))
         {
            throw new Error("game name");
         }
         this.test = _loc3_[2] != "play";
         // Preload.fitDirectClient owns scaling and letterboxing, including mouse coordinates.
         stage.scaleMode = StageScaleMode.NO_SCALE;
         stage.align = StageAlign.TOP_LEFT;
         stage.nativeWindow.width += 940 - stage.stageWidth;
         stage.nativeWindow.height += 590 - stage.stageHeight;
         if(this.test)
         {
            this.script = JSON.parse(_loc3_[3]) as Array;
            if(!(this.script.length && this.script[0][1] == "audible"))
               SoundMixer.soundTransform = new SoundTransform(0);
            stage.nativeWindow.visible = true;
            stage.nativeWindow.activate();
            stage.nativeWindow.addEventListener(Event.CLOSING,this.finish);

            this.start = getTimer(); stage.addEventListener(Event.ENTER_FRAME,frame);
            stage.addEventListener(MouseEvent.CLICK, recordClick,true);
            setInterval(this.tick,100);
         }
         else
         {
            stage.nativeWindow.visible = true;
            stage.nativeWindow.activate();
            stage.nativeWindow.addEventListener(Event.CLOSING,this.finish);
         }
         loaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",this.failure);
         this.loader.contentLoaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",this.failure);
         this.loader.contentLoaderInfo.addEventListener("complete",this.loaded);
         this.loader.contentLoaderInfo.addEventListener("ioError",this.io);
         this.loader.contentLoaderInfo.addEventListener("securityError",this.io);
         fileHandler.note("AIR " + NativeApplication.nativeApplication.runtimeVersion + " " + stage.stageWidth + "x" + stage.stageHeight);
         this.loader.load(new URLRequest(File.applicationDirectory.resolvePath(_loc3_[1]).url),new LoaderContext(false,this.domain));
      }

      private function io(param1:Event) : void
      {
         ++this.errors;
         fileHandler.note(String(param1));
      }

      private function failure(param1:UncaughtErrorEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         param1.preventDefault();
         ++this.errors;
         var _loc2_:Error = param1.error as Error;
         if(this.errors <= 10)
         {
            fileHandler.note("ERROR " + param1.error + " " + (_loc2_ ? _loc2_.getStackTrace() : ""));
         }
         if(Boolean(_loc2_ && _loc2_.errorID == 1010) && Boolean(this.test) && this.domain.hasDefinition("LocalServerMethod"))
         {
            _loc3_ = this.domain.getDefinition("LocalServerMethod")["curSave"];
            _loc4_ = this.domain.getDefinition("LocalHold")["saveInfo"];
            fileHandler.note("save diagnostic active=" + _loc4_[0].active + " linked=" + (_loc3_ === _loc4_[0].data) + " currentBuffs=" + (_loc3_ && _loc3_.buffs is Array) + " firstSlotBuffs=" + (_loc4_[0].data && _loc4_[0].data.buffs is Array));
            if(Boolean(this.errors == 1 && _loc3_ && _loc3_.buffs === undefined) && Boolean(_loc4_[0].active == 1) && _loc4_[0].data.buffs is Array)
            {
               this.earlySave = true;
            }
         }
      }

      private function loaded(param1:Event) : void
      {
         this.game = this.loader.content as MovieClip;
         fileHandler.note("loaded " + getQualifiedClassName(this.game));
         stage.addChild(this.game);
         this.game.play();
         fileHandler.note("on stage");
      }

      private function finish(param1:Event = null) : void
      {
         var _loc2_:Array = [];
         if(this.domain.hasDefinition("devlocal.OnlyLocal"))
         {
            _loc2_ = this.domain.getDefinition("devlocal.OnlyLocal")["denied"];
         }
         var _loc3_:Object = {
            "entry":getQualifiedClassName(this.game),
            "errors":this.errors,
            "configs":fileHandler.configs,
            "writes":fileHandler.writes,
            "denied":fileHandler.denied,
            "blocked":_loc2_.length,
            "requests":_loc2_.slice(0,8)
         };
         fileHandler.note("finish " + JSON.stringify(_loc3_));
         this.dump("result.json",JSON.stringify(_loc3_)); this.dump("frames.json",JSON.stringify(frames));
         if(this.test)
         {
            NativeApplication.nativeApplication.exit(this.errors ? 2 : 0);
         }
      }

      private function dump(param1:String, param2:*) : void
      {
         var name:String = param1;
         var value:* = param2;
         var f:FileStream = new FileStream();
         f.open(this.run.resolvePath(name),FileMode.WRITE);
         try
         {
            if(value is ByteArray)
            {
               f.writeBytes(value);
            }
            else
            {
               f.writeUTFBytes(value);
            }
         }
         finally
         {
            f.close();
         }
      }

      private function tree(param1:DisplayObject, param2:int = 0) : String
      {
         var _loc5_:Rectangle = null;
         var _loc6_:int = 0;
         if(!param1 || !param1.visible || param1.alpha == 0 || param2 > 18)
         {
            return "";
         }
         var _loc3_:String = "";
         if(!(param1 is Bitmap || param1 is Shape))
         {
            _loc5_ = param1.getBounds(stage);
            _loc3_ = new Array(param2 + 1).join(" ") + getQualifiedClassName(param1) + " " + param1.name + " " + [int(_loc5_.x),int(_loc5_.y),int(_loc5_.width),int(_loc5_.height)].join(",") + (param1 is TextField ? " text=" + TextField(param1).text : "") + "\n";
         }
         var _loc4_:DisplayObjectContainer = param1 as DisplayObjectContainer;
         if(_loc4_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.numChildren)
            {
               _loc3_ += this.tree(_loc4_.getChildAt(_loc6_),param2 + 1);
               _loc6_++;
            }
         }
         return _loc3_;
      }

      private function find(param1:DisplayObject, param2:String, param3:String = "") : DisplayObject
      {
         var _loc5_:int = 0;
         var _loc6_:DisplayObject = null;
         if(!param1 || !param1.visible || param1.alpha == 0)
         {
            return null;
         }
         if((param1.name == param2 || getQualifiedClassName(param1) == param2) && (!param3 || param1.parent.name == param3 || getQualifiedClassName(param1.parent) == param3))
         {
            return param1;
         }
         var _loc4_:DisplayObjectContainer = param1 as DisplayObjectContainer;
         if(_loc4_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc4_.numChildren)
            {
               _loc6_ = this.find(_loc4_.getChildAt(_loc5_),param2,param3);
               if(_loc6_)
               {
                  return _loc6_;
               }
               _loc5_++;
            }
         }
         return null;
      }

      private function findAny(node:DisplayObject, name:String):DisplayObject
      {
         if(!node) return null;
         if(node.name == name || getQualifiedClassName(node) == name) return node;
         var group:DisplayObjectContainer = node as DisplayObjectContainer;
         if(group) for(var i:int=0;i<group.numChildren;i++) {
            var found:DisplayObject = findAny(group.getChildAt(i),name);
            if(found) return found;
         }
         return null;
      }

      private function walk(node:DisplayObject, name:String, result:Array):void
      {
         if(!node || !node.visible || node.alpha == 0) return;
         if(node.name == name || getQualifiedClassName(node) == name) result.push(node);
         var d:DisplayObjectContainer = node as DisplayObjectContainer;
         if(d) for(var i:int=0;i<d.numChildren;i++) walk(d.getChildAt(i),name,result);
      }

      private function findBagSlot(node:DisplayObject,id:int):Object
      {
         if(!node) return null;
         if(getQualifiedClassName(node)=="modules.utils.prop::PropBody" && Object(node).prop && Object(node).prop.ID == id) return node;
         var group:DisplayObjectContainer=node as DisplayObjectContainer;
         if(group) for(var i:int=0;i<group.numChildren;i++) {
            var slot:Object=findBagSlot(group.getChildAt(i),id);
            if(slot) return slot;
         }
         return null;
      }

      private function collectText(node:DisplayObject):String
      {
         if(node is TextField) return TextField(node).text + "\n";
         var group:DisplayObjectContainer=node as DisplayObjectContainer, result:String="";
         if(group) for(var i:int=0;i<group.numChildren;i++) result+=collectText(group.getChildAt(i));
         return result;
      }

      private function collectTextMetrics(node:DisplayObject,result:Array):void
      {
         if(node is TextField) {
            var field:TextField = node as TextField;
            if(field.text.length > 2) {
               var format:TextFormat = field.getTextFormat();
               result.push({text:field.text,width:field.width,height:field.height,
                  scaleX:field.scaleX,scaleY:field.scaleY,textWidth:field.textWidth,
                  textHeight:field.textHeight,font:format.font,size:format.size});
            }
            return;
         }
         var group:DisplayObjectContainer = node as DisplayObjectContainer;
         if(group) for(var i:int = 0; i < group.numChildren; i++)
            collectTextMetrics(group.getChildAt(i),result);
      }

      private function collectShopLayout(node:DisplayObject,result:Object):void
      {
         if(!node || !node.visible) return;
         var bounds:Rectangle = node.getBounds(stage);
         if(node is TextField) {
            var field:TextField = node as TextField;
            if(field.text.length > 0) {
               var format:TextFormat = field.getTextFormat();
               result.text.push({name:node.name,text:field.text,width:field.width,height:field.height,
                  bounds:[bounds.x,bounds.y,bounds.width,bounds.height],scaleX:field.scaleX,
                  scaleY:field.scaleY,textWidth:field.textWidth,textHeight:field.textHeight,
                  font:format.font,size:format.size,leading:format.leading});
            }
         }
         if(node is SimpleButton || node.name.indexOf("btn") >= 0 || node.name.indexOf("Btn") >= 0) {
            result.controls.push({name:node.name,kind:getQualifiedClassName(node),
               bounds:[bounds.x,bounds.y,bounds.width,bounds.height]});
         }
         if(node is Bitmap) {
            result.bitmaps.push({name:node.name,bounds:[bounds.x,bounds.y,bounds.width,bounds.height]});
         }
         var group:DisplayObjectContainer = node as DisplayObjectContainer;
         if(group) for(var i:int = 0; i < group.numChildren; i++)
            collectShopLayout(group.getChildAt(i),result);
      }

      // Test-only probes for isolated profiles. Never write the page index or rewards.
      private function extraProbe(a:Array):void
      {
         var data:Object = {};
         var bag:DisplayObject = find(stage,"modules.backPack::BackPackModule");
         if(a[1] == "low-vip" || a[1] == "vip-page") {
            var vip:Object = domain.getDefinition("models.managers.VipModelManager")["getIns"]();
            var users:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]();
            var current:Object = users.getCurretPlayerInfo(), rootPlayer:Object = users.getRootPlayInfo();
            if(a[1] == "low-vip") {
               data.initial = [vip.vipLevel,current.vipLevel,rootPlayer.vipLevel];
               data.bagOpen = Boolean(bag);
               vip.setVipData(0,0);
               current.vipLevel = current.vipExp = rootPlayer.vipLevel = rootPlayer.vipExp = 0;
            } else if(bag) {
               data.tab = Object(bag).tabbarIndex;
               var bar:Object = find(bag,"org.moon.sun::McNextPrevNumBar");
               data.page = bar ? bar.getCurrentPaget() : null;
               var labels:Array = [];
               walk(bar as DisplayObject,"label",labels);
               data.labels = [];
               for each(var label:TextField in labels) data.labels.push(label.text);
            }
            data.vip = [vip.vipLevel,current.vipLevel,rootPlayer.vipLevel];
         } else if(a[1] == "alpaca-probe") {
            var activity:DisplayObject = find(stage,"modules.activity::ActivityModule");
            var cards:Array = [];
            walk(activity,"IconBtn",cards);
            walk(activity,"::IconBtn",cards);
            data.cards = cards.length;
            var view:DisplayObject = find(stage,"modules.activity.view::ActivityCopyView");
            data.open = Boolean(view);
            if(view) {
               data.id = Object(view).dataVo.id;
               data.copy = Object(view).copyId;
               data.enter = Boolean(find(view,"btn_jrfb"));
               data.text = collectText(view);
            }
         } else if(a[1] == "special-open") {
            var slot:Object = findBagSlot(bag,int(a[3]));
            if(slot) slot.newDispatchEvent("click");
            var menu:DisplayObjectContainer = find(stage,"::BackpackMenu") as DisplayObjectContainer;
            var useItem:Object = menu ? menu.getChildByName("3") : null;
            data.single = Boolean(useItem);
            data.batch = Boolean(menu && (menu.getChildByName("12") || menu.getChildByName("13")));
            if(useItem) useItem.newDispatchEvent("event-up");
         } else if(a[1] == "special-panel") {
            var panel:DisplayObject = find(stage,"modules.backPack.view::SelectPropBoxView");
            data.open = Boolean(panel);
            data.batch = Boolean(find(stage,"modules.batch::BatchModule"));
            if(panel) {
               data.item = Object(panel).param.itemId;
               data.index = Object(panel).selectIndex;
               data.controls = Boolean(find(panel,"btn_sure") && find(panel,"btn_cancel"));
               if(a.length > 3) {
                  var choice:Object = findBagSlot(panel,int(a[3]));
                  if(choice) choice.newDispatchEvent("click");
               }
            }
         } else if(a[1] == "refine-page-probe") {
            var refineBag:DisplayObject = findAny(stage,"modules.refine.view::BagView");
            var pageControl:Object = findAny(refineBag,"org.moon.sun::McNextPrevNumBar");
            if(!refineBag || !pageControl) throw new Error("Refine bag page control unavailable bag=" + Boolean(refineBag));
            var numberLabels:Array = [];
            walk(pageControl as DisplayObject,"label",numberLabels);
            var labelRects:Array = [];
            for each(var pageLabel:TextField in numberLabels) {
               var labelBounds:Rectangle = pageLabel.getBounds(stage);
               labelRects.push({text:pageLabel.text,x:labelBounds.x,y:labelBounds.y,
                  width:labelBounds.width,height:labelBounds.height});
            }
            var barBounds:Rectangle = (pageControl as DisplayObject).getBounds(stage);
            if((pageControl as DisplayObjectContainer).numChildren < 7)
               throw new Error("Refine page arrows unavailable");
            data.before = pageControl.getCurrentPaget();
            data.visible = refineBag.visible && (pageControl as DisplayObject).visible;
            data.labels = labelRects;
            data.controlBounds = [barBounds.x,barBounds.y,barBounds.width,barBounds.height];
            var nextArrow:DisplayObject = DisplayObjectContainer(pageControl).getChildAt(1);
            for(var pageStep:int = 0; pageStep < 19; pageStep++) {
               nextArrow.dispatchEvent(new MouseEvent("mouseDown",true,false,1,1));
               nextArrow.dispatchEvent(new MouseEvent("mouseUp",true,false,1,1));
               nextArrow.dispatchEvent(new MouseEvent("click",true,false,1,1));
            }
            data.last = pageControl.getCurrentPaget();
            var lastLabels:Array = [];
            walk(pageControl as DisplayObject,"label",lastLabels);
            data.lastLabels = [];
            for each(var lastLabel:TextField in lastLabels) data.lastLabels.push(lastLabel.text);
            var previousArrow:DisplayObject = DisplayObjectContainer(pageControl).getChildAt(0);
            previousArrow.dispatchEvent(new MouseEvent("mouseDown",true,false,1,1));
            previousArrow.dispatchEvent(new MouseEvent("mouseUp",true,false,1,1));
            previousArrow.dispatchEvent(new MouseEvent("click",true,false,1,1));
            data.previous = pageControl.getCurrentPaget();
            data.moduleTab = Object(find(stage,"modules.refine::RefineModule")).tabBarIndex;
         } else if(a[1] == "refine-pages-fixture") {
            var refineUser:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]();
            refineUser.getCurretPlayerInfo().itemsBag.itemCount = 500;
            fileHandler.note("refine isolated capacity set to 500 slots");
         }
         dump("obs-" + a[2] + ".json",JSON.stringify(data));
      }

      private var recipeIds:Array = [];
      private var recipeProps:Array = [];

      private function hasRecipeImage(prop:Object):Boolean
      {
         if(!prop.hasIcon || !prop.numChildren) return false;
         var image:Bitmap = prop.getChildAt(0) as Bitmap;
         return image && image.visible && image.alpha > 0 && image.bitmapData &&
            !image.bitmapData.getColorBoundsRect(0xff000000,0,false).isEmpty();
      }

      private function recipeIcons(action:String):void
      {
         var manager:Object = domain.getDefinition("modules.refine.model.RefineModelManager")["getIns"]();
         var book:DisplayObject = find(stage,"modules.refine.view::HandbookView");
         var control:Object = find(book,"org.moon.sun::McNextPrevNumBar");
         if(!control) throw new Error("Missing recipe handbook");
         if(action == "page") {
            var entries:Array = manager.handBookData(2);
            for(var index:int = 0; index < entries.length; index++) {
               if(entries[index].id == 144200024) {
                  control.setCurrentPaget(1 + int(index / 4));
                  return;
               }
            }
            throw new Error("Missing blue firework recipe");
         }
         var prop:Object;
         if(action == "start") {
            var cells:Array = [], shown:Array = [], blank:Array = [];
            walk(book,"modules.utils.prop::Prop",cells);
            for each(prop in cells) {
               shown.push(prop.ID);
               if(!hasRecipeImage(prop)) blank.push(prop.ID);
            }
            var ids:Object = {};
            for each(var recipe:Object in manager.composeVos) {
               ids[recipe.id] = true;
               for each(var group:String in recipe.itemIds) {
                  for each(var material:String in group.split(",")) ids[material] = true;
               }
            }
            for(var key:String in ids) recipeIds.push(int(key));
            dump("obs-book.json",JSON.stringify({shown:shown,blank:blank,page:control.getCurrentPaget(),
                 recipes:manager.composeVos.length,ids:recipeIds}));
         } else if(action == "load") {
            var PropClass:Class = domain.getDefinition("modules.utils.prop.Prop") as Class;
            var end:int = Math.min(recipeIds.length,recipeProps.length + 50);
            while(recipeProps.length < end) recipeProps.push(new PropClass(recipeIds[recipeProps.length]));
         } else if(action == "check") {
            var failed:Array = [];
            for each(prop in recipeProps) {
               if(!hasRecipeImage(prop)) failed.push(prop.ID);
               prop.dispose();
            }
            dump("obs-icons.json",JSON.stringify({checked:recipeProps.length,failed:failed}));
            recipeProps = [];
         }
      }

      private function mapFrames(node:DisplayObject, depth:int, rows:Array):void
      {
         if(!node || depth > 4) return;
         var clip:MovieClip = node as MovieClip;
         var info:Array = [node.name,clip ? clip.currentFrame : 0,clip ? clip.totalFrames : 0,node.alpha,node.filters.length];
         if(clip) info.push(clip.mouseEnabled,clip.isPlaying);
         if(node.filters.length) info.push(String(node.filters[0]));
         rows.push(info);
         if(clip) for(var child:int = 0; child < clip.numChildren; child++) mapFrames(clip.getChildAt(child),depth+1,rows);
      }

      private var menuWait:int = 0;

      private function roundThree(a:Array):void {
         var save:Object = domain.getDefinition("LocalServerMethod")["curSave"];
         var user:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]().getCurretPlayerInfo();
         var role:Object = user.currentUserVo;
         var data:Object = {};
         var bag:Object = find(stage,"modules.backPack::BackPackModule");
         if(a[1]=="r3-animal") {
            var animal:* =domain.getDefinition("LocalServerAnimalHandler") as Class;
            var pet7:Object=save.petList.pets[0], horse7:Object=save.horseList.horses[0];
            var pm7:Object=domain.getDefinition("modules.pet.model.PetModelManager")["getIns"]();
            var hm7:Object=domain.getDefinition("modules.horse.model.HorseModelManager")["getIns"]();
            var pv7:Object=user.petListVo.getPetInfoVoByEntityId("pet-r7");
            var hv7:Object=user.horseListVo.getHorseInfoVoByEntityId("horse-r7");
            data.stats=[pv7.petConfigVo.reHP,hv7.horseConfigVo.reHP,pv7.petItemVo.capacity,pv7.petConfigVo.id,hv7.horseConfigVo.id];
            if(a[3]=="battle") {
               data.camp=[];
               var camp7:* =domain.getDefinition("models.managers.BattleModelManager")["getIns"]().getCamp1();
               for each(var member7:Object in camp7) {
                  var entry7:Object={entity:getQualifiedClassName(member7),skills:{}};
                  data.camp.push(entry7);
                  if(!("userVo" in member7) || !member7.userVo || !member7.userVo.configVo) continue;
                  entry7.kind=getQualifiedClassName(member7.userVo);
                  entry7.id=member7.userVo.configVo.id;
                  for each(var skill7:Object in member7.userVo.configVo.skills) {
                     if(skill7 && skill7.level>0) entry7.skills[skill7.id]=skill7.level;
                  }
               }
            }
            if(a[3]=="boundary") {
               animal.updatePetLevel(110,pet7);
               animal.updateHorseLevel(110,horse7);
            }
            if(a[3]=="roll") {
               data.petRolls=[]; data.horseRolls=[];
               for(var n7:int=0;n7<24;n7++) {
                  var pc:Object=JSON.parse(JSON.stringify(pet7));
                  var hc:Object=JSON.parse(JSON.stringify(horse7));
                  animal.updatePetLevel(4000000,pc);
                  animal.updateHorseLevel(4000000,hc);
                  data.petRolls.push([pc.level,pc.fightSkills]);
                  data.horseRolls.push([hc.level,hc.fightSkills]);
               }
            }
            if(a[3]=="request") {
               var animalRequest:Class=domain.getDefinition("models.vo.RequestVO") as Class;
               var animalReply:Function=function(reply:Object):void {
                  dump("obs-"+a[2]+"-reply.json",JSON.stringify(reply));
                  if(reply.code!=200) return;
                  pm7.currentPet=pv7; hm7.currentHorse=hv7;
                  switch(a[4]) {
                     case "equipPet": pm7.putonPetEquip(reply); break;
                     case "unEquipPet": pm7.getoutPetEquip(reply); break;
                     case "equipHorse": hm7.putonHorseEquip(reply); break;
                     case "unEquipHorse": hm7.getoutHorseEquip(reply); break;
                     default:
                        if(reply.pet) user.petListVo.getPetInfoVoByEntityId(reply.pet.entityId).updateData(reply.pet);
                        if(reply.horse) user.horseListVo.getHorseInfoVoByEntityId(reply.horse.entityId).updateData(reply.horse);
                  }
               };
               var request7:Object=new animalRequest("scene.animalHandler."+a[4],a[5],animalReply);
               request7.noShowError=true;
               request7.allwayCallBack=animalReply;
               domain.getDefinition("modules.ApplicationFacade")["getInstance"]().sendNotification("cmdRequestServer",request7);
            }
            data.pets=save.petList.pets; data.horses=save.horseList.horses;
            data.equips=save.equipsBag.items; data.items=save.itemsBag.items;
            data.gem=domain.getDefinition("LocalHold")["saveInfo"][9].gem;
            dump("obs-"+a[2]+".json",JSON.stringify(data));
            return;
         }
         if(a[1]=="r3-six") {
            var wing6:Object=find(stage,"modules.wing.view::WingBagView");
            var store6:Object=find(stage,"::WarehouseItem");
            var panel6:DisplayObject=(wing6 || store6) as DisplayObject;
            var page6:Object=find(panel6,"org.moon.sun::McNextPrevNumBar");
            var field6:TextField=find(panel6,"warehouseSearch") as TextField;
            var jump6:TextField=find(panel6,"warehousePage") as TextField;
            if(a[3]=="grant") {
               data.full=user.getIsFeatherBgFull();
               data.capacity=user.featherBag.itemCount;
               var facade6:Object=domain.getDefinition("modules.ApplicationFacade")["getInstance"]();
               var request6:Class=domain.getDefinition("models.vo.RequestVO") as Class;
               var gift6:Object=new request6("scene.playerHandler.useItem1",{itemId:199000142,pNum:1,selectIndex:0},
                  function(reply:Object):void {
                     dump("obs-granted.json",JSON.stringify(reply.feathers));
                     facade6.sendNotification("CMD_GET_REWARD",{feathers:reply.feathers,showTips:false});
                  });
               facade6.sendNotification("cmdRequestServer",gift6);
            }
            if(a[3]=="page") page6.setCurrentPaget(a[4]);
            if(a[3]=="jump") {
               jump6.text=String(a[4]);
               jump6.dispatchEvent(new KeyboardEvent("keyDown",true,false,0,13));
            }
            if(a[3]=="search") {
               field6.text=a[4];
               field6.dispatchEvent(new Event("change"));
            }
            if(a[3]=="clear") find(panel6,"warehouseClear").dispatchEvent(new MouseEvent("click",true));
            if(a[3]=="put" || a[3]=="take") {
               var item6:Object=findBagSlot(a[3]=="put" ? find(stage,"::PackItem") : panel6,a[4]);
               data.delivered=Boolean(item6);
               if(item6) item6.newDispatchEvent("click");
            }
            page6=find(panel6,"org.moon.sun::McNextPrevNumBar");
            data.page=page6 ? page6.getCurrentPaget() : 0;
            data.cells=[];
            var cells6:Array=[];
            walk(panel6,"modules.utils.prop::PropBody",cells6);
            for each(var cell6:Object in cells6) if(cell6.prop) {
               data.cells.push([cell6.prop.ID,cell6.prop.itemVo.entityId,cell6.prop.hasIcon]);
               if(a[3]=="single" && !data.single && cell6.prop.ID==691000001) {
                  data.single=cell6.prop.itemVo.entityId;
                  wing6.newDispatchEvent("RESOLVE",{eId:data.single,quality:1});
               }
            }
            if(store6) {
               data.capacity=user.warehouseBag.itemCount;
               data.used=user.warehouseBag.itemVos.length;
               data.count=save.WareHouse.items.length;
               data.inventory=[user.warehouseBag.getItemNumById(172300001),user.itemsBag.getItemNumById(172300001)];
               data.saved=[];
               for each(var bag6:Object in [save.WareHouse,save.itemsBag]) {
                  var amount6:int=0;
                  for each(var it6:Object in bag6.items) if(it6.id==172300001) amount6+=it6.count;
                  data.saved.push(amount6);
               }
            }
            dump("obs-"+a[2]+".json",JSON.stringify(data));
            return;
         }
         if(a[1]=="r3-xumi") {
            var manager:Object = domain.getDefinition("modules.shop.model.ShopModelManager")["getIns"]();
            var levels:Object = domain.getDefinition("models.managers.LevelModelManager")["getIns"]();
            var battle:Object = domain.getDefinition("models.managers.BattleModelManager")["getIns"]();
            var activity:Object = domain.getDefinition("modules.activity.model.ActivityModelManager")["getIns"]();
            data.town = Boolean(find(stage,"viewers.container::TownBattleMap"));
            data.level = battle.levelInfo ? battle.levelInfo.id : 0;
            data.gates = [];
            for each(var levelId:int in a[3]) {
               var level:Object = levels.getLevelByID(levelId);
               data.gates.push([level.id,level.dailyCount,level.passNum,level.getCanEnter(false),level.getCanEnter_gameover(false)]);
            }
            var worldBtn:DisplayObject=find(stage,"btn_sj");
            data.world=worldBtn ? [worldBtn.getBounds(stage).x,worldBtn.getBounds(stage).y,worldBtn.getBounds(stage).width] : [];
            data.tree=[];
            for(var node5:DisplayObject=worldBtn;node5;node5=node5.parent)
               data.tree.push([getQualifiedClassName(node5),node5.scaleX]);
            data.vouchers=save.baoQuan;
            data.integral5=save.integralActivity ? save.integralActivity.integral : null;
            data.stageSize=[stage.scaleMode,stage.stageWidth,stage.stageHeight,stage.nativeWindow.width,stage.nativeWindow.height];
            data.history=save.copyHistory;
            data.stock=save.shopBuyNum;
            data.bag=save.itemsBag.items;
            data.liveBag={};
            for each(var testItem:int in [143200001,163300003,143200009,193400001,143200012,139300019])
               data.liveBag[testItem]=user.itemsBag.getItemNumById(testItem);
            data.activityCoins=[save.yuanxiaoCoin,save.xinYuanBi,save.beiKe,save.composeSeed ? save.composeSeed.points : null];
            data.equipment=save.equipsBag;
            data.fashions=save.fashionsBag;
            data.week=save.weekBuyGoodsNum;
            data.coins=[user.arenaCoin,save.arenaCoin,user.spirit,save.spirit];
            data.catalog={};
            for each(var kind:int in a[4]) {
               manager.shopType=kind;
               var offers:Array=[];
               for each(var offer:Object in manager.newShopVos)
                  offers.push([offer.id,offer.itemId,offer.num,offer.changeID,offer.purchaseNum,offer.purchaseMaxNum,offer.weekPurchaseMaxNum,offer.name,offer.shelfTime,offer.underTime]);
               data.catalog[kind]=offers;
            }
            if(a[5]) {
               var act:Object=domain.getDefinition("models.vo.module.ItemVoManager")["getIns"]().getActivityById(a[5]);
               act.shelfTime="2000/1/1-00:00:00";
               act.underTime="2001/1/1-00:00:00";
               data.expired=activity.activityIsOpenById(a[5]);
            }
            if(a[6]) {
               var requestClass:Class=domain.getDefinition("models.vo.RequestVO") as Class;
               var shopRequest:Object=new requestClass("scene.itemHandler.generalShop",{goodsId:a[6],num:1,type:0},
                  function(response:Object):void {dump("obs-"+a[2]+"-response.json",JSON.stringify(response));});
               shopRequest.allwayCallBack = shopRequest.callBackFunc;
               domain.getDefinition("modules.ApplicationFacade")["getInstance"]().sendNotification("cmdRequestServer",shopRequest);
            }
            dump("obs-"+a[2]+".json",JSON.stringify(data));
            return;
         }
         if(a[1]=="r3-probe") {
            data.pets=save.petList.pets;
            data.material=user.itemsBag.getItemNumById(172300001);
            data.wings=save.wingList.p1;
            data.feathers=save.featherBag.items;
            data.live=[];
            for each(var feather:Object in user.featherBag.itemVos) data.live.push(feather.entityId);
            var cancel:Object=find(stage,"modules.utils::CancelButtonView");
            data.cancel=Boolean(cancel);
            data.modules=[];
            for(var mod:String in domain.getDefinition("models.managers.ModuleManager")["getIns"]().module) data.modules.push(mod);
            var slots:Array=[];
            var skills:Array=[];
            var petSkillManager:Object=domain.getDefinition("modules.pet.model.PetModelManager")["getIns"]();
            var petSkillConfigs:Object=petSkillManager.petSkillConfigVos;
            var skillRules:Object=domain.getDefinition("modules.pet.model.PetSkillRules");
            data.skillTableRecordCount=petSkillConfigs.length;
            var currentPetProbe:Object=petSkillManager.currentPet;
            data.hasCurrentPet=Boolean(currentPetProbe && currentPetProbe.petConfigVo);
            if(data.hasCurrentPet)
               data.skillCapacity=skillRules["getLearnableSkillIds"](currentPetProbe.petConfigVo).length;
            data.skillPageCount=data.hasCurrentPet ? Math.ceil(data.skillCapacity/17) : 0;
            walk(stage,"modules.utils.propskill::PropBodySkill",slots);
            for each(var cell:Object in slots) {
               var area:Rectangle=cell.getBounds(stage);
               skills.push([cell.prop ? cell.prop.ID : 0,Boolean(cell.lock),Boolean(cell.learnBtn),area.right,area.bottom,
                            cell.prop && cell.prop.numChildren ? cell.prop.getChildAt(0).width : 0,Boolean(cell.visible)]);
            }
            data.skills=skills;
            slots=[];
            walk(find(stage,"modules.backPack.view::SelectPropBoxView"),"modules.utils.prop::PropBody",slots);
            data.icons=[];
            for each(cell in slots) if(cell.prop) data.icons.push([cell.prop.ID,cell.prop.hasIcon,cell.prop.itemVo.count]);
            if(a[3]=="cancel" && cancel) {
               var cancelTarget:DisplayObject=cancel.getChildAt(cancel.numChildren-1);
               for each(var phase:String in ["rollOver","mouseDown","mouseUp","click"])
                  cancelTarget.dispatchEvent(new MouseEvent(phase,true,false,1,1));
            }
            if(a[3]=="batch") {
               var dialog:Object=find(stage,"ItemAgainSure") || find(stage,"::ItemAgainSure");
               data.dialog=Boolean(dialog);
               slots=[];
               walk(dialog as DisplayObject,"Item",slots);
               walk(dialog as DisplayObject,"::Item",slots);
               data.selected=[];
               for each(cell in slots) if(a[4].indexOf(cell.quality)>=0) {
                  cell.dispatchEvent(new MouseEvent("click",true));
                  if(cell.hasSelect) data.selected.push(cell.quality);
               }
               if(dialog && data.selected.length) dialog.newDispatchEvent("event-click",true);
            }
            if(a[3]=="single") {
               var wingBag:Object=find(stage,"modules.wing.view::WingBagView");
               data.wingBag=Boolean(wingBag);
               if(wingBag) wingBag.newDispatchEvent("RESOLVE",{eId:a[4],quality:1});
            }
            if(a[3]=="selectWing") {
               var chosenWing:Object=domain.getDefinition("models.vo.module.ItemVoManager")["getIns"]().getWingVoById(a[4]);
               domain.getDefinition("modules.ApplicationFacade")["getInstance"]().sendNotification("SELECT_WING",chosenWing);
            }
            if(a[3]=="wash") {
               var washPanel:Object=find(stage,"modules.wing.view::FeatherWashView");
               if(!washPanel) throw new Error("Missing feather view");
               washPanel.newDispatchEvent("event-click",a[4]);
            }
            if(a[3]=="compare") {
               var comparison:DisplayObject=find(stage,"modules.horse.view.refine::EquipWashSureView");
               if(!comparison) throw new Error("No feather comparison");
               data.text=collectText(comparison);
            }
            if(a[3]=="request") {
               var req:Class=domain.getDefinition("models.vo.RequestVO") as Class;
               var cb:Function=function(reply:Object):void {
                  dump("obs-"+a[2]+"-reply.json",JSON.stringify(reply));
               };
               var query:Object=new req("scene.equipSecondHandler."+a[4],a[5],cb);
               query.allwayCallBack=cb;
               query.noShowError=true;
               domain.getDefinition("modules.ApplicationFacade")["getInstance"]().sendNotification("cmdRequestServer",query);
            }
            if(a[3]=="catalog") {
               var goods:Object=domain.getDefinition("modules.shop.model.ShopModelManager")["getIns"]().getShopVoById(6094);
               var m:Object=domain.getDefinition("modules.mall.model.MallModelManager")["getIns"]().getMallVoById(12323);
               data.limits=[goods.shelfTime,goods.underTime,goods.purchaseMaxNum,goods.weekPurchaseMaxNum,m.shelfTime,m.underTime,m.purchaseMaxNum];
            }
            dump("obs-"+a[2]+".json",JSON.stringify(data));
            return;
         }
         if(a[1]=="r3-town") {
            var top:Object = find(stage,"viewers.container.uis::ToolTopBarViewer");
            if(!top) throw new Error("Missing town toolbar");
            var bar:DisplayObjectContainer = top.topTool;
            data.entries=[];
            for(var k:int=0;k<bar.numChildren;k++) {
               var b:DisplayObject=bar.getChildAt(k);
               if(!b.visible || b.alpha==0 || !(b is flash.display.SimpleButton || b.name.indexOf("townTab")==0 || b==top.getMc("btn_xswj") || b==top.getMc("btn_tq"))) continue;
               var bounds:Object=b.getBounds(stage);
               data.entries.push([b.name,bounds.x,bounds.y,bounds.width,bounds.height]);
               if(b.name==a[3]) data.target=k;
            }
            dump("obs-"+a[2]+".json",JSON.stringify(data));
            if(a[3] && data.hasOwnProperty("target")) bar.getChildAt(data.target).dispatchEvent(new MouseEvent("click",true));
            return;
         }
         if(a[1]=="r3-wear") {
            var slot:Object = findBagSlot(bag as DisplayObject,a[3]);
            if(!slot) throw new Error("Missing fashion " + a[3]);
            slot.newDispatchEvent("click");
            var menu:DisplayObjectContainer = find(stage,"::BackpackMenu") as DisplayObjectContainer;
            var wear:Object = menu ? menu.getChildByName("1") : null;
            if(!wear) throw new Error("No wear action");
            wear.newDispatchEvent("event-up");
            return;
         }
         if(a[1]=="r3-sound") {
            var panel:Object = find(stage,"modules.systemset.view::SoundSetView");
            if(!panel) throw new Error("Missing sound panel");
            panel.newDispatchEvent("event-up",{type:a[2],value:a[3]});
            return;
         }
         if(a[1]=="r3-shop") {
            var shop:Object = domain.getDefinition("modules.shop.model.ShopModelManager")["getIns"]();
            var view:DisplayObject = find(stage,"modules.shop.view::"+(a.length>5 ? a[5] : "ShopPetView"));
            if(!view) throw new Error("Missing pet shop");
            data.goods = [];
            var index:int = -1;
            for each(var row:Object in shop.newShopVos) {
               if(row.itemId==a[3] && index<0) index=data.goods.length;
               data.goods.push([row.id,row.itemId,row.num,row.changeID,row.purchaseNum,row.petjjcMoney,row.consumeSpirit,row.purchaseMaxNum,row.weekPurchaseMaxNum,row.consumeYB]);
            }
            if(index>=0) {
               var tabs:Object = find(view,"org.moon.sun::McTabBar");
               tabs.tabbarIndex = int(index/9);
               var item:Object = find(view,"item_"+(index%9+1));
               data.item = item.vo.id;
               var btn:DisplayObject = find(item as DisplayObject,item.vo.changeID=="-1" ? "btn_gm" : "btn_dh");
               data.button = btn && btn.visible ? btn.name : "";
               var limitField:TextField=find(item as DisplayObject,"limitTxt") as TextField;
               data.limitText=limitField ? limitField.text : "";
               var quantityField:TextField=find(item as DisplayObject,"txt_sl") as TextField;
               if(a[4] && btn) {
                  if(quantityField) quantityField.text="1";
                  btn.dispatchEvent(new MouseEvent("click",true));
               }
            }
         } else {
            var sys:Object=domain.getDefinition("models.GameData")["systemData"].readSo();
            var music:Object=domain.getDefinition("models.managers.MusicManager")["getIns"]();
            data.sound = [sys.soundBackground,sys.soundEffect,sys.gameSound,sys.gameSoundNewOld,music.isCloseVom];
            data.volume=[music.backgroundVolume,music.effectVolume];
            data.charID=role.charID;
            data.settings=Boolean(find(stage,"modules.systemset::SystemSetModule"));
            data.store=save.clientStore;
            data.bagOpen=Boolean(bag);
            data.worn=[];
            data.saved=[];
            for each(var part:String in ["suit","fashionWeapon"]) {
               var live:Object=role.equipments[part], stored:Object=save.p1.equipments[part];
               data.worn.push(live ? live.id : 0);
               data.saved.push(stored && stored!=-1 ? stored.id : 0);
            }
            data.show=[role.showFashion,save.p1.showFashion];
            data.items=[];
            for each(var inv:Object in save.fashionsBag.items) data.items.push(inv.id);
            data.equips=[];
            for each(inv in save.equipsBag.items) data.equips.push(inv.id);
            data.pets=save.petList.pets;
            data.stock=save.shopBuyNum;
            data.bag=save.itemsBag.items;
            data.liveBag={};
            for each(var testItem:int in [143200001,163300003,143200009,193400001,143200012,139300019])
               data.liveBag[testItem]=user.itemsBag.getItemNumById(testItem);
            data.activityCoins=[save.yuanxiaoCoin,save.xinYuanBi,save.beiKe,save.composeSeed ? save.composeSeed.points : null];
            data.equipment=save.equipsBag;
            data.fashions=save.fashionsBag;
            data.coins=[user.petArenaCoin,save.petArenaCoin];
         }
         dump("obs-"+a[2]+".json",JSON.stringify(data));
      }

      private function tick() : void
      {
         var a:Array = null;
         var target:DisplayObject = null;
         var b:BitmapData = null;
         if(Boolean(this.ready < 0 && this.domain.hasDefinition("models.GameData")) && Boolean(this.domain.getDefinition("models.GameData")["isLogin"]) && Boolean(this.game))
         {
            this.ready = getTimer();
            fileHandler.note("login ready");
         }
         if(!this.script.length)
         {
            return;
         }
         if(this.ready < 0 && getTimer() - this.start < 18000 && !this.errors)
         {
            return;
         }
         if(getTimer() - (this.ready < 0 ? this.start : this.ready) < this.script[0][0])
         {
            return;
         }
         // Slow asset loads can outlast the nominal start time. Keep relative test intervals.
         if(script[0][1]=="click" && script[0][2]=="btn_start" && ready>=0) {
            if(!find(stage,"btn_start") && menuWait<10000) {
               menuWait+=100;
               ready+=100;
               return;
            }
            ready=getTimer()-script[0][0];
         }
         a = this.script.shift();
         if(a[1] == "exit")
         {
            this.finish();
            return;
         }
         if(Boolean(this.errors) && Boolean(!(this.earlySave && this.errors == 1)) && a[1] != "shot" && a[1] != "state" && a[1] != "consume")
         {
            return;
         }
         if(String(a[1]).indexOf("r3-")==0) roundThree(a);
         if(a[1] == "recipe-icons") recipeIcons(a[2]);
         if(a[1] == "map-frames") {
            var mapSamples:Array = [];
            mapFrames(find(stage,a[2]),0,mapSamples);
            fileHandler.note("MAP_FRAMES " + JSON.stringify(mapSamples));
         }
         if(a[1] == "mark") {
            fileHandler.note("mark " + a[2]);
         }
         if(a[1] == "writes") {
            dump("obs-" + a[2] + ".json",JSON.stringify(fileHandler.writes));
         }
         if(a[1] == "exists") {
            dump("obs-" + a[2] + ".json",JSON.stringify(Boolean(find(stage,a[3]))));
         }
         if(a[1] == "textsof") {
            var textRoot:DisplayObject = find(stage,a[3]);
            dump("obs-" + a[2] + ".json",JSON.stringify(textRoot ? collectText(textRoot) : null));
         }
         if(a[1] == "notify") {
            domain.getDefinition("modules.ApplicationFacade")["getInstance"]().sendNotification(a[2],a.length > 3 ? a[3] : null);
         }
         if(a[1] == "r8-capacity") {
            var capacityModel:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]();
            var capacityPlayer:Object = capacityModel.getCurretPlayerInfo();
            fileHandler.note("R8_ITEM_CAPACITY " + capacityPlayer.itemsBag.itemCount + " " + capacityPlayer.itemsBag.itemVos.length + " " + capacityPlayer.getIsItemBgFull());
            fileHandler.note("R8_EQUIP_CAPACITY " + capacityPlayer.equipsBag.itemCount + " " + capacityPlayer.equipsBag.itemVos.length + " " + capacityPlayer.getIsEquipBgFull());
         }
         if(a[1] == "r8-asset-error") {
            var bundleClass:Class = domain.getDefinition("com.game.net.BundleLoader") as Class;
            var testBundle:Object = new bundleClass();
            testBundle.addEventListener("loadcomplete",function(event:Event):void {
               fileHandler.note("R8_BUNDLE_COMPLETE");
            });
            testBundle.add("assets/icon/prop/r8-invalid.png","pic");
            testBundle.add("assets/icon/prop/164300001.png","pic");
            testBundle.start();
         }
         if(a[1] == "r8-drop-error") {
            var dropVOClass:Class = domain.getDefinition("models.vo.DropVO") as Class;
            var dropEntityClass:Class = domain.getDefinition("viewers.entitys.others.DropEntity") as Class;
            var testDropVO:Object = new dropVOClass();
            testDropVO.id = 180400001;
            testDropVO.num = 1;
            var testDrop:Object = new dropEntityClass();
            testDrop.drop(testDropVO);
            setTimeout(function():void {
               var dropDisplay:DisplayObjectContainer = testDrop.display as DisplayObjectContainer;
               fileHandler.note("R8_DROP_ERROR_MARKER " + (dropDisplay ? dropDisplay.numChildren : -1));
            },8500);
         }
         if(a[1] == "r8-water-drops") {
            var waterIds:Array = [211121001,214121001,212121001,213121001,178100001];
            var waterNames:Array = ["red-carp", "yellow-eel", "white-eel", "black-bream", "linglong-scale"];
            var waterItems:Array = [];
            var waterEntities:Array = [];
            var waterDropClass:Class = domain.getDefinition("models.vo.DropVO") as Class;
            var waterEntityClass:Class = domain.getDefinition("viewers.entitys.others.DropEntity") as Class;
            var waterItemClass:Class = domain.getDefinition("models.vo.players.ItemVo") as Class;
            for(var waterIndex:int = 0; waterIndex < waterIds.length; waterIndex++) {
               var waterDrop:Object = new waterDropClass();
               waterDrop.id = waterIds[waterIndex];
               waterDrop.num = 1;
               if(waterIndex < 4) {
                  var waterItem:Object = new waterItemClass();
                  waterItem.id = waterIds[waterIndex];
                  waterDrop.itemvo = waterItem;
               }
               var waterEntity:Object = new waterEntityClass();
               waterEntity.drop(waterDrop);
               waterItems.push(waterNames[waterIndex]);
               waterEntities.push(waterEntity);
            }
            setTimeout(function():void {
               for(var waterResultIndex:int = 0; waterResultIndex < waterEntities.length; waterResultIndex++) {
                  var waterDisplay:DisplayObjectContainer = waterEntities[waterResultIndex].display as DisplayObjectContainer;
                  var waterChild:DisplayObject = waterDisplay && waterDisplay.numChildren > 0 ? waterDisplay.getChildAt(0) : null;
                  var waterBitmap:Bitmap = waterChild as Bitmap;
                  fileHandler.note("R8_WATER_DROP " + waterItems[waterResultIndex] + " " +
                     (waterBitmap ? "bitmap " + waterBitmap.bitmapData.width + "x" + waterBitmap.bitmapData.height :
                     (waterChild ? getQualifiedClassName(waterChild) : "empty")));
               }
            },12000);
         }
         if(a[1] == "pet-equipment-routes") {
            var petSaveClass:Class = domain.getDefinition("LocalServerMethod") as Class;
            var petPlayerModel:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]();
            var petPlayer:Object = petPlayerModel.getCurretPlayerInfo();
            var petTicket:int = 143300002;
            var petReward:int = 180300004;
            var petTicketBefore:int = petPlayer.itemsBag.getItemNumById(petTicket);
            var petRewardBefore:int = petPlayer.itemsBag.getItemNumById(petReward);
            var petRequestClass:Class = domain.getDefinition("models.vo.RequestVO") as Class;
            var petFacade:Object = domain.getDefinition("modules.ApplicationFacade")["getInstance"]();
            var petRewardRequest:Object = new petRequestClass("scene.playerFourthHandler.petTrainReward",{
               dungeonId:7002,rewardData:{itemIds:[petReward],nums:[1]}
            },function(response:Object):void {
               petFacade.sendNotification("CMD_GET_REWARD",response);
               setTimeout(function():void {
                  domain.getDefinition("LocalHold")["saveDataAll"]();
                  var saved:Object = petSaveClass["curSave"];
                  var savedTicket:Object = domain.getDefinition("LocalServerPlayerHandler")["getObjFromArrayById"](
                     "id",String(petTicket),saved.itemsBag.items,false);
                  var savedReward:Object = domain.getDefinition("LocalServerPlayerHandler")["getObjFromArrayById"](
                     "id",String(petReward),saved.itemsBag.items,false);
                  var rewardAfter:int = petPlayer.itemsBag.getItemNumById(petReward);
                  dump("obs-pet-save.json",JSON.stringify({returned:response.items,items:saved.itemsBag.items}));
                  fileHandler.note("PET_ROUTE_RESULT ticketBefore=" + petTicketBefore +
                     " ticketAfter=" + petPlayer.itemsBag.getItemNumById(petTicket) +
                     " responseItem=" + petReward + " responseCount=1 rewardBefore=" + petRewardBefore +
                     " rewardAfter=" + rewardAfter + " savedTicket=" + (savedTicket ? savedTicket.count : 0) +
                     " savedReward=" + (savedReward ? savedReward.count : 0) + " code=" + response.code);
               },500);
            });
            petFacade.sendNotification("cmdRequestServer",petRewardRequest);
         }
         if(a[1] == "hanshan-run") {
            // Drive only the anonymous AIR instance. Let normal spawning, death,
            // drops and victory notifications produce the task progress.
            var hsBattle:Object = domain.getDefinition("models.managers.BattleModelManager")["getIns"]();
            var hsTicks:int = 0;
            var hsBossDown:int = 0;
            var hsDirection:int = 68;
            var hsTimer:uint = setInterval(function():void {
               if(++hsTicks > 560 || (hsTicks > 30 && (!hsBattle.levelInfo || hsBattle.levelInfo.id != 31))) {
                  clearInterval(hsTimer);
                  (stage.focus || game).dispatchEvent(new KeyboardEvent("keyUp",true,true,0,hsDirection));
                  return;
               }
               if(!hsBattle.levelInfo || hsBattle.levelInfo.id != 31) return;
               var heroes:* = hsBattle.getCamp1();
               if(!heroes || !heroes.length) return;
               if(hsTicks % 8 == 1) fileHandler.note("HILLS " + hsBattle.nowScreen + " x=" + heroes[0].position.x);
               if(hsBossDown && hsTicks - hsBossDown > 18 && heroes[0].getInGateWay()) {
                  fileHandler.note("HILLS exit x=" + heroes[0].position.x);
                  clearInterval(hsTimer);
                  (stage.focus || game).dispatchEvent(new KeyboardEvent("keyUp",true,true,0,hsDirection));
                  heroes[0].handKey(87,1);
                  setTimeout(function():void {
                     if(heroes.length && heroes[0]) heroes[0].handKey(87,0);
                  },300);
                  return;
               }
               if(hsBossDown && (heroes[0].position.x > 4935 || heroes[0].position.x < 4770)) {
                  (stage.focus || game).dispatchEvent(new KeyboardEvent("keyUp",true,true,0,hsDirection));
                  hsDirection = heroes[0].position.x > 4935 ? 65 : 68;
               }
               (stage.focus || game).dispatchEvent(new KeyboardEvent("keyDown",true,true,0,hsDirection));
               var enemies:Array = [];
               for each(var enemy:Object in hsBattle.getCamp2()) {
                  if(enemy && enemy.userVo && !enemy.isDie && [3367,3368,3369,3371,3372].indexOf(enemy.userVo.charID) >= 0)
                     enemies.push(enemy);
               }
               for each(var foe:Object in enemies) {
                  fileHandler.note("HILLS mob=" + foe.userVo.charID + " screen=" + hsBattle.nowScreen);
                  if(foe.userVo.charID == 3372) hsBossDown = hsTicks;
                  foe.goToDieNoKillBySelf();
               }
            },200);
         }
         if(a[1] == "main-flow") {
            var flowSave:Object = domain.getDefinition("LocalServerMethod")["curSave"];
            var flowPlayer:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]().getCurretPlayerInfo();
            if(a[2] == "finish30") {
               domain.getDefinition("LocalServerCopyHandler")["finishDungeon"]({dungeonId:30});
            }
            var flowPanel:DisplayObjectContainer = find(stage,"modules.task::TaskModule") as DisplayObjectContainer;
            var flowData:Object = {active:flowSave.curTasks, history:flowSave.oldTasks, live:[], main:[],
               spirit:flowSave.spirit, rows:[], panel:!!flowPanel,
               claim:!!find(flowPanel,"btn_getreward")};
            if(a[3] == "hanshan") {
               var hsCopy:Class = domain.getDefinition("LocalServerCopyHandler") as Class;
               if(a[4] == "kills") {
                  hsCopy["syncDropInfo1"]({killMonsters:a[5]});
                  if(flowSave.curTasks[0].taskState == 0)
                     flowData.early = hsCopy["handoverTask"]({taskId:31}).code;
               }
               if(a[4] == "retry") {
                  flowData.duplicate = hsCopy["handoverTask"]({taskId:31}).code;
                  flowData.repeat = hsCopy["startTask"]({taskId:31}).code;
               }
               flowData.exp = flowSave.p1.experience;
               flowData.items = {};
               for each(var hsItem:Object in flowSave.itemsBag.items)
                  flowData.items[hsItem.id] = hsItem.count;
               flowData.go = !!find(flowPanel,"btn_gobattle");
               flowData.clears = 0;
               for each(var hsClear:Object in flowSave.copyHistory)
                  if(hsClear.id == 31) flowData.clears = hsClear.num;
            }
            for each(var flowInfo:Object in flowPlayer.taskListVo.taskInfoVos)
               flowData.live.push([flowInfo.taskId,flowInfo.taskState,flowInfo.taskDataVo.killedList]);
            for each(var flowMain:Object in domain.getDefinition("modules.task.model.TaskModelManager")["getIns"]().getMainTaskVos())
               flowData.main.push(flowMain.id);
            if(flowPanel) {
               for(var fi:int=0;fi<flowPanel.numChildren;fi++) {
                  var flowChild:DisplayObject = flowPanel.getChildAt(fi);
                  if(flowChild.visible && getQualifiedClassName(flowChild) == "modules.task::IconBtn")
                     flowData.rows.push(collectText(flowChild));
               }
            }
            dump("obs-"+a[2]+".json",JSON.stringify(flowData));
         }
         if(a[1] == "duplicate-main") {
            var mainCopy:Class = domain.getDefinition("LocalServerCopyHandler") as Class;
            var mainSave:Object = domain.getDefinition("LocalServerMethod")["curSave"];
            var mainList:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]().getCurretPlayerInfo().taskListVo;
            var mainModel:Object = domain.getDefinition("modules.task.model.TaskModelManager")["getIns"]();
            var repeated:Object = mainCopy["startTask"]({taskId:30});
            mainList.add(repeated.taskData[0]);
            var mainResult:Object = {ids:[],active:[],state:mainList.getTaskInfoById(30).taskState};
            for each(var mainRow:Object in mainModel.getMainTaskVos()) mainResult.ids.push(mainRow.id);
            for each(mainRow in mainSave.curTasks) mainResult.active.push(mainRow.taskId);
            mainResult.claim = mainCopy["handoverTask"]({taskId:30}).code;
            mainResult.duplicate = mainCopy["handoverTask"]({taskId:30}).code;
            mainResult.restart = mainCopy["startTask"]({taskId:30}).code;
            dump("obs-duplicate-main.json",JSON.stringify(mainResult));
         }
         if(a[1] == "pet-task-completion") {
            var taskSaveClass:Class = domain.getDefinition("LocalServerMethod") as Class;
            var taskCopyClass:Class = domain.getDefinition("LocalServerCopyHandler") as Class;
            var taskPlayer:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]().getCurretPlayerInfo();
            var taskRows:Array = [
               {id:100006,dungeon:7005,count:3}, {id:100007,dungeon:7002,count:3},
               {id:100008,dungeon:7004,count:3}, {id:100009,dungeon:7003,count:3},
               {id:20027,dungeon:7005,count:1}, {id:20028,dungeon:7003,count:1}
            ];
            var taskClaims:Array=[];
            var earlyTaskClaims:Array=[];
            var taskTrace:Array=[];
            for each(var taskRow:Object in taskRows) {
               for(var taskPos:int=taskSaveClass["curSave"].curTasks.length-1;taskPos>=0;taskPos--) {
                  if(int(taskSaveClass["curSave"].curTasks[taskPos].taskId)==int(taskRow.id))
                     taskSaveClass["curSave"].curTasks.splice(taskPos,1);
               }
               taskPlayer.taskListVo.remove(int(taskRow.id));
               var acceptedTask:Object=taskCopyClass["startTask"]({taskId:int(taskRow.id)});
               taskPlayer.taskListVo.add(acceptedTask.taskData[0]);
               taskTrace.push({id:taskRow.id,stage:"started",stored:taskSaveClass["curSave"].curTasks.length,
                  state:acceptedTask.taskData[0].taskState});
               taskCopyClass["finishDungeon"]({dungeonId:int(taskRow.dungeon)});
               taskTrace.push({id:taskRow.id,stage:"one",stored:taskSaveClass["curSave"].curTasks.length,
                  state:acceptedTask.taskData[0].taskState,dungeonCnt:acceptedTask.taskData[0].taskData.dungeonCnt});
               if(int(taskRow.count)>1) {
                  var earlyClaim:Object=taskCopyClass["handoverTask"]({taskId:int(taskRow.id)});
                  earlyTaskClaims.push({id:taskRow.id,response:earlyClaim,
                     state:acceptedTask.taskData[0].taskState,
                     dungeonCnt:acceptedTask.taskData[0].taskData.dungeonCnt});
               }
               for(var taskWin:int=1;taskWin<int(taskRow.count);taskWin++)
                  taskCopyClass["finishDungeon"]({dungeonId:int(taskRow.dungeon)});
               taskTrace.push({id:taskRow.id,stage:"finished",stored:taskSaveClass["curSave"].curTasks.length,
                  state:acceptedTask.taskData[0].taskState,dungeonCnt:acceptedTask.taskData[0].taskData.dungeonCnt});
            }
            var taskSaved:Array=[];
            var taskLive:Array=[];
            for each(taskRow in taskRows) {
               for each(var taskStored:Object in taskSaveClass["curSave"].curTasks)
                  if(int(taskStored.taskId)==int(taskRow.id)) taskSaved.push({id:taskRow.id,state:taskStored.taskState,
                     dungeonCnt:taskStored.taskData.dungeonCnt,killedList:taskStored.taskData.killedList});
               var taskInfo:Object=taskPlayer.taskListVo.getTaskInfoById(int(taskRow.id));
               taskLive.push({id:taskRow.id,state:taskInfo ? taskInfo.taskState : -1,
                  dungeonCnt:taskInfo && taskInfo.taskDataVo ? taskInfo.taskDataVo.dungeonCnt : -1});
            }
            var duplicateClaims:Array=[];
            for each(taskRow in taskRows) {
               var taskClaim:Object=taskCopyClass["handoverTask"]({taskId:int(taskRow.id)});
               taskClaims.push({id:taskRow.id,response:taskClaim});
               duplicateClaims.push({id:taskRow.id,response:taskCopyClass["handoverTask"]({taskId:int(taskRow.id)})});
            }
            domain.getDefinition("LocalHold")["saveDataAll"]();
            dump("obs-pet-tasks.json",JSON.stringify({saved:taskSaved,live:taskLive,claims:taskClaims,
               earlyClaims:earlyTaskClaims,duplicateClaims:duplicateClaims,oldTasks:taskSaveClass["curSave"].oldTasks,
               trace:taskTrace}));
            fileHandler.note("PET_TASK_RESULT " + JSON.stringify({saved:taskSaved,live:taskLive,claims:taskClaims,
               earlyClaims:earlyTaskClaims,duplicateClaims:duplicateClaims,trace:taskTrace}));
         }
         if(a[1] == "pet-task-reload") {
            var reloadSave:Object = domain.getDefinition("LocalServerMethod")["curSave"];
            var reloadItems:Object = {};
            for each(var reloadItem:Object in reloadSave.itemsBag.items)
               reloadItems[int(reloadItem.id)] = int(reloadItem.count);
            dump("obs-pet-task-reload.json",JSON.stringify({curTasks:reloadSave.curTasks,
               oldTasks:reloadSave.oldTasks,items:reloadItems,spirit:reloadSave.spirit,
               experience:reloadSave.p1.experience}));
            fileHandler.note("PET_TASK_RELOAD " + JSON.stringify({curTasks:reloadSave.curTasks,
               oldTasks:reloadSave.oldTasks,spirit:reloadSave.spirit,experience:reloadSave.p1.experience}));
         }
         if(a[1] == "r9-rechallenge-resources" || a[1] == "r9-water-buff") {
            var withBuff:Boolean = a[1] == "r9-water-buff";
            var waterManager:Object = domain.getDefinition("com.game.net.AssetManager")["getIns"]();
            var waterStart:int = getTimer();
            var waterBuffDone:int = 0;
            function queueEffects():void {
               waterManager.loadAsset("assets/buff/20001/1.swf","swf");
               waterManager.loadAsset("assets/buff/190106/1.swf","swf",function(item:Object,...rest):void {
                  var fx:Class = item.loaderInfo.applicationDomain.getDefinition("ef") as Class;
                  var clip:MovieClip = new fx() as MovieClip;
                  fileHandler.note("WATER_FX count=" + (++waterBuffDone) + " frames=" + clip.totalFrames +
                     " ms=" + (getTimer()-waterStart));
                  clip.stop();
               });
            }
            var r9BundleClass:Class = domain.getDefinition("com.game.net.BundleLoader") as Class;
            var r9WaterUrls:Array = [
               "assets/map/senlinshuidiV4.dat", "assets/map/senlinshuidiV4.swf",
               "assets/ui/mission_20250113_1.swf"
            ];
            if(withBuff) r9WaterUrls = r9WaterUrls.concat([
               "assets/man/20002/equip/y44_skeleton.json","assets/man/20002/equip/y44_texture.json",
               "assets/man/20002/equip/y44_texture.png","assets/skill/6009400/skillV1.swf",
               "assets/man/20002/1.swf","assets/man/20007/1.swf","assets/man/1004100/1.swf",
               "assets/man/3031/1.swf","assets/man/3032/1.swf","assets/man/20002/man.swf",
               "assets/man/20002/skill.swf","assets/man/20002/skill5.swf","assets/man/20007/man.swf",
               "assets/man/20007/skill.swf","assets/man/1004100/man.swf","assets/man/1004100/skill.swf",
               "assets/man/1004100/skill1.swf"
            ]);
            var r9BossDeck:Array = [];
            for(var r9BossRepeat:int = 0; r9BossRepeat < 5; r9BossRepeat++)
               for each(var r9BossId:int in [3301,3303,3304,3313]) r9BossDeck.push(r9BossId);
            for(var r9Shuffle:int = r9BossDeck.length - 1; r9Shuffle > 0; r9Shuffle--) {
               var r9Swap:int = int(Math.random() * (r9Shuffle + 1));
               var r9Temp:int = r9BossDeck[r9Shuffle];
               r9BossDeck[r9Shuffle] = r9BossDeck[r9Swap];
               r9BossDeck[r9Swap] = r9Temp;
            }
            function r9StartBundle(label:String,round:int,urls:Array,complete:Function):void {
               var activeBundle:Object = new r9BundleClass();
               activeBundle.addEventListener("loadcomplete",function(event:Event):void {
                  if(withBuff) fileHandler.note("WATER_TIME " + label + " ms=" + (getTimer()-waterStart));
                  fileHandler.note("R9_STAGE_DONE round=" + round + " stage=" + label);
                  complete();
               });
               for each(var resourceUrl:String in urls) {
                  var resourceType:String = resourceUrl.substr(-4) == ".dat" ? "bytes" : "swf";
                  if(withBuff && urls === r9WaterUrls) {
                     if(resourceUrl.substr(-4) == ".png") resourceType = "pic";
                     else if(resourceUrl.substr(-5) == ".json" || resourceUrl.indexOf("assets/skill/") == 0 ||
                             /\/(man|skill[0-9]*)\.swf$/.test(resourceUrl)) resourceType = "bytes";
                  }
                  activeBundle.add(resourceUrl,resourceType);
               }
               activeBundle.start();
            }
            function waterEntry(label:String,round:int,complete:Function):void {
               if(!withBuff) {
                  r9StartBundle(label,round,r9WaterUrls,complete);
                  return;
               }
               queueEffects();
               waterManager.loadAsset(r9WaterUrls[0],"bytes",function(...params):void {
                  r9StartBundle(label,round,r9WaterUrls,complete);
               });
            }
            function r9BossUrls(bossId:int):Array {
               return ["assets/man/" + bossId + "/1.swf", "assets/man/" + bossId + "/1.swf"];
            }
            function r9Round(round:int):void {
               if(round >= 20) {
                  fileHandler.note("R9_RESOURCE_CYCLES_COMPLETE rounds=20");
                  return;
               }
               var firstBoss:int = int(r9BossDeck[round]);
               var secondBoss:int = int(r9BossDeck[(round + 7) % r9BossDeck.length]);
               waterEntry("water-entry",round + 1,function():void {
                  r9StartBundle("first-boss-" + firstBoss,round + 1,r9BossUrls(firstBoss),function():void {
                     waterEntry("restart-water",round + 1,function():void {
                        r9StartBundle("second-boss-" + secondBoss,round + 1,r9BossUrls(secondBoss),function():void {
                           fileHandler.note("R9_ROUND_DONE round=" + (round + 1) +
                              " firstBoss=" + firstBoss + " secondBoss=" + secondBoss);
                           r9Round(round + 1);
                        });
                     });
                  });
               });
            }
            fileHandler.note("R9_RESOURCE_CYCLES_START rounds=20 bosses=" + JSON.stringify(r9BossDeck));
            r9Round(0);
         }
         if(a[1] == "r9-invalid-swf") {
            var r9InvalidBundleClass:Class = domain.getDefinition("com.game.net.BundleLoader") as Class;
            var r9InvalidBundle:Object = new r9InvalidBundleClass();
            r9InvalidBundle.addEventListener("loadcomplete",function(event:Event):void {
               fileHandler.note("R9_INVALID_SWF_BUNDLE_COMPLETE");
            });
            r9InvalidBundle.add("assets/man/r9-invalid/1.swf","swf");
            r9InvalidBundle.start();
         }
         if(a[1] == "r8-shop-metrics") {
            var shopItemRoot:DisplayObject = find(stage,"item_1");
            var shopTextMetrics:Array = [];
            if(shopItemRoot) collectTextMetrics(shopItemRoot,shopTextMetrics);
            fileHandler.note("R8_SHOP_METRICS " + a[2] + " " + JSON.stringify(shopTextMetrics));
         }
         if(a[1] == "shop-layout") {
            var shopRoot:DisplayObject = find(stage,"modules.shop::ShopModule");
            var layoutData:Object = {type:int(a[2]),text:[],controls:[],bitmaps:[]};
            if(shopRoot) collectShopLayout(shopRoot,layoutData);
            var localOnly:Object = domain.getDefinition("devlocal.OnlyLocal");
            layoutData.blocked = localOnly["denied"].length;
            layoutData.denied = fileHandler.denied;
            dump("shop-layout-" + a[2] + ".json",JSON.stringify(layoutData));
            fileHandler.note("SHOP_LAYOUT " + a[2] + " texts=" + layoutData.text.length +
               " controls=" + layoutData.controls.length + " bitmaps=" + layoutData.bitmaps.length +
               " denied=" + layoutData.denied);
         }
         if(a[1] == "percent-text") {
            var pctView:Object = find(stage,"modules.skill.view::PassiveSkillView");
            var pctSkill:Object = domain.getDefinition("modules.skill.model.SkillUpgradeModel")["getIns"]().getSkillLev(10003);
            var pctAttr:Object = domain.getDefinition("modules.utils.AttributeValue");
            var pctRole:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]().getCurretPlayerInfo().currentUserVo;
            var pctSave:Object = domain.getDefinition("LocalServerMethod")["curSave"];
            var pctBefore:String = JSON.stringify(pctSave);
            var pctOriginal:String = pctSkill.attributeV;
            var pctValues:Array = pctOriginal.split(";");
            var pctRow:DisplayObject = find(stage,"pskill3");
            var pctData:Object = {nativeText:collectText(pctRow), before:[pctRole.critical,pctRole.allcritical]};
            try {
               pctValues[5] = "0.070000000003";
               pctValues[6] = "0.0725";
               pctSkill.attributeV = pctValues.join(";");
               pctView.refreshLevels();
               pctData.injected = collectText(pctRow);
               pctView.skillItems[2].setData(10003,0);
               pctData.unlearned = collectText(pctRow);
               pctView.skillItems[2].setData(10003,10);
               pctData.maxLevel = collectText(pctRow);
            } finally {
               pctSkill.attributeV = pctOriginal;
               pctView.refreshLevels();
            }
            pctData.restored = collectText(pctRow);
            pctData.percent = [];
            for each(var pctValue:Number in [0.070000000003,0.0725,0.29,0.0001,-0.07005,0,1,1.25,0.1+0.2])
               pctData.percent.push(pctAttr.attributeToPercent("critical",pctValue));
            pctData.flat = pctAttr.attributeToPercent("atk",7.25);
            var pctItem:Object = {id:0,critical:0.070000000003};
            pctData.whole = {};
            var pctEquipment:Object = {id:0,critical:0.070000000003,dodge:0.29,hit:0.1+0.2,
                                       magRes:0.07,reduceMagDef:0.08,toughness:0.09};
            for each(var pctStat:Object in pctAttr.getNameValues(pctEquipment))
               pctData.whole[pctStat.numName] = pctStat.num;
            for each(var pctField:Object in pctAttr.getNameValuesNumber(pctItem))
               if(pctField.numName == "critical") pctData.raw = pctField.num;
            if(domain.hasDefinition("modules.utils.PercentText")) {
               var pctFormat:Object = domain.getDefinition("modules.utils.PercentText");
               pctData.points = [pctFormat.points(7.0000000003),pctFormat.points(7.005),pctFormat.points(-0.001)];
               for each(pctField in pctAttr.getDisplayValues({id:0,critical:"0.070000000003;0.0725"}))
                  if(pctField.numName == "critical") pctData.range = pctField.num;
            }
            pctData.after = [pctRole.critical,pctRole.allcritical];
            pctData.sameSave = pctBefore == JSON.stringify(pctSave);
            dump("obs-" + a[2] + ".json",JSON.stringify(pctData));
         }
         if(a[1] == "map-light") {
            var mapView:Object = find(stage,"viewers.container::TownMap");
            var mapRows:Array = [];
            var lightTarget:MovieClip = null;
            for each(var mapButton:Object in mapView.btns) {
               var mapIcon:MovieClip = mapButton.display;
               if(a[5] ? mapIcon.name == a[5] : (mapIcon.name == "s30" || mapIcon.name == "st30")) lightTarget = mapIcon;
               if(a[3] && mapIcon.name == a[3]) mapIcon.dispatchEvent(new MouseEvent(a[4],true));
               var mapRect:Rectangle = mapIcon.getBounds(stage);
               var mapRow:Object = {name:mapIcon.name, frame:mapIcon.currentFrame, frames:mapIcon.totalFrames,
                  enabled:mapIcon.mouseEnabled, x:mapRect.x, y:mapRect.y, width:mapRect.width, height:mapRect.height,
                  filters:mapIcon.filters.length, glow:mapIcon.filters.length ? mapIcon.filters[0].alpha : 0, layers:[]};
               for(var mi:int=0;mi<mapIcon.numChildren;mi++) {
                  var layer:DisplayObject = mapIcon.getChildAt(mi);
                  mapRow.layers.push([getQualifiedClassName(layer), layer is MovieClip ? MovieClip(layer).currentFrame : 0,
                     layer is MovieClip ? MovieClip(layer).totalFrames : 0, layer.x, layer.y,
                     layer.width,layer.height,layer.scaleX,layer.scaleY,layer.alpha,layer.filters.length]);
               }
               mapRows.push(mapRow);
            }
            var boundsOnStage:Rectangle = lightTarget.getBounds(stage);
            var crop:Matrix = new Matrix(1,0,0,1,32-int(boundsOnStage.left),32-int(boundsOnStage.top));
            b = new BitmapData(int(boundsOnStage.width)+64,int(boundsOnStage.height)+64,false,0);
            b.draw(stage,crop);
            var savedFilters:Array = lightTarget.filters;
            var plain:BitmapData = new BitmapData(b.width,b.height,false,0);
            try {
               lightTarget.filters = [];
               plain.draw(stage,crop);
            } finally {
               lightTarget.filters = savedFilters;
            }
            var diffPixels:int = 0;
            var outsidePixels:int = 0;
            for(var px:int=0; px<b.width; px++) {
               for(var py:int=0; py<b.height; py++) {
                  var bright:int = b.getPixel(px,py);
                  var dark:int = plain.getPixel(px,py);
                  if((bright >> 16) - (dark >> 16) >= 12 && ((bright >> 8)&255) - ((dark >> 8)&255) >= 6) {
                     diffPixels++;
                     if(px<32 || py<32 || px>=b.width-32 || py>=b.height-32) outsidePixels++;
                  }
               }
            }
            dump("obs-"+a[2]+".json",JSON.stringify({rows:mapRows,lit:diffPixels,outside:outsidePixels,time:getTimer()}));
            dump(a[2] + ".png", b.encode(b.rect,new PNGEncoderOptions(true)));
            dump(a[2] + "-plain.png", plain.encode(plain.rect,new PNGEncoderOptions(true)));
            plain.dispose();
            b.dispose();
         }
         if(a[1] == "town-skills") {
            var townPlayer:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]().getCurretPlayerInfo();
            var townSave:Object = domain.getDefinition("LocalServerMethod")["curSave"];
            var mappedSkills:Array = [];
            for each(var townSkill:Object in townPlayer.currentUserVo.fightSkills)
               mappedSkills.push({skillId:townSkill.skillId,level:townSkill.level,type:townSkill.type});
            dump("obs-"+a[2]+".json",JSON.stringify({player:townPlayer.pNum,model:mappedSkills,hp:townPlayer.currentUserVo.hpMax,
               saved:townSave["p"+townPlayer.pNum].fightSkills,spirit:townSave.spirit}));
            return;
         }
         if(a[1] == "town-rolls") {
            // Mirror ActivityPetEquipMediator.onClick. The Python check also verifies
            // the source expression. This is a distribution probe, not boss kills.
            var xumiIds:Array = [2036,2037,2038,2043];
            var draws:Object = {"2036":0,"2037":0,"2038":0,"2043":0};
            for(var rollIndex:int = 0; rollIndex < 100000; rollIndex++)
               ++draws[xumiIds[Math.floor(xumiIds.length * Math.random())]];
            dump("obs-rolls.json",JSON.stringify(draws));
            return;
         }
         if(a[1] == "collect-click") {
            var sample:DisplayObject = find(stage,"modules.collect.view::CollectItemView");
            if(!sample) throw new Error("Collect list unavailable");
            var rows:DisplayObjectContainer = sample.parent;
            for(var rowNo:int = 0; rowNo < rows.numChildren; rowNo++) {
               var row:DisplayObjectContainer = rows.getChildAt(rowNo) as DisplayObjectContainer;
               if(!row || !row.visible || getQualifiedClassName(row) != getQualifiedClassName(sample)
                  || Object(row).data.id != a[2]) continue;
               for(var cell:int = 0; cell < row.numChildren; cell++) {
                  var amount:TextField = row.getChildAt(cell) as TextField;
                  if(amount && amount.type == "input") amount.text = String(a[3]);
               }
               if(Object(row).data.num != a[3]) throw new Error("Collect quantity mismatch");
               fileHandler.note("collect-click " + a[2] + " " + a[3]);
               find(row,"btn_cj").dispatchEvent(new MouseEvent("click",true));
               return;
            }
            throw new Error("Collect id not visible " + a[2]);
         }
         if(a[1] == "town-action") {
            var townRoutes:Object = {
               seedEnd:"scene.playerFourthHandler.endComposeSeed",
               claim:"scene.holidayHandler.getSurvivalReward",
               finish:"scene.copyHandler.endCollectData",
               start:"scene.copyHandler.collectData",
               accept:"scene.taskHandler.startTask",
               handover:"scene.taskHandler.handoverTask"
            };
            if(!townRoutes.hasOwnProperty(a[3])) throw new Error("Unknown town action");
            var townReq:Class = domain.getDefinition("models.vo.RequestVO") as Class;
            var townReply:Function = function(reply:Object):void {
               dump("obs-"+a[2]+".json",JSON.stringify(reply));
            };
            var townQuery:Object = new townReq(townRoutes[a[3]],a[4],townReply);
            townQuery.allwayCallBack = townReply;
            townQuery.noShowError = true;
            domain.getDefinition("modules.ApplicationFacade")["getInstance"]().sendNotification("cmdRequestServer",townQuery);
            return;
         }
         if(a[1] == "town-clear") {
            // Simulate only the completion callback after accepting a bounty.
            domain.getDefinition("LocalServerCopyHandler")["finishDungeon"]({dungeonId:int(a[2])});
            return;
         }
         if(a[1] == "town-npc") {
            var townNpcs:Object = domain.getDefinition("models.managers.BattleModelManager")["getIns"]().getNpcEntityChars(a[2]);
            var townNpc:Object = townNpcs.length > int(a[3]) ? townNpcs[int(a[3])] : null;
            var shown:Boolean = townNpc && townNpc.display && townNpc.display.visible && townNpc.display.hasEventListener("click");
            dump("obs-npc.json",JSON.stringify({n:townNpcs.length,shown:shown,id:a[2],index:a[3]}));
            if(shown) townNpc.display.dispatchEvent(new MouseEvent("click",true));
         }
         if(a[1] == "town-menu") {
            var townBar:Object = find(stage,"viewers.container.uis::ToolTopBarViewer");
            var together:DisplayObject = find(townBar.topTool,"together");
            if(!together) throw new Error("Missing daily menu");
            together.dispatchEvent(new MouseEvent("mouseOver",true));
            dump("obs-daily.json",JSON.stringify(townBar.containerBtnnames));
         }
         if(a[1] == "taskframes") {
            var taskRoot:DisplayObject = find(stage,"modules.task::TaskModule");
            var currentFrames:Array = [];
            for each(var tabName:String in ["btn_0","btn_1","btn_2"]) {
               var mc:MovieClip = find(taskRoot,tabName) as MovieClip;
               currentFrames.push(mc ? mc.currentFrame : null);
            }
            dump("obs-" + a[2] + ".json",JSON.stringify(currentFrames));
         }
         if(a[1] == "wallet") {
            var user:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]();
            var current:Object = user.getCurretPlayerInfo();
            fileHandler.note("wallet " + a[2] + " " + current.pointTicket);
         }
         if(a[1] == "bagpage") {
            var bag:DisplayObject = find(stage,"modules.backPack::BackPackModule");
            var bar:Object = find(bag,"org.moon.sun::McNextPrevNumBar");
            fileHandler.note("bagpage " + a[2] + " " + (bar ? bar.getCurrentPaget() : 0));
         }
         if(a[1] == "click" || a[1] == "inside")
         {
            target = a[1] == "inside" ? this.find(this.find(stage,a[3]),a[2]) : this.find(stage,a[2],a[3] || "");
            if(!target)
            {
               fileHandler.note("not found " + a[2]);
               return;
            }
            fileHandler.note("click " + target.name + " " + getQualifiedClassName(target));
            target.dispatchEvent(new MouseEvent("mouseDown",true,false,1,1));
            target.dispatchEvent(new MouseEvent("mouseUp",true,false,1,1));
            target.dispatchEvent(new MouseEvent("click",true,false,1,1));
         }
         if(a[1] == "text") {
            target = find(stage,"flash.text::TextField",a[2]);
            if(target is TextField) {
               TextField(target).text = a[3];
               target.dispatchEvent(new Event(Event.CHANGE,true));
            } else fileHandler.note("text field not found " + a[2]);
         }
         if(a[1] == "probe") {
            var module:DisplayObject = find(stage,"modules.mall::MallModule");
            var list:Array = [];
            if(module) {
               var root:DisplayObjectContainer = module as DisplayObjectContainer;
               for(var ri:int=0;ri<root.numChildren;ri++) {
                  var v:Object=root.getChildAt(ri);
                  if("getBuyItems" in v) {
                     var names:Array = [];
                     for each(var bItem:Object in v.getBuyItems()) if(bItem.visible && bItem.mallVo) names.push({id:bItem.mallVo.id,itemId:bItem.mallVo.itemId,name:bItem.mallVo.name});
                     list.push({view:getQualifiedClassName(v),goods:names});
                  }
               }
            }
            dump("probe-" + a[2] + ".json",JSON.stringify(list));
         }
         if(a[1] == "profile") {
            var model:Object = domain.getDefinition("modules.mall.model.MallModelManager")["getIns"]();
            var started:int=getTimer();
            if(a[2]=="visible") {
               var shop:DisplayObject = find(stage,"modules.mall::MallModule");
               fileHandler.note("profile visible " + Boolean(shop) + " " + getQualifiedClassName(find(stage,"modules.activity.view::ActivityCopyView")));
            } else {
               if(a[2]=="build") domain.getDefinition("models.proxys.ItemProxy")["buidAllMallVo"]();
               else model.updateMallVo();
               fileHandler.note("profile " + a[2] + " " + (getTimer()-started) + " ms catalog=" + model.mallVos.length);
            }
         }
         if(a[1] == "fixture") {
            var itemManager:Object = domain.getDefinition("models.vo.module.ItemVoManager")["getIns"]();
            var prop:Object = itemManager.getPropVoById(199000012);
            if(!prop || !prop.rewardId) throw new Error("Missing fixture source");
            if(itemManager.getRewardById(2147483647)) throw new Error("Fixture reward ID already exists");
            prop.rewardId += ";2147483647";
            fileHandler.note("fixture added missing reward branch to item 199000012");
         }
         if(a[1] == "giftlist") {
            var mall:Object = domain.getDefinition("modules.mall.model.MallModelManager")["getIns"]();
            var old:Array = [];
            for each(var gift:Object in mall.giftBagVos) old.push({id:gift.id,itemId:gift.itemId,name:gift.name});
            var filtered:Array = [];
            if("getFilteredGiftBags" in mall) {
               for each(var kept:Object in mall.getFilteredGiftBags()) filtered.push({id:kept.id,itemId:kept.itemId,name:kept.name});
            }
            dump("gifts.json",JSON.stringify({raw:old,kept:filtered}));
         }
         if(a[1] == "card") {
            var activity:DisplayObjectContainer = find(stage,"modules.activity::ActivityModule") as DisplayObjectContainer;
            var pnt:Point = new Point(a[2],a[3]);
            var under:Array = activity ? activity.getObjectsUnderPoint(pnt) : [];
            for each(var ele:DisplayObject in under) {
               var anc:DisplayObject=ele;
               while(anc && getQualifiedClassName(anc)!="IconBtn" && getQualifiedClassName(anc)!="::IconBtn") anc=anc.parent;
               if(anc) {
                  var icon:DisplayObject=DisplayObjectContainer(anc).getChildAt(0);
                  var lp:Point = icon.globalToLocal(pnt);
                  fileHandler.note("card " + getQualifiedClassName(icon) + " " + pnt);
                  icon.dispatchEvent(new MouseEvent("mouseDown",true,false,lp.x,lp.y,null,false,false,false,true));
                  icon.dispatchEvent(new MouseEvent("mouseUp",true,false,lp.x,lp.y));
                  icon.dispatchEvent(new MouseEvent("click",true,false,lp.x,lp.y));
                  break;
               }
            }
         }
         if(a[1] == "activities")
         {
            var manager:Object = this.domain.getDefinition("modules.activity.model.ActivityModelManager")["getIns"]();
            var records:Array = [];
            for each(var record:Object in manager.getActivityVos())
            {
               records.push({id:record.id,name:record.name,type:record.type,icon:record.icon,children:record.childId});
            }
            this.dump("activities.json",JSON.stringify(records));
         }
         if(a[1] == "mouse")
         {
            var p:Point = new Point(a[3],a[4]);
            var hits:Array = stage.getObjectsUnderPoint(p);
            target = stage;
            var item:Object = null;
            for(var i:int = hits.length-1;i >= 0;i--)
            {
               var candidate:DisplayObject = hits[i] as DisplayObject;
               while(candidate != null)
               {
                  if(getQualifiedClassName(candidate) == "modules.utils.prop::PropBody")
                  {
                     target = candidate;
                     i = -1;
                     item = Object(target).prop ? Object(target).prop.itemVo : null;
                     break;
                  }
                  candidate = candidate.parent;
               }
            }
            var local:Point = target.globalToLocal(p);
            fileHandler.note("mouse " + a[2] + " " + a[3] + "," + a[4] + " " + getQualifiedClassName(target) + " item=" + (item ? item.id : 0));
            target.dispatchEvent(new MouseEvent(a[2],true,false,local.x,local.y,null,false,false,false,a[2] != "mouseUp"));
         }
         if(a[1] == "key")
         {
            fileHandler.note(a.join(" "));
            (stage.focus || this.game).dispatchEvent(new KeyboardEvent(a[2],true,true,0,a[3]));
         }
         if(a[1] == "low-vip" || a[1] == "vip-page" || a[1] == "alpaca-probe" ||
            a[1] == "special-open" || a[1] == "special-panel" ||
            a[1] == "refine-page-probe" || a[1] == "refine-pages-fixture") extraProbe(a);
         if(a[1] == "bag-probe") {
            var live:Object = find(stage,"modules.backPack::BackPackModule");
            if(live) recordBag(live,a[2]);
         }
         if(a[1] == "bag-tab") {
            var openedBag:Object = find(stage,"modules.backPack::BackPackModule");
            target = find(openedBag as DisplayObject,a[2]);
            if(!openedBag || !target) throw new Error("Backpack tab unavailable: " + a[2]);
            target.dispatchEvent(new MouseEvent("rollOver"));
            target.dispatchEvent(new MouseEvent("mouseDown",true,false,1,1));
            target.dispatchEvent(new MouseEvent("mouseUp",true,false,1,1));
            target.dispatchEvent(new MouseEvent("click",true,false,1,1));
            fileHandler.note("bag-tab " + openedBag.tabbarIndex);
         }
         if(a[1] == "bag-menu") {
            var propBodies:Array = [];
            var bagDisplay:DisplayObject = find(stage,"modules.backPack::BackPackModule");
            var slot:Object = findBagSlot(bagDisplay,int(a[2]));
            if(!slot) throw new Error("Item not on active backpack page: " + a[2]);
            slot.newDispatchEvent("click");
            var liveMenu:DisplayObjectContainer = find(stage,"::BackpackMenu") as DisplayObjectContainer;
            target = liveMenu ? liveMenu.getChildByName("13") : null;
            dump("menu-" + a[2] + ".json",JSON.stringify({available:Boolean(target)}));
            if(a[3] && target) Object(target).newDispatchEvent("event-up");
         }
         if(a[1] == "batch-text") {
            var activeBatch:DisplayObject = find(stage,"modules.batch::BatchModule");
            if(!activeBatch) throw new Error("Batch panel unavailable");
            dump("batch-" + a[2] + ".txt", collectText(activeBatch));
         }
         if(a[1] == "consume") {
            var bagView:Object = find(stage,"modules.backPack::BackPackModule");
            if(!bagView || !bagView.backFunction) throw new Error("Backpack not loaded");
            var itemConfig:Object = domain.getDefinition("models.vo.module.ItemVoManager")["getIns"]().getPropVoById(a[2]);
            bagView.backFunction({way:1,type:"scene.playerHandler.useItem1",itemId:a[2],propType:itemConfig.propType});
         }
         if(a[1] == "shop-buy") {
            var shopRequestClass:Class=domain.getDefinition("models.vo.RequestVO") as Class;
            var shopRequest:Object=new shopRequestClass("scene.itemHandler.generalShop",
               {goodsId:int(a[3]),num:1},function(reply:Object):void {
                  dump("obs-"+a[2]+"-reply.json",JSON.stringify(reply));
               });
            shopRequest.allwayCallBack=shopRequest.callBackFunc;
            domain.getDefinition("modules.ApplicationFacade")["getInstance"]().sendNotification("cmdRequestServer",shopRequest);
         }
         if(a[1] == "buff-rules") {
            var buffData:Object = {};
            var buffManager:Object = domain.getDefinition("models.managers.BuffSceneManager")["getIns"]();
            var gameData:Object = domain.getDefinition("models.GameData");
            var localServer:Object = domain.getDefinition("LocalServerMethod");
            var savedTimed:Object = {id:"9900103",buffId:32001,number:0,endTime:10000};
            var savedOther:Object = {id:"9900208",buffId:42004,number:0,endTime:5000};
            var savedCount:Object = {id:"9900103",buffId:32002,number:1,endTime:5000};
            localServer.curSave.buffs=[savedTimed,savedOther,savedCount];
            buffManager.data={buffs:localServer.curSave.buffs};
            var sceneBuffs:Object = buffManager.buffSceneVos;
            buffData.initial=[sceneBuffs.length,sceneBuffs[0].time,sceneBuffs[0].buffId];
            gameData.playerIsInTown=true;
            buffManager.advanceTime(3000);
            buffData.town=[sceneBuffs.length,sceneBuffs[0].time];
            gameData.playerIsInTown=false;
            buffManager.advanceTime(2500);
            buffData.map=[sceneBuffs.length,sceneBuffs[0].time];
            buffData.savedMap=[savedTimed.endTime,savedCount.endTime,localServer.curSave.buffs.length];
            gameData.playerIsInTown=true;
            buffManager.advanceTime(4000);
            buffData.exitMap=[sceneBuffs.length,sceneBuffs[0].time,savedTimed.endTime,savedCount.endTime];
            buffManager.addBuffData({id:3,buffId:32001,number:0,endTime:5000});
            buffData.shortRefresh=[sceneBuffs.length,sceneBuffs[0].time];
            buffManager.addBuffData({id:4,buffId:32001,number:0,endTime:12000});
            buffData.longRefresh=[sceneBuffs.length,sceneBuffs[0].time];
            buffManager.addBuffData({id:5,buffId:42004,number:0,endTime:8000});
            buffData.differentBuffs=[sceneBuffs.length,sceneBuffs[0].buffId,sceneBuffs[1].buffId];
            gameData.playerIsInTown=true;
            var timedSpecial:Object = domain.getDefinition("LocalServerPlayerHandler")["addBuff"](98001,true);
            buffData.special98001=timedSpecial ? timedSpecial.endTime : -1;
            domain.getDefinition("LocalHold")["saveDataAll"]();
            dump("obs-"+a[2]+".json",JSON.stringify(buffData));
         }
         if(a[1] == "buff-reload") {
            var reloadedManager:Object = domain.getDefinition("models.managers.BuffSceneManager")["getIns"]();
            var reloadedServer:Object = domain.getDefinition("LocalServerMethod");
            var reloadedHandler:Object = domain.getDefinition("LocalServerPlayerHandler");
            var currentBuffs:Array = reloadedHandler.getCurBuffs();
            reloadedManager.data={buffs:currentBuffs};
            var firstTimed:Object = null;
            var specialTimed:Object = null;
            for each(var savedBuff:Object in reloadedServer.curSave.buffs) {
               if(savedBuff.buffId == 32001) firstTimed=savedBuff;
               if(savedBuff.buffId == 98001) specialTimed=savedBuff;
            }
            var reloadedData:Object = {loaded:reloadedManager.buffSceneVos.length,
               remaining:firstTimed ? firstTimed.endTime : -1,
               special:specialTimed ? specialTimed.endTime : -1};
            domain.getDefinition("models.GameData").playerIsInTown=true;
            reloadedManager.advanceTime(2500);
            reloadedHandler.getCurBuffs();
            reloadedData.afterTownWait=firstTimed ? firstTimed.endTime : -1;
            reloadedData.specialAfterTownWait=specialTimed ? specialTimed.endTime : -1;
            dump("obs-"+a[2]+".json",JSON.stringify(reloadedData));
         }
         if(a[1] == "state") {
            var manager:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]();
            var player:Object = manager.getCurretPlayerInfo();
            var save:Object = domain.getDefinition("LocalServerMethod")["curSave"];
            var ids:Array = a[3] as Array;
            var counts:Array = [];
            for each(var targetId:int in ids) {
               var displayed:Object = player.itemsBag.hasItemById(targetId);
               var stored:int = 0;
               for each(var inv:Object in save.itemsBag.items) {
                  if(inv.id == targetId) stored += int(inv.count);
               }
               counts.push([targetId, displayed ? displayed.count : 0, stored]);
            }
            var town:DisplayObject = find(stage,"viewers.container::TownMap");
            var progress:MovieClip = find(stage,"preload") as MovieClip;
            dump("state-" + a[2] + ".json",JSON.stringify({
               town:town ? town.name : null, progress:progress ? progress.currentFrame : null,
               spirit:player.spirit, gem:player.pointTicket, petArenaCoin:player.petArenaCoin,
               diskPetArenaCoin:save.petArenaCoin, counts:counts, body:save.body,
               wing:save.wingList, diskExp:save.p1.experience, level:save.p1.level, diskSpirit:save.spirit, errors:errors}));
         }
         if(a[1] == "limit") {
            var m:Object = domain.getDefinition("modules.mall.model.MallModelManager")["getIns"]();
            var item:Object = m.getMallVoById(a[2]);
            item.purchaseMaxNum = 1;
            item.shelfTime = "2000-01-01 00:00:00";
            item.underTime = "2000-01-02 00:00:00";
            var u:Object = domain.getDefinition("models.managers.UserModelManager")["getIns"]();
            u.getCurretPlayerInfo().specialItemBuyNum = [{goodsId:a[2],num:1}];
         }
         if(a[1] == "nth") {
            var parent:DisplayObject = find(stage,a[2]);
            var found:Array = []; walk(parent,a[3],found);
            target = found[a[4]];
            if(!target || ("mouseEnabled" in target && !Object(target).mouseEnabled)) {
               fileHandler.note("test target unavailable " + a); return;
            }
            fileHandler.note("nth " + a + " " + target.name);
            target.dispatchEvent(new MouseEvent("rollOver"));
            target.dispatchEvent(new MouseEvent("mouseDown",true,false,1,1));
            target.dispatchEvent(new MouseEvent("mouseUp",true,false,1,1));
            target.dispatchEvent(new MouseEvent("click",true,false,1,1));
         }
         if(a[1] == "shot")
         {
            b = new BitmapData(940,590,false,0);
            b.draw(stage);
            this.dump(a[0] + ".png",b.encode(b.rect,new PNGEncoderOptions()));
            b.dispose();
            try
            {
               this.dump(a[0] + ".txt",this.tree(stage));
            }
            catch(ex:Error)
            {
               fileHandler.note("tree failed " + a[0] + " " + ex);
            }
            fileHandler.note("shot " + a[0]);
         }
      }
   }
}
