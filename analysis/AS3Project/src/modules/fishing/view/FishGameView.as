package modules.fishing.view
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.fishing.model.FishingProxy;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   
   public class FishGameView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      protected var fisher:MovieClip;
      
      protected var pole:MovieClip;
      
      protected var line:MovieClip;
      
      protected var hook:MovieClip;
      
      protected var isFishing:Boolean;
      
      protected var speedHook:Number;
      
      protected var config:Object;
      
      protected var fishs:Array = [];
      
      protected var hookFish:Fish;
      
      protected var txt1:TextField;
      
      protected var txt2:TextField;
      
      protected var txt3:TextField;
      
      protected var topIcon:MovieClip;
      
      protected var over:OverView;
      
      protected var win:WinView;
      
      protected var tip:TipEvent;
      
      public var help:BasicView;
      
      public var record:BasicView;
      
      public function FishGameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         mainPanel = addMovieClip("game_panel");
         super.render();
         over = new OverView(moduleName);
         win = new WinView(moduleName);
         topIcon = this.getMc("topIcon");
         fisher = this.getMc("fisher");
         pole = fisher.pole;
         line = fisher.line;
         hook = fisher.hook;
         this.addEventListener("mouseMove",onMouseMove);
         this.addEventListener("mouseDown",onMouseDown);
         this.addLoopEvent();
         this.initConfig();
         this.initText();
         tip = new TipEvent(mainPanel);
         var _loc1_:Array = [299,300,301];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            tip.addDisplayEvent("tip" + (int(_loc2_ + 1)),_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function initText() : void
      {
         txt1 = this.createTextField(700,20,30,25,"center",18);
         txt2 = this.createTextField(770,20,30,25,"center",18);
         txt3 = this.createTextField(830,20,30,25,"center",18);
         this.update();
      }
      
      private function initConfig() : void
      {
         config = Unify.vo(1,"Fish.xml");
         this.initHook();
         this.initFish();
      }
      
      private function initFish() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Fish = null;
         var _loc1_:String = null;
         _loc3_ = 1;
         while(_loc3_ <= 6)
         {
            _loc2_ = new Fish(this.moduleName);
            _loc1_ = config["fish" + _loc3_];
            _loc2_.setData("fish" + _loc3_,JSON.parse(_loc1_));
            this.addChild(_loc2_);
            fishs.push(_loc2_);
            _loc3_++;
         }
      }
      
      private function initHook() : void
      {
         line.height = config.lineLength;
         hook.x = line.x;
         hook.y = line.y + line.height;
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = config.hookId.split(";");
         var _loc1_:Array = [txt1,txt2,txt3];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = Unify.getItemNumById(_loc3_[_loc4_]);
            _loc1_[_loc4_].text = String(_loc2_);
            _loc4_++;
         }
      }
      
      protected function isCanFish(param1:MouseEvent) : Boolean
      {
         if(this.isFishing || param1.stageY < 300 && param1.stageX > 860)
         {
            return true;
         }
         if(checkParent)
         {
            return true;
         }
         return false;
      }
      
      protected function get checkParent() : Boolean
      {
         if(help.parent || record.parent || over.parent || win.parent)
         {
            return true;
         }
         return false;
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         var _loc6_:int = 0;
         var _loc9_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc4_:int = 0;
         var _loc2_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         if(this.isCanFish(param1))
         {
            return;
         }
         if(this.parent)
         {
            _loc6_ = 470;
            _loc9_ = param1.stageX;
            _loc8_ = 0;
            _loc4_ = 0;
            if(_loc9_ < _loc6_)
            {
               _loc8_ = _loc6_ - _loc9_;
               _loc4_ = 1;
            }
            else
            {
               _loc8_ = _loc9_ - _loc6_;
               _loc4_ = 101;
            }
            _loc8_ = Math.floor(_loc8_ / _loc6_ * 100);
            fisher.gotoAndStop(_loc4_ + _loc8_);
            _loc2_ = 90 - pole.rotation;
            _loc7_ = pole.scaleY * 126;
            _loc3_ = pole.x + Math.cos(3.141592653589793 / 180 * _loc2_) * _loc7_;
            _loc5_ = pole.y - Math.sin(3.141592653589793 / 180 * _loc2_) * _loc7_;
            line.x = _loc3_;
            line.y = _loc5_;
            hook.x = _loc3_;
            hook.y = _loc5_ + line.height;
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         if(this.isCanFish(param1))
         {
            return;
         }
         if(txt1.text == "0" && txt2.text == "0" && txt3.text == "0")
         {
            this.alert(0,"鱼钩不足");
            return;
         }
         if(topIcon.y >= 0)
         {
            TweenMax.to(topIcon,0.5,{"y":-200});
         }
         if(this.parent)
         {
            this.isFishing = true;
            this.speedHook = config.speedDown;
            this.hookFish = null;
         }
      }
      
      protected function addLoopEvent() : void
      {
         this.addEventListener("enterFrame",onEventFrame);
      }
      
      protected function removeLoopEvent() : void
      {
         this.removeEventListener("enterFrame",onEventFrame);
      }
      
      protected function onEventFrame(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Fish = null;
         var _loc4_:Point = null;
         if(this.parent)
         {
            _loc3_ = int(fishs.length);
            _loc5_ = 0;
            if(this.isFishing)
            {
               line.height += this.speedHook;
               hook.y += this.speedHook;
               _loc4_ = hook.parent.localToGlobal(new Point(hook.x,hook.y));
               if(this.hookFish)
               {
                  this.hookFish.x = _loc4_.x;
                  this.hookFish.y = _loc4_.y;
               }
               if(_loc4_.y > config.bottom)
               {
                  this.speedHook = -config.speedUp;
               }
               if(line.height < config.lineLength)
               {
                  this.initHook();
                  this.isFishing = false;
                  if(this.hookFish)
                  {
                     this.gameWin(this.hookFish.param);
                     this.hookFish.downBox();
                     this.hookFish = null;
                  }
               }
               if(this.hookFish == null && !checkParent)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_)
                  {
                     _loc2_ = fishs[_loc5_];
                     if(_loc2_.hit.hitTestPoint(_loc4_.x,_loc4_.y + 10))
                     {
                        if(_loc2_.isCan)
                        {
                           _loc2_.getHooked();
                           this.speedHook = -config.speedUp;
                           this.hookFish = _loc2_;
                        }
                        else
                        {
                           this.gameOver();
                           _loc2_.flee();
                        }
                        break;
                     }
                     _loc5_++;
                  }
               }
            }
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc2_ = fishs[_loc5_];
               _loc2_.loop();
               _loc5_++;
            }
         }
      }
      
      public function showCd() : void
      {
         this.addChild(over);
         over.start(FishingProxy.cdTime);
      }
      
      public function getFishShow(param1:Object) : void
      {
         if(param1.index > 0)
         {
            this.update();
            win.x = 0;
            win.start(param1);
         }
         else
         {
            this.alert(309);
            over.removeFromParent();
            fishLeave();
         }
      }
      
      public function fishLeave() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Fish = null;
         _loc2_ = 0;
         while(_loc2_ < fishs.length)
         {
            _loc1_ = fishs[_loc2_];
            _loc1_.fishLeave();
            _loc2_++;
         }
      }
      
      public function closeOverWin() : void
      {
         over.removeFromParent();
         win.removeFromParent();
      }
      
      protected function gameWin(param1:Object) : void
      {
         this.addChild(win);
         win.x = 2000;
         this.newDispatchEvent("complete",param1);
      }
      
      protected function gameOver() : void
      {
         this.addChild(over);
         over.x = 2000;
         this.speedHook = -config.speedUp;
         this.newDispatchEvent("complete",{"index":0});
      }
      
      override public function dispose() : void
      {
         this.removeEventListener("mouseMove",onMouseMove);
         this.removeEventListener("mouseDown",onMouseDown);
         this.removeLoopEvent();
         super.dispose();
      }
   }
}

import com.greensock.TweenMax;
import com.greensock.easing.Quad;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.fishing.model.FishingProxy;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import modules.utils.time.TimeFactory;
import org.moon.TipsManager;

class Fish extends BasicView
{
   
   private var data:Object;
   
   private var speed:Number;
   
   private var min:Number = -70;
   
   private var max:Number = 1110;
   
   private var bottom:Number;
   
   private var state:int;
   
   private var scaleXY:Number;
   
   public var hit:MovieClip;
   
   public function Fish(param1:String)
   {
      super();
      this.moduleName = param1;
   }
   
   public function setData(param1:String, param2:Object) : void
   {
      this.mainPanel = this.addMovieClip(param1);
      this.hit = this.getMc("hit");
      this.hit.alpha = 0;
      this.data = param2;
      this.scaleXY = param2.scaleXY || 1;
      this.initState();
   }
   
   public function initState() : void
   {
      var _loc3_:Array = null;
      var _loc1_:int = 0;
      var _loc2_:int = 0;
      if(this.mainPanel)
      {
         this.state = 1;
         this.scaleX = this.scaleY = this.scaleXY;
         if(data.posY > 0)
         {
            this.y = data.posY;
         }
         else
         {
            _loc3_ = data.posY.split("-");
            _loc1_ = int(_loc3_[0]);
            _loc2_ = int(_loc3_[1]);
            this.y = _loc1_ + Math.random() * (_loc2_ - _loc1_);
         }
         this.mainPanel.gotoAndStop(1);
         if(Math.random() < 0.5)
         {
            this.setLeft();
         }
         else
         {
            this.setRight();
         }
      }
   }
   
   private function setLeft() : void
   {
      this.x = min;
      this.scaleX = this.scaleXY;
      this.speed = data.speedX;
   }
   
   private function setRight() : void
   {
      this.x = max;
      this.scaleX = -this.scaleXY;
      this.speed = -data.speedX;
   }
   
   public function getHooked() : void
   {
      this.mainPanel.gotoAndStop(2);
      this.state = 2;
   }
   
   public function downBox() : void
   {
      this.state = 3;
      var _loc1_:Number = Number(data.scale);
      this.bottom = 166 - this.height / 2 * _loc1_;
      var _loc3_:Number = _loc1_ * this.scaleX;
      var _loc2_:Number = _loc1_ * this.scaleY;
      TweenMax.to(this,1,{
         "scaleX":_loc3_,
         "scaleY":_loc2_,
         "x":400,
         "y":60,
         "onComplete":moveCallBack,
         "ease":Quad.easeOut
      });
   }
   
   private function moveCallBack() : void
   {
      TweenMax.to(this,0.5,{
         "y":this.bottom,
         "ease":Quad.easeIn,
         "onComplete":overCallBack
      });
   }
   
   private function overCallBack() : void
   {
      if(this.parent)
      {
         this.initState();
      }
   }
   
   public function flee() : void
   {
      TweenMax.to(this,0.1,{
         "rotation":30,
         "repeat":3,
         "yoyo":true
      });
   }
   
   public function get param() : Object
   {
      return {"index":data.index};
   }
   
   public function get isCan() : Boolean
   {
      var _loc1_:int = Unify.getItemNumById(data.changeId);
      return _loc1_ >= data.changeNum;
   }
   
   public function loop() : void
   {
      if(this.state == 1)
      {
         this.x += this.speed;
         if(this.x < min)
         {
            this.setLeft();
         }
         if(this.x > max)
         {
            this.setRight();
         }
      }
   }
   
   public function fishLeave() : void
   {
      if(this.speed > 0)
      {
         TweenMax.to(this,0.5,{"x":max});
      }
      else
      {
         TweenMax.to(this,0.5,{"x":min});
      }
   }
}

class OverView extends BasicView
{
   
   protected var txtTime:TextField;
   
   public function OverView(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.getMovieClip("over_panel");
      this.addChild(mainPanel);
      txtTime = this.createTextField(375,362,177,25,"center",18,15029086,false);
      var _loc2_:String = TipsManager.align(Unify.tip(309));
      this.createtTitleTextMultiline(313,261,316,70,_loc2_,0,20,9545176,true,2174533);
   }
   
   public function start(param1:Number) : void
   {
      var _loc2_:String = "OverView";
      TimeFactory.getIns().removeTime(_loc2_);
      TimeFactory.getIns().createDownTime(_loc2_,param1,onTime,true);
   }
   
   private function onTime(param1:Object) : void
   {
      this.txtTime.text = param1.show;
      if(param1.value == 0)
      {
         this.removeFromParent();
      }
   }
}

class WinView extends BasicView
{
   
   protected var propMessage:PropMessage;
   
   protected var txt:TextField;
   
   public function WinView(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.getMovieClip("win_panel");
      this.addChild(mainPanel);
      propMessage = this.createPropBodyMessage(449,291);
      this.addEventListener("click",onClick);
      txt = this.createTextField(389,201,177,32,"center",24,15979891,true,6304789);
      txt.filters = Unify.glowFilter();
   }
   
   public function start(param1:Object) : void
   {
      this.removePropBodyAll(propMessage);
      var _loc2_:PropBody = propMessage.propBodys[0];
      _loc2_.addPropByItemVo(new ItemVo(param1.items[0].id,0));
      _loc2_.propBgVisible = false;
      this.addPropBodyEvent(propMessage);
      txt.text = Unify.tip(311,FishingProxy.getFishConfig(param1.index).name);
      TimeFactory.getIns().createDownTime(this.name,6,onClose);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.onClose();
   }
   
   protected function onClose() : void
   {
      TimeFactory.getIns().removeTime(this.name);
      this.removeFromParent();
   }
}
