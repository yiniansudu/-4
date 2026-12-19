package modules.maze.view
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.basic.BasicView;
   import modules.maze.model.MazeModelManager;
   import modules.utils.NapeWorld;
   import modules.utils.Unify;
   import nape.geom.Vec2;
   import nape.phys.Body;
   
   public class MazeGame extends BasicView
   {
      
      private var napeWorld:NapeWorld;
      
      private var canvas:MovieClip;
      
      private var hero:Body;
      
      protected var innerStage:Object;
      
      private var controlObj:Object = {
         "u":false,
         "d":false,
         "l":false,
         "r":false
      };
      
      private var cwidth:int;
      
      private var cheight:int;
      
      private var heroMc:MovieClip;
      
      private var boxs:Array = [];
      
      public var openBox:MovieClip;
      
      private var itemId:int;
      
      private var fireStatus:int = 0;
      
      private var FIRE_HAVE:int = 1;
      
      private var FIRE_NO:int = 2;
      
      private var bullets:Array = [];
      
      private var bulletVec:Vec2 = new Vec2(1,1);
      
      private var clearTime:int;
      
      public function MazeGame(param1:int, param2:int)
      {
         cwidth = param1;
         cheight = param2;
         super();
      }
      
      override protected function render() : void
      {
         var _loc8_:int = 0;
         var _loc9_:MovieClip = null;
         var _loc15_:int = 0;
         var _loc14_:int = 0;
         var _loc1_:int = 0;
         var _loc10_:MovieClip = null;
         var _loc6_:int = 0;
         var _loc5_:Boolean = false;
         var _loc7_:int = 0;
         var _loc13_:MovieClip = null;
         napeWorld = new NapeWorld();
         napeWorld.createWorld();
         this.moduleName = "maze";
         canvas = getMovieClip("min_container");
         _loc8_ = 0;
         while(_loc8_ < canvas.numChildren)
         {
            _loc9_ = canvas.getChildAt(_loc8_) as MovieClip;
            if(_loc9_)
            {
               _loc9_.alpha = 0;
               _loc15_ = _loc9_.x;
               _loc14_ = _loc9_.y;
               napeWorld.createRect(_loc15_,_loc14_,_loc9_.width,_loc9_.height);
            }
            _loc8_++;
         }
         this.addChild(canvas);
         var _loc12_:Array = MazeModelManager.getIns().currentVo.orders;
         var _loc11_:Array = MazeModelManager.getIns().openNums;
         _loc8_ = 0;
         while(_loc8_ < 4)
         {
            _loc1_ = int(_loc12_[_loc8_]);
            _loc10_ = getMovieClip("min_panel_" + _loc1_);
            _loc10_.x = 45 + int(_loc8_ / 2) * (_loc10_.width - 13);
            _loc10_.y = 45 + int(_loc8_ % 2) * (_loc10_.height - 13);
            canvas.addChild(_loc10_);
            _loc6_ = 0;
            while(_loc6_ < _loc10_.numChildren)
            {
               _loc9_ = _loc10_.getChildAt(_loc6_) as MovieClip;
               if(_loc9_)
               {
                  _loc9_.alpha = 0;
                  _loc15_ = _loc10_.x + _loc9_.x;
                  _loc14_ = _loc10_.y + _loc9_.y;
                  if(_loc9_.name.split("_")[0] != "box")
                  {
                     napeWorld.createRect(_loc15_,_loc14_,_loc9_.width,_loc9_.height);
                  }
                  else
                  {
                     _loc5_ = true;
                     _loc7_ = 0;
                     while(_loc7_ < _loc11_.length)
                     {
                        if(_loc11_[_loc7_] == _loc9_.name.split("_")[1])
                        {
                           _loc5_ = false;
                           break;
                        }
                        _loc7_++;
                     }
                     if(_loc5_)
                     {
                        _loc13_ = getMovieClip("box_panel");
                        _loc13_.addFrameScript(_loc13_.totalFrames - 3,addHandler);
                        _loc13_.name = _loc9_.name;
                        _loc13_.x = _loc15_;
                        _loc13_.y = _loc14_;
                        canvas.addChild(_loc13_);
                        boxs.push(_loc13_);
                     }
                  }
               }
               _loc6_++;
            }
            _loc8_++;
         }
         var _loc2_:Bitmap = getBitmap("outWall");
         _loc2_.x = _loc2_.y = 45;
         canvas.addChild(_loc2_);
         napeWorld.canvas = canvas;
         napeWorld.createWall();
         napeWorld.createDebugDraw(canvas.width,canvas.height);
         heroMc = getMovieClip("role_circle_head");
         heroMc.gotoAndStop(Unify.getP1Frame());
         hero = napeWorld.createCircle(90,90,30,false,0,heroMc);
         hero.allowRotation = false;
         var _loc4_:int = 300;
         var _loc3_:int = 150;
         innerStage = {
            "left":_loc4_,
            "top":_loc3_,
            "right":cwidth - _loc4_,
            "bottom":cheight - _loc3_
         };
         fireStatus = FIRE_NO;
         addEvent();
      }
      
      protected function addHandler() : void
      {
         var _loc1_:int = openBox.totalFrames;
         if(itemId > 0)
         {
            openBox.gotoAndStop(_loc1_ - 1);
         }
         else
         {
            openBox.gotoAndStop(_loc1_);
         }
      }
      
      public function restart() : void
      {
         addEvent();
         controlObj = {
            "u":false,
            "d":false,
            "l":false,
            "r":false
         };
         hero.position.x = 90;
         hero.position.y = 90;
         if(openBox && canvas.contains(openBox))
         {
            canvas.removeChild(openBox);
         }
      }
      
      public function setItemId(param1:int) : void
      {
         itemId = param1;
         if(openBox)
         {
            openBox.play();
         }
         else
         {
            setTimeout(removeEvent,200);
         }
      }
      
      private function fire() : void
      {
         var _loc2_:Vec2 = null;
         var _loc1_:Body = null;
         clearTimeout(clearTime);
         if(fireStatus == FIRE_HAVE)
         {
            clearTime = setTimeout(fire,1000);
            _loc2_ = new Vec2(hero.position.x,hero.position.y);
            _loc2_.x += bulletVec.x * 50;
            _loc2_.y += bulletVec.y * 50;
            _loc1_ = napeWorld.createCircle(_loc2_.x,_loc2_.y,10,false);
            bulletVec.x *= 100;
            bulletVec.y *= 100;
            _loc1_.applyImpulse(bulletVec);
            trace("发射一颗子弹");
         }
      }
      
      protected function keyBoardEventHanlder(param1:KeyboardEvent) : void
      {
         if(param1.type == "keyDown")
         {
            if(param1.keyCode == 38 || param1.keyCode == 87)
            {
               controlObj.u = true;
               bulletVec.y = -1;
            }
            if(param1.keyCode == 37 || param1.keyCode == 65)
            {
               controlObj.l = true;
               heroMc.scaleX = -1;
               bulletVec.x = -1;
            }
            if(param1.keyCode == 39 || param1.keyCode == 68)
            {
               controlObj.r = true;
               heroMc.scaleX = 1;
               bulletVec.x = 1;
            }
            if(param1.keyCode == 40 || param1.keyCode == 83)
            {
               controlObj.d = true;
               bulletVec.y = 1;
            }
         }
         else if(param1.type == "keyUp")
         {
            if(param1.keyCode == 38 || param1.keyCode == 87)
            {
               controlObj.u = false;
               bulletVec.y = 0;
            }
            if(param1.keyCode == 37 || param1.keyCode == 65)
            {
               controlObj.l = false;
               bulletVec.x = 0;
            }
            if(param1.keyCode == 39 || param1.keyCode == 68)
            {
               controlObj.r = false;
               bulletVec.x = 0;
            }
            if(param1.keyCode == 40 || param1.keyCode == 83)
            {
               controlObj.d = false;
               bulletVec.y = 0;
            }
            if(param1.keyCode == 74)
            {
               fireStatus = FIRE_NO;
            }
         }
      }
      
      protected function updateWorld(param1:Event) : void
      {
         var _loc7_:int = 0;
         var _loc6_:MovieClip = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < boxs.length)
         {
            _loc6_ = boxs[_loc7_];
            _loc4_ = heroMc.x - _loc6_.x;
            _loc5_ = heroMc.y - _loc6_.y;
            if(Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_) < 20)
            {
               hitHandler(_loc6_);
               boxs.splice(_loc7_,1);
               return;
            }
            _loc7_++;
         }
         napeWorld.updateWorld(false);
         if(controlObj.u)
         {
            hero.velocity.y = -300;
         }
         else if(controlObj.d)
         {
            hero.velocity.y = 300;
         }
         else
         {
            hero.velocity.y = 0;
         }
         if(controlObj.l)
         {
            hero.velocity.x = -300;
         }
         else if(controlObj.r)
         {
            hero.velocity.x = 300;
         }
         else
         {
            hero.velocity.x = 0;
         }
         var _loc2_:int = hero.position.x + this.x;
         var _loc3_:int = hero.position.y + this.y;
         if(_loc2_ < innerStage.left)
         {
            this.x = innerStage.left - hero.position.x;
            if(this.x > 0)
            {
               this.x = 0;
            }
         }
         else if(_loc2_ > innerStage.right)
         {
            this.x = innerStage.right - hero.position.x;
            if(this.x <= cwidth - canvas.width)
            {
               this.x = cwidth - canvas.width;
            }
         }
         if(_loc3_ < innerStage.top)
         {
            this.y = innerStage.top - hero.position.y;
            if(this.y > 0)
            {
               this.y = 0;
            }
         }
         else if(_loc3_ > innerStage.bottom)
         {
            this.y = innerStage.bottom - hero.position.y;
            if(this.y <= cheight - canvas.height)
            {
               this.y = cheight - canvas.height;
            }
         }
      }
      
      private function hitHandler(param1:MovieClip) : void
      {
         removeEvent();
         openBox = param1;
         this.newDispatchEvent("find",param1.name.split("_")[1]);
      }
      
      private function removeEvent() : void
      {
         this.removeEventListener("enterFrame",updateWorld);
         stage.removeEventListener("keyDown",keyBoardEventHanlder);
         stage.removeEventListener("keyUp",keyBoardEventHanlder);
      }
      
      private function addEvent() : void
      {
         this.addEventListener("enterFrame",updateWorld);
         stage.addEventListener("keyDown",keyBoardEventHanlder);
         stage.addEventListener("keyUp",keyBoardEventHanlder);
      }
      
      override public function dispose() : void
      {
         removeEvent();
         napeWorld.dispose();
         napeWorld = null;
      }
   }
}

