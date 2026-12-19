package modules.treeDay.view
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.basic.BasicView;
   import modules.utils.NapeWorld;
   import modules.utils.Unify;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyList;
   import nape.phys.BodyType;
   
   public class TreeDayGameView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      private var napeWorld:NapeWorld;
      
      private var canvas:MovieClip;
      
      private var currBody:Body;
      
      private var currTime:Number;
      
      private var canHit:Boolean = true;
      
      private var configs:Array = [];
      
      private var topLine:int = 140;
      
      private var winEnd:int = 9;
      
      private var isDebug:Boolean = false;
      
      private var txtLevel:TextField;
      
      private var currLevel:int = 1;
      
      private var bodys:Array = [];
      
      private var overView:MovieClip;
      
      private var txtOver:TextField;
      
      private var seedOver:MovieClip;
      
      private var smMc:MovieClip;
      
      private var lineOver:MovieClip;
      
      private var canWid:int;
      
      public var isPlayGame:Boolean;
      
      public function TreeDayGameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("game_panel");
         overView = getMovieClip("game_over");
         overView.addEventListener("click",onClose);
         smMc = this.getMc("smMc");
         lineOver = this.getMc("lineOver");
         super.render();
         this.initView();
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
      
      public function initView() : void
      {
         canvas = this.getMc("container");
         this.addChild(canvas);
         canWid = canvas.width;
         napeWorld = new NapeWorld();
         napeWorld.canvas = canvas;
         napeWorld.createWorld(0,2000);
         var _loc1_:int = 100;
         var _loc4_:int = -_loc1_ / 2;
         var _loc2_:int = canvas.width - _loc4_;
         var _loc3_:int = canvas.height - _loc4_;
         napeWorld.createRect(canvas.width / 2,_loc3_,canvas.width,_loc1_,true);
         napeWorld.createRect(_loc4_,canvas.height / 2,_loc1_,canvas.height,true);
         napeWorld.createRect(_loc2_,canvas.height / 2,_loc1_,canvas.height,true);
         napeWorld.createDebugDraw(canvas.width,canvas.height);
         txtLevel = this.createTextField(670,topLine,122,25,"left",18);
         txtOver = this.createTextField(414,169,130,40,"center",30,16770701,true,12671752);
         seedOver = this.getMovieClip("sow");
         seedOver.x = 482;
         seedOver.y = 333;
         overView.addChild(txtOver);
         overView.addChild(seedOver);
         this.initData();
         this.updateLevel();
      }
      
      public function start(param1:Object) : void
      {
         isPlayGame = !!param1;
         trace("是否正式游戏：" + isPlayGame);
         smMc.gotoAndStop(1);
         lineOver.visible = false;
         isPlayGame ? this.hide("btn_close") : this.show("btn_close");
         if(overView.parent)
         {
            overView.parent.removeChild(overView);
         }
         canvas.addEventListener("enterFrame",updateWorld);
         canvas.addEventListener("mouseDown",onDown);
         currLevel = 1;
         canHit = true;
         this.createBody();
         this.updateLevel();
      }
      
      protected function initData() : void
      {
         configs = [31,47,66,72,90,111,116,155,185];
      }
      
      protected function updateLevel() : void
      {
         txtLevel.text = "灵种等级：" + currLevel;
      }
      
      protected function createBody() : void
      {
         if(!this.parent)
         {
            return;
         }
         if(lineOver.visible)
         {
            return;
         }
         var _loc1_:int = currLevel >= 6 ? currLevel - 2 : 3;
         var _loc2_:int = Math.floor(Math.random() * _loc1_);
         currBody = addBody(_loc2_,160,topLine - 80);
         currBody.type = BodyType.KINEMATIC;
         currBody.cbTypes.add(napeWorld.hitCbType);
      }
      
      protected function addBody(param1:Number, param2:Number, param3:Number) : Body
      {
         var _loc5_:Number = configs[param1] / 2;
         var _loc6_:MovieClip = this.getMovieClip("sow");
         _loc6_.hit.alpha = 0;
         _loc6_.gotoAndStop(param1 + 1);
         var _loc4_:Body = napeWorld.createCircle(param2,param3,_loc5_,false,0,_loc6_);
         _loc4_.shapes.at(0).material.elasticity = 0.1;
         _loc4_.userData.number = param1;
         _loc4_.userData.r = _loc5_;
         _loc4_.mass = _loc5_ * 100;
         bodys.push(_loc4_);
         return _loc4_;
      }
      
      protected function onDown(param1:MouseEvent) : void
      {
         if(!currBody)
         {
            return;
         }
         canvas.addEventListener("mouseMove",onMove);
         canvas.addEventListener("mouseUp",onUp);
         this.moveX(param1);
      }
      
      protected function onMove(param1:MouseEvent) : void
      {
         this.moveX(param1);
      }
      
      protected function moveX(param1:MouseEvent) : void
      {
         if(param1.stageY < topLine)
         {
            return;
         }
         var _loc5_:Number = param1.stageX;
         var _loc4_:Number = _loc5_ - canvas.x;
         var _loc2_:int = 15;
         var _loc3_:int = canWid - _loc2_;
         if(_loc4_ > _loc2_ && _loc4_ < _loc3_)
         {
            currBody.position.x = _loc4_;
            currBody.userData.graphic.x = _loc4_;
         }
         else if(_loc4_ < _loc2_)
         {
            currBody.position.x = _loc2_;
            currBody.userData.graphic.x = _loc2_;
         }
         else if(_loc4_ > _loc3_)
         {
            currBody.position.x = _loc3_;
            currBody.userData.graphic.x = _loc3_;
         }
      }
      
      protected function onUp(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         if(e.stageY < topLine)
         {
            return;
         }
         if(smMc.currentFrame == 1)
         {
            smMc.gotoAndPlay(2);
         }
         canvas.removeEventListener("mouseMove",onMove);
         canvas.removeEventListener("mouseUp",onUp);
         currBody.type = BodyType.DYNAMIC;
         currBody = null;
         clearTimeout(currTime);
         currTime = setTimeout(function():void
         {
            createBody();
         },1000);
      }
      
      public function clearBodies() : void
      {
         var list:BodyList = napeWorld.world.bodies;
         list.filter(function(param1:Body):Boolean
         {
            return !param1.isDynamic();
         });
      }
      
      public function showOver(param1:Object) : void
      {
         var _loc2_:int = int(param1.score);
         this.addChild(overView);
         overView.gotoAndStop(_loc2_ > 0 ? 1 : 2);
         if(_loc2_ > 0)
         {
            Unify.show(this.txtOver,this.seedOver);
            this.txtOver.text = "灵液：" + _loc2_;
            this.seedOver.gotoAndStop(currLevel);
         }
      }
      
      protected function gameOver(param1:int) : void
      {
         trace("游戏是否过关" + !!param1);
         canvas.removeEventListener("enterFrame",updateWorld);
         canvas.removeEventListener("mouseDown",onDown);
         if(!param1)
         {
            lineOver.play();
            lineOver.visible = true;
         }
         setTimeout(delayOver,1200);
      }
      
      protected function delayOver() : void
      {
         Unify.hide(this.txtOver,this.seedOver);
         if(isPlayGame)
         {
            this.newDispatchEvent("complete",{"index":currLevel});
         }
         else
         {
            this.addChild(overView);
            overView.gotoAndStop(3);
         }
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         var _loc4_:BodyList = null;
         var _loc3_:Body = null;
         var _loc2_:MovieClip = null;
         super.removeFromParent(param1);
         if(napeWorld)
         {
            _loc4_ = napeWorld.world.bodies;
            TweenMax.resumeAll();
            while(bodys.length > 0)
            {
               _loc3_ = bodys[0];
               if(_loc3_)
               {
                  _loc2_ = _loc3_.userData.graphic;
                  if(_loc2_ && _loc2_.parent)
                  {
                     _loc2_.parent.removeChild(_loc2_);
                  }
                  _loc4_.remove(_loc3_);
               }
               bodys.splice(0,1);
            }
         }
      }
      
      protected function hitBeginCallBack(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Body = null;
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:Array = [param1.int1,param1.int2];
         var _loc2_:int = topLine - 40;
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc7_];
            _loc6_ = _loc4_.position.y;
            if(_loc4_.userData.graphic)
            {
               _loc3_ = _loc4_.userData.graphic;
               _loc6_ -= configs[_loc3_.currentFrame] / 2;
            }
            if(_loc6_ < _loc2_)
            {
               trace("游戏结束");
               this.gameOver(0);
               return;
            }
            _loc7_++;
         }
      }
      
      protected function updateWorld(param1:Event) : void
      {
         var list:BodyList;
         var topLine2:int;
         var i:int;
         var a:Body;
         var y:int;
         var mc:MovieClip;
         var j:int;
         var b:Body;
         var s1:Sprite;
         var s2:Sprite;
         var sx:Number;
         var sy:Number;
         var aPos:Vec2;
         var bPos:Vec2;
         var pos:Vec2;
         var aVel:Vec2;
         var bVel:Vec2;
         var frame:int;
         var event:Event = param1;
         napeWorld.updateWorld(isDebug);
         if(!canHit)
         {
            true;
         }
         list = napeWorld.world.bodies;
         topLine2 = topLine - 40;
         i = 0;
         loop0:
         while(i < list.length)
         {
            a = list.at(i);
            y = a.position.y;
            if(a.userData.graphic)
            {
               mc = a.userData.graphic;
               y -= configs[mc.currentFrame] / 2;
            }
            if(y < topLine2)
            {
               if(a.velocity.length > 0 && a.velocity.length < 10)
               {
                  trace("游戏结束");
                  this.gameOver(0);
               }
            }
            j = 0;
            while(j < list.length)
            {
               b = list.at(j);
               if(a != b && a.userData.graphic && b.userData.graphic)
               {
                  s1 = a.userData.graphic;
                  s2 = b.userData.graphic;
                  sx = s1.x - s2.x;
                  sy = s1.y - s2.y;
                  if(a.userData.number == b.userData.number)
                  {
                     if(Math.sqrt(sx * sx + sy * sy) < b.userData.r * 2)
                     {
                        aPos = a.position;
                        bPos = b.position;
                        pos = new Vec2((aPos.x + bPos.x) / 2,(aPos.y + bPos.y) / 2);
                        aVel = a.velocity;
                        bVel = b.velocity;
                        frame = a.userData.number + 1;
                        list.remove(a);
                        list.remove(b);
                        TweenMax.to(s1,0.2,{
                           "x":pos.x,
                           "y":pos.y
                        });
                        TweenMax.to(s2,0.2,{
                           "x":pos.x,
                           "y":pos.y,
                           "onComplete":function():void
                           {
                              var body:Body;
                              var p:Object;
                              var mc:MovieClip;
                              var total:int;
                              if(!parent)
                              {
                                 trace("无parent");
                                 return;
                              }
                              body = addBody(frame,pos.x,pos.y);
                              p = {
                                 "x":canvas.x + pos.x,
                                 "y":canvas.y + pos.y
                              };
                              newDispatchEvent("change",{
                                 "name":moduleName,
                                 "pos":p,
                                 "label":"s" + (frame + 1)
                              });
                              mc = body.userData.graphic;
                              mc.alpha = 0;
                              body.type = BodyType.KINEMATIC;
                              TweenMax.to(mc,0.2,{
                                 "alpha":1,
                                 "onComplete":function():void
                                 {
                                    body.type = BodyType.DYNAMIC;
                                 }
                              });
                              s1.parent.removeChild(s1);
                              s2.parent.removeChild(s2);
                              total = frame + 1;
                              if(total == winEnd)
                              {
                                 gameOver(1);
                              }
                              canHit = true;
                              currLevel = Math.max(currLevel,total);
                              updateLevel();
                           }
                        });
                        canHit = false;
                        break loop0;
                     }
                  }
               }
               j = j + 1;
            }
            i = i + 1;
         }
      }
   }
}

