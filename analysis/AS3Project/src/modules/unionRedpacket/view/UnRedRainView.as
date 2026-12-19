package modules.unionRedpacket.view
{
   import models.GameData;
   import modules.basic.BasicView;
   import modules.unionRedpacket.model.UnRedModelManager;
   import org.moon.event.MoonEvent;
   
   public class UnRedRainView extends BasicView
   {
      
      private var rainItems:Vector.<RainItem> = new Vector.<RainItem>();
      
      public function UnRedRainView()
      {
         super();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:RainItem = param1.currentTarget as RainItem;
         this.newDispatchEvent("scene.playerThirdHandler.getGemByRedPacket",{"redIndex":_loc2_.data.curIndex});
      }
      
      public function updateRain(param1:Object = null, param2:String = null) : void
      {
         var _loc7_:Array = null;
         var _loc3_:Number = NaN;
         var _loc8_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:Boolean = false;
         var _loc5_:RainItem = null;
         if(param1 == null)
         {
            _loc7_ = UnRedModelManager.getIns().redPacketList;
            _loc3_ = GameData.uid;
            removeAllRain();
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               _loc6_ = _loc7_[_loc8_];
               _loc4_ = _loc6_.participationList[_loc3_] != null;
               if(_loc6_.gem > 0 && _loc4_ == false)
               {
                  _loc5_ = new RainItem();
                  _loc5_.data = _loc6_;
                  _loc5_.buttonMode = true;
                  _loc5_.newAddEventListener("change",onClick);
                  this.addChild(_loc5_);
                  rainItems.push(_loc5_);
               }
               _loc8_++;
            }
         }
         else if(param2 == "true")
         {
            _loc5_ = new RainItem();
            _loc5_.data = param1;
            _loc5_.buttonMode = true;
            _loc5_.newAddEventListener("change",onClick);
            this.addChild(_loc5_);
            rainItems.push(_loc5_);
         }
         else
         {
            _loc8_ = 0;
            while(_loc8_ < rainItems.length)
            {
               _loc5_ = rainItems[_loc8_];
               if(_loc5_.data.curIndex == param1.curIndex)
               {
                  _loc5_.data = param1;
               }
               _loc8_++;
            }
         }
      }
      
      public function removeOneRain(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RainItem = null;
         _loc3_ = 0;
         while(_loc3_ < rainItems.length)
         {
            _loc2_ = rainItems[_loc3_];
            if(_loc2_.data.curIndex == param1.curIndex)
            {
               _loc2_.removeFromParent(true);
               _loc2_ = null;
               rainItems.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      private function removeAllRain() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RainItem = null;
         _loc2_ = 0;
         while(_loc2_ < rainItems.length)
         {
            _loc1_ = rainItems[_loc2_];
            _loc1_.newRemoveEventListener("change",onClick);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         rainItems.length = 0;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.FrameLabel;
import flash.display.MovieClip;
import flash.events.Event;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.CreateComponent;

class RainItem extends BasicView
{
   
   private var nameTxt:TextField;
   
   private var speed:Number = 0;
   
   private var _data:Object;
   
   public function RainItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc3_:int = 0;
      var _loc2_:FrameLabel = null;
      this.moduleName = "toolTop";
      mainPanel = getMovieClip("red_rain");
      nameTxt = CreateComponent.createTextField(0,95,81,19,"center",14);
      nameTxt.text = "小新的红包" + int(Math.random() * 100);
      this.addChild(mainPanel);
      this.addChild(nameTxt);
      setSeat();
      speed = Math.random() * 2 + 1;
      this.addEventListener("enterFrame",onLoop);
      var _loc1_:MovieClip = mainPanel.mc;
      _loc1_.addEventListener("click",onClick);
      _loc3_ = 0;
      while(_loc3_ < _loc1_.currentLabels.length)
      {
         _loc2_ = _loc1_.currentLabels[_loc3_];
         if(_loc2_.name.substr(0,1) == "e")
         {
            _loc1_.addFrameScript(_loc2_.frame - 1,stopHandler);
         }
         _loc3_++;
      }
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.removeEventListener("enterFrame",onLoop);
      if(data.participationNum != data.sendNum)
      {
         mainPanel.mc.gotoAndPlay("s1");
      }
      else
      {
         mainPanel.mc.gotoAndPlay("s2");
      }
   }
   
   private function stopHandler() : void
   {
      mainPanel.mc.stop();
      this.newDispatchEvent("change");
   }
   
   private function setSeat() : void
   {
      this.x = (940 - mainPanel.width) * Math.random();
      this.y = 0 - (this.height * Math.random() * 0.5 + this.height);
      trace(this.x,this.y);
   }
   
   protected function onLoop(param1:Event) : void
   {
      this.y += speed;
      if(this.y > 590 + 40)
      {
         setSeat();
         if(data.gem == 0)
         {
            this.visible = false;
         }
      }
   }
   
   public function get data() : Object
   {
      return _data;
   }
   
   public function set data(param1:Object) : void
   {
      _data = param1;
      var _loc2_:String = data.name;
      if(_loc2_.length > 4)
      {
         _loc2_ = _loc2_.substr(0,4);
      }
      _loc2_ += "的红包";
      nameTxt.text = _loc2_;
   }
   
   override public function dispose() : void
   {
      this.removeEventListener("enterFrame",onLoop);
      _data = null;
   }
}
