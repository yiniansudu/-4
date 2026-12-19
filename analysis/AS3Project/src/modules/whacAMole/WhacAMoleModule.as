package modules.whacAMole
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.ui.Mouse;
   import flash.utils.Timer;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   
   public class WhacAMoleModule extends ModuleBasic
   {
      
      private var devLocal_help:MovieClip;
      
      private var moleItems:Vector.<MoleItem>;
      
      private var removeTime:int;
      
      private var score:int;
      
      private var scoreTxt:TextField;
      
      private var time:int = 61;
      
      private var timeTxt:TextField;
      
      private var timer:Timer;
      
      private var fan:MovieClip;
      
      public function WhacAMoleModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MoleItem = null;
         var _loc1_:MovieClip = null;
         this.moduleName = "whacAMole";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         scoreTxt = CreateComponent.createTextField(798,219,104,48,"center",40);
         this.addChild(scoreTxt);
         timeTxt = CreateComponent.createTextField(795,365,104,37,"center",30);
         this.addChild(timeTxt);
         moleItems = new Vector.<MoleItem>();
         _loc3_ = 0;
         while(_loc3_ < 36)
         {
            _loc2_ = new MoleItem();
            _loc1_ = getMovieClip("mole");
            mainContent.addChild(_loc1_);
            _loc1_.x = 186 + int(_loc3_ % 6) * _loc1_.width;
            _loc1_.y = 28 + int(_loc3_ / 6) * _loc1_.height;
            _loc1_.clickNum = 0;
            _loc2_.setMc(_loc1_);
            _loc2_.mole.addEventListener("click",onClick);
            moleItems.push(_loc2_);
            _loc3_++;
         }
         updateScore();
         updateTime();
         devLocal_help = getMovieClip("mc_sm");
         this.addChild(devLocal_help);
         devLocal_help.btn_start.addEventListener("click",startGame);
         fan = getMovieClip("fan");
         this.addChild(fan);
         fan.smoke.visible = false;
         fan.mouseChildren = false;
         fan.mouseEnabled = false;
         fan.visible = false;
         fan.startDrag(true);
      }
      
      private function startGame(param1:MouseEvent) : void
      {
         this.removeChild(devLocal_help);
         devLocal_help.btn_start.removeEventListener("click",startGame);
         updateScore();
         startFire();
         timer = new Timer(1000);
         timer.addEventListener("timer",updateTime);
         timer.start();
         fan.visible = true;
         Mouse.hide();
      }
      
      private function startFire() : void
      {
         var _loc1_:int = Math.floor(Math.random() * moleItems.length);
         var _loc3_:int = Math.ceil(Math.random() * 3);
         var _loc2_:MoleItem = moleItems[_loc1_];
         if(_loc2_.mole.currentFrame == 1)
         {
            _loc2_.start(_loc3_);
            removeTime = setTimeout(startFire,700);
         }
         else
         {
            startFire();
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         fan.gotoAndPlay(2);
         fan.smoke.visible = false;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.data)
         {
            _loc2_.clickNum++;
            if(_loc2_.clickNum == _loc2_.data.hit)
            {
               fan.smoke.visible = true;
               fan.smoke.gotoAndPlay(2);
               score += _loc2_.data.score;
               _loc2_.clickNum = 0;
               _loc2_.parentData.outfire();
            }
         }
         updateScore();
      }
      
      private function updateScore() : void
      {
         scoreTxt.text = "" + score;
      }
      
      private function updateTime(param1:TimerEvent = null) : void
      {
         var _loc2_:int = 0;
         if(param1 != null)
         {
            Mouse.hide();
         }
         time = time - 1;
         timeTxt.text = "" + time;
         if(time == 0)
         {
            timer.removeEventListener("timer",updateTime);
            Mouse.show();
            removeItem();
            fan.visible = false;
            clearTimeout(removeTime);
            _loc2_ = 1;
            if(score >= MoleItem.SCORES[0])
            {
               _loc2_ = 1;
               CreateComponent.createAutoWarnBar("封印解除成功，召唤简单难度巨火灵");
            }
            else if(score >= MoleItem.SCORES[1] && score <= MoleItem.SCORES[0])
            {
               _loc2_ = 2;
               CreateComponent.createAutoWarnBar("封印解除成功，召唤普通难度巨火灵");
            }
            else if(score >= MoleItem.SCORES[2] && score <= MoleItem.SCORES[1])
            {
               _loc2_ = 3;
               CreateComponent.createAutoWarnBar("封印解除成功，召唤困难难度巨火灵");
            }
            else
            {
               _loc2_ = 4;
               CreateComponent.createAutoWarnBar("封印解除失败，召唤噩梦难度巨火灵");
            }
            this.backFunction(_loc2_);
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function removeItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MoleItem = null;
         if(moleItems)
         {
            _loc2_ = 0;
            while(_loc2_ < moleItems.length)
            {
               _loc1_ = moleItems[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            moleItems.length = 0;
            moleItems = null;
         }
      }
      
      override public function destroy() : void
      {
         Mouse.show();
         timer.stop();
         timer.removeEventListener("timer",updateTime);
         timer = null;
         clearTimeout(removeTime);
         super.destroy();
      }
   }
}

import flash.display.FrameLabel;
import flash.display.MovieClip;
import flash.utils.clearTimeout;
import flash.utils.setTimeout;
import modules.basic.BasicView;

class MoleItem extends BasicView
{
   
   public static const SCORES:Array = [200,140,90,50];
   
   private var mc:MovieClip;
   
   private var removeTime:int;
   
   private const minFire:Object = {
      "hit":1,
      "score":1,
      "time":2000
   };
   
   private const maxFire:Object = {
      "hit":3,
      "score":5,
      "time":2000
   };
   
   private const blueFire:Object = {
      "hit":1,
      "score":2,
      "time":500
   };
   
   public function MoleItem()
   {
      super();
   }
   
   public function setMc(param1:MovieClip) : void
   {
      var _loc3_:int = 0;
      var _loc2_:FrameLabel = null;
      this.mc = param1;
      param1.gotoAndStop(1);
      param1.parentData = this;
      _loc3_ = 0;
      while(_loc3_ < param1.currentLabels.length)
      {
         _loc2_ = param1.currentLabels[_loc3_];
         if(_loc2_.name.substr(0,1) == "e")
         {
            param1.addFrameScript(_loc2_.frame - 1,stopHandler);
         }
         if(_loc2_.name.substr(0,1) == "t")
         {
            param1.addFrameScript(_loc2_.frame - 1,initMc);
         }
         _loc3_++;
      }
   }
   
   private function stopHandler() : void
   {
      mc.stop();
      removeTime = setTimeout((function():*
      {
         var delay:Function;
         return delay = function():void
         {
            mc.play();
         };
      })(),mc.data.time);
   }
   
   public function outfire() : void
   {
      initMc();
      clearTimeout(removeTime);
      mc.data = null;
   }
   
   public function initMc() : void
   {
      mc.gotoAndStop(1);
   }
   
   public function start(param1:int) : void
   {
      if(param1 == 1)
      {
         mc.data = minFire;
      }
      else if(param1 == 2)
      {
         mc.data = maxFire;
      }
      else if(param1 == 3)
      {
         mc.data = blueFire;
      }
      mc.gotoAndPlay("s" + param1);
   }
   
   public function get mole() : MovieClip
   {
      return mc;
   }
   
   override public function dispose() : void
   {
      clearTimeout(removeTime);
      super.dispose();
   }
}
