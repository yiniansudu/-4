package modules.tenWater
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TenWaterVo;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   
   public class TenWaterModule extends ModuleBasic
   {
      
      private var canvas:Sprite;
      
      private var bullets:Vector.<Bullet> = new Vector.<Bullet>();
      
      private var waters:Vector.<Water> = new Vector.<Water>();
      
      private var edge:Rectangle = new Rectangle(0,0,516,516);
      
      private var wWidth:int;
      
      private var maskSprite:Sprite;
      
      private var level:int = 0;
      
      private const TOTALNUM:int = 10;
      
      private var waterNum:int = 10 - 1;
      
      private var calc:int = 0;
      
      private var hasWater:Boolean;
      
      private var loopNum:int = 0;
      
      private var canCalc:Boolean;
      
      private var startCheck:Boolean;
      
      private var levelText:TextField;
      
      private var waterText:TextField;
      
      private var smMc:MovieClip;
      
      public function TenWaterModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "tenWater";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         waterText = CreateComponent.createTextField(810,185,72,60,"center",48);
         levelText = CreateComponent.createTextField(821,366,51,50,"center",40);
         mainContent.addChild(levelText);
         mainContent.addChild(waterText);
         maskSprite = CreateComponent.createRect(940 - 30,590);
         smMc = getMovieClip("mc_sm");
         this.addChild(smMc);
         smMc.btn_start.addEventListener("click",onStart);
         levelText.text = "1";
         waterText.text = "10";
         mainContent.waterMc.gotoAndStop(30);
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         smMc.btn_start.removeEventListener("click",onStart);
         this.removeChild(smMc);
         smMc = null;
         updateLevel();
      }
      
      private function updateLevel() : void
      {
         level = level + 1;
         if(level > ItemVoManager.getIns().tenWaterVos.length)
         {
            startFight(true);
            return;
         }
         levelText.text = "" + level;
         initWorld();
         waterNum = waterNum + 1;
         updateWater();
         if(level > 1)
         {
            CreateComponent.createAutoWarnBar("第" + level + "关");
         }
      }
      
      private function updateWater() : void
      {
         var _loc1_:int = int(mainContent.waterMc.totalFrames);
         mainContent.waterMc.gotoAndStop(Math.ceil(waterNum / 10 * _loc1_));
         if(waterNum > 0)
         {
            hasWater = true;
         }
         else
         {
            hasWater = false;
            this.addChild(maskSprite);
            waterNum = 0;
         }
         waterText.text = "" + waterNum;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function initWorld() : void
      {
         var _loc2_:Water = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 6;
         canvas = mainContent.container;
         var _loc3_:int = 86;
         wWidth = _loc3_ / 2;
         var _loc7_:TenWaterVo = ItemVoManager.getIns().getTenWaterVoById(level);
         var _loc1_:Array = _loc7_.getData();
         _loc6_ = 0;
         while(_loc6_ < 36)
         {
            _loc5_ = int(_loc1_[_loc6_].water);
            if(_loc5_ > 0)
            {
               _loc2_ = new Water();
               _loc2_.number = _loc5_;
               _loc2_.x = wWidth + Math.floor(_loc6_ / _loc4_) * _loc3_;
               _loc2_.y = wWidth + Math.floor(_loc6_ % _loc4_) * _loc3_;
               _loc2_.newAddEventListener("BOMB",onBomb);
               _loc2_.newAddEventListener("ADD_WATER",onBomb);
               _loc2_.newAddEventListener("HAS_BOMB",onBomb);
               waters.push(_loc2_);
               canvas.addChild(_loc2_);
            }
            _loc6_++;
         }
         this.addEventListener("enterFrame",onLoop);
      }
      
      private function onBomb(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Bullet = null;
         var _loc2_:Water = param1.currentTarget as Water;
         if(param1.type == "ADD_WATER")
         {
            waterNum = waterNum - 1;
            updateWater();
            calc = 0;
            if(_loc2_.number == 5)
            {
               canCalc = true;
            }
            else
            {
               canCalc = false;
            }
            return;
         }
         if(param1.type == "HAS_BOMB")
         {
            startCheck = false;
            return;
         }
         this.addChild(maskSprite);
         var _loc6_:int = int(_loc2_.x);
         var _loc4_:int = int(_loc2_.y);
         waters.splice(waters.indexOf(_loc2_),1);
         _loc2_.removeFromParent(true);
         _loc2_ = null;
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc3_ = new Bullet();
            canvas.addChild(_loc3_);
            _loc3_.x = _loc6_;
            _loc3_.y = _loc4_;
            _loc3_.setSpeed(_loc5_);
            _loc3_.newAddEventListener("REMOVE",onBullet);
            bullets.push(_loc3_);
            _loc5_++;
         }
         if(waterNum == 0)
         {
            startCheck = true;
         }
         if(canCalc)
         {
            calc = calc + 1;
            if(calc % 3 == 0)
            {
               waterNum = waterNum + 1;
               updateWater();
            }
         }
      }
      
      private function onBullet(param1:MoonEvent) : void
      {
         var _loc2_:Bullet = param1.currentTarget as Bullet;
         _loc2_.removeFromParent(true);
         _loc2_ = null;
      }
      
      protected function onLoop(param1:Event) : void
      {
         var _loc7_:int = 0;
         var _loc6_:Bullet = null;
         var _loc5_:int = 0;
         var _loc2_:Water = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc7_ = 0;
         while(_loc7_ < bullets.length)
         {
            _loc6_ = bullets[_loc7_];
            _loc6_.update();
            _loc5_ = 0;
            while(_loc5_ < waters.length)
            {
               _loc2_ = waters[_loc5_];
               _loc3_ = _loc2_.x - _loc6_.x;
               _loc4_ = _loc2_.y - _loc6_.y;
               if(Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_) < 10)
               {
                  _loc2_.addNumber();
                  bullets.splice(_loc7_,1);
                  _loc7_--;
                  _loc6_.removeFromParent(true);
                  _loc6_ = null;
                  break;
               }
               _loc5_++;
            }
            if(_loc6_)
            {
               if(_loc6_.x < edge.x || _loc6_.x > edge.width || _loc6_.y < edge.y || _loc6_.y > edge.height)
               {
                  _loc6_.playBomb();
                  bullets.splice(_loc7_,1);
                  _loc7_--;
               }
            }
            if(bullets.length == 0)
            {
               if(this.contains(maskSprite))
               {
                  this.removeChild(maskSprite);
               }
            }
            _loc7_++;
         }
         if(bullets.length == 0)
         {
            if(waters.length == 0)
            {
               this.removeEventListener("enterFrame",onLoop);
               updateLevel();
            }
            if(waterNum == 0)
            {
               loopNum = loopNum + 1;
               if(loopNum == 50)
               {
                  loopNum = 0;
                  if(!hasWater || startCheck)
                  {
                     gameOver();
                  }
               }
            }
         }
      }
      
      private function gameOver() : void
      {
         this.addChild(maskSprite);
         this.removeEventListener("enterFrame",onLoop);
         startFight(false);
      }
      
      private function startFight(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1 == true)
         {
            if(waterNum >= 10)
            {
               _loc2_ = 1;
               CreateComponent.createAutoWarnBar("封印解除成功，召唤简单难度巨水灵");
            }
            else if(waterNum >= 5 && waterNum <= 9)
            {
               _loc2_ = 2;
               CreateComponent.createAutoWarnBar("封印解除成功，召唤普通难度巨水灵");
            }
            else if(waterNum >= 0 && waterNum <= 4)
            {
               _loc2_ = 3;
               CreateComponent.createAutoWarnBar("封印解除成功，召唤困难难度巨水灵");
            }
         }
         else
         {
            _loc2_ = 4;
            CreateComponent.createAutoWarnBar("封印解除失败，召唤噩梦难度巨水灵");
         }
         this.backFunction(_loc2_);
      }
      
      override public function destroy() : void
      {
         this.removeEventListener("enterFrame",onLoop);
         super.destroy();
      }
   }
}

import flash.display.MovieClip;
import flash.events.Event;
import flash.events.MouseEvent;
import modules.basic.BasicView;

class Water extends BasicView
{
   
   public static const BOMB:String = "BOMB";
   
   public static const ADD_WATER:String = "ADD_WATER";
   
   public static const HAS_BOMB:String = "HAS_BOMB";
   
   private var _number:int;
   
   private var sprite:MovieClip;
   
   private var isShake:Boolean = false;
   
   private var shakeNum:int = 0;
   
   private var sign:int = -1;
   
   public function Water()
   {
      super();
      this.moduleName = "tenWater";
      this.addEventListener("click",onClick);
      this.addEventListener("mouseOver",onMouseOver);
      this.addEventListener("enterFrame",onEnterFrame);
      this.buttonMode = true;
      this.useHandCursor = true;
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      addNumber();
      this.newDispatchEvent("ADD_WATER");
   }
   
   private function onMouseOver(param1:MouseEvent) : void
   {
      isShake = true;
      shakeNum = 0;
   }
   
   private function onEnterFrame(param1:Event) : void
   {
      if(isShake)
      {
         sprite.scaleX += sign * 0.03;
         sprite.scaleY += sign * 0.03;
         if(sprite.scaleX < 0.9)
         {
            shakeNum = Number(shakeNum) + 1;
            sign = 1;
         }
         else if(sprite.scaleX > 1)
         {
            shakeNum = Number(shakeNum) + 1;
            sign = -1;
         }
         if(shakeNum == 4)
         {
            sprite.scaleX = 1;
            sprite.scaleY = 1;
            isShake = false;
         }
      }
   }
   
   private function removeWater() : void
   {
      if(sprite && this.contains(sprite))
      {
         this.removeChild(sprite);
         sprite = null;
      }
   }
   
   private function addWater() : void
   {
      sprite = getMovieClip("water");
      switch(int(number) - 1)
      {
         case 0:
            sprite.gotoAndStop(1);
            break;
         case 1:
            sprite.gotoAndStop(10);
            break;
         case 2:
            sprite.gotoAndStop(20);
            break;
         case 3:
            sprite.gotoAndStop(30);
      }
      if(sprite)
      {
         sprite.alpha = 1;
         this.addChildAt(sprite,0);
         sprite.addFrameScript(sprite.totalFrames - 1,stopHandler);
      }
   }
   
   private function stopHandler() : void
   {
      if(sprite)
      {
         sprite.stop();
         this.newDispatchEvent("BOMB");
         removeWater();
      }
   }
   
   public function addNumber() : void
   {
      _number = Number(_number) + 1;
      isShake = true;
      shakeNum = 0;
      sprite.play();
      if(_number == 5)
      {
         this.newDispatchEvent("HAS_BOMB");
      }
   }
   
   public function get number() : int
   {
      return _number;
   }
   
   public function set number(param1:int) : void
   {
      _number = param1;
      removeWater();
      addWater();
   }
   
   override public function dispose() : void
   {
      removeWater();
      this.removeEventListener("click",onClick);
      this.removeEventListener("mouseOver",onMouseOver);
      this.removeEventListener("enterFrame",onEnterFrame);
      super.dispose();
   }
}

class Bullet extends BasicView
{
   
   public static const REMOVE:String = "REMOVE";
   
   private var v:int = 8;
   
   private var mc:MovieClip;
   
   public var vx:int;
   
   public var vy:int;
   
   public function Bullet()
   {
      super();
      this.moduleName = "tenWater";
      mc = getMovieClip("min_water");
      this.addChild(mc);
   }
   
   public function setSpeed(param1:int) : void
   {
      if(param1 == 0)
      {
         vx = v;
         this.rotation = 90;
         this.x += 35;
      }
      else if(param1 == 1)
      {
         vx = -1 * v;
         this.x += -35;
         this.rotation = -90;
      }
      else if(param1 == 2)
      {
         vy = v;
         this.rotation = 180;
         this.y += 35;
      }
      else if(param1 == 3)
      {
         vy = -1 * v;
         this.y += -35;
      }
   }
   
   public function update() : void
   {
      this.x += vx;
      this.y += vy;
   }
   
   public function playBomb() : void
   {
      mc.gotoAndPlay(2);
      mc.addFrameScript(mc.totalFrames - 1,stopHandler);
   }
   
   private function stopHandler() : void
   {
      mc.stop();
      this.newDispatchEvent("REMOVE");
   }
}
