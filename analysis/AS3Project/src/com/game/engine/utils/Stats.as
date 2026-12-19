package com.game.engine.utils
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getTimer;
   import utils.Physics;
   
   public class Stats extends Sprite
   {
      
      private var graph:BitmapData;
      
      private var format:TextFormat;
      
      private var fpsText:TextField;
      
      private var msText:TextField;
      
      private var memText:TextField;
      
      private var fs:Number = 0;
      
      private var fps:Number = 0;
      
      private var timer:Number = 0;
      
      private var ms:Number = 0;
      
      private var msPrev:Number = 0;
      
      private var mem:Number = 0;
      
      public function Stats()
      {
         super();
         graph = new BitmapData(60,50,false,819);
         var _loc1_:Bitmap = new Bitmap(graph);
         _loc1_.y = 35;
         addChild(_loc1_);
         format = new TextFormat("_sans",9);
         graphics.beginFill(819);
         graphics.drawRect(0,0,60,50);
         graphics.endFill();
         fpsText = new TextField();
         fpsText.width = 60;
         fpsText.selectable = false;
         fpsText.textColor = 16776960;
         fpsText.text = "FPS: ";
         fpsText.setTextFormat(format);
         addChild(fpsText);
         msText = new TextField();
         msText.width = 60;
         msText.y = 10;
         msText.selectable = false;
         msText.textColor = 65280;
         msText.text = "MS: ";
         msText.setTextFormat(format);
         addChild(msText);
         memText = new TextField();
         memText.width = 60;
         memText.y = 20;
         memText.selectable = false;
         memText.textColor = 65535;
         memText.text = "MEM: ";
         memText.setTextFormat(format);
         addChild(memText);
         addEventListener("click",mouseHandler);
         addEventListener("enterFrame",update);
         this.alpha = 1;
      }
      
      private function mouseHandler(param1:MouseEvent) : void
      {
         if(this.alpha == 1)
         {
            this.alpha = 0;
            if(Physics.Ins)
            {
               Physics.Ins.removeDebug();
            }
         }
         else if(this.alpha == 0)
         {
            this.alpha = 1;
            if(Physics.Ins)
            {
               Physics.Ins.createDebug();
            }
         }
      }
      
      private function update(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         timer = getTimer();
         fs = fs + 1;
         if(timer - 1000 > msPrev)
         {
            msPrev = timer;
            _loc2_ = Math.min(50,50 / stage.frameRate * fs);
            fps = Math.min(stage.frameRate,fs);
            mem = Number((System.totalMemory / 1048576).toFixed(3));
            _loc3_ = Math.min(50,Math.sqrt(Math.sqrt(mem * 5000))) - 2;
            graph.scroll(1,0);
            graph.fillRect(new Rectangle(0,0,1,graph.height),819);
            graph.setPixel(0,graph.height - _loc2_,16776960);
            graph.setPixel(0,graph.height - ((timer - ms) * 0.5 << 0),65280);
            graph.setPixel(0,graph.height - _loc3_,65535);
            fpsText.text = "FPS: " + fps + " / " + stage.frameRate;
            fpsText.setTextFormat(format);
            memText.text = "MEM: " + mem;
            memText.setTextFormat(format);
            fs = 0;
            msText.text = "MS: " + Number((System.privateMemory / 1048576).toFixed(3));
            msText.setTextFormat(format);
         }
         ms = timer;
      }
   }
}

