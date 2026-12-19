package modules.utils
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import org.moon.TipsManager;
   import org.moon.basic.BasicUI;
   
   public class TipEvent
   {
      
      private static var count:int = 0;
      
      private var mainPanel:DisplayObjectContainer;
      
      private var data:Object = {};
      
      public function TipEvent(param1:DisplayObjectContainer)
      {
         super();
         this.mainPanel = param1;
      }
      
      public static function get tipName() : String
      {
         return "tip" + count++;
      }
      
      public static function getRect(param1:DisplayObject, param2:Boolean = false) : Rectangle
      {
         var _loc3_:Rectangle = new Rectangle(param1.x,param1.y,param1.width,param1.height);
         if(param2)
         {
            _loc3_.x -= _loc3_.width >> 1;
            _loc3_.y -= _loc3_.height >> 1;
         }
         return _loc3_;
      }
      
      public function addDisplayEvent(param1:String, param2:int = 0, param3:String = "") : void
      {
         if(!data[param1])
         {
            if(param2 > 0)
            {
               param3 = this.getTipsById(param2);
            }
            else if(param3 != "")
            {
               param3 = TipsManager.white(param3);
            }
            data[param1] = {
               "display":mainPanel.getChildByName(param1),
               "tip":param3
            };
            if(param3 != "")
            {
               addEvent(param1);
            }
         }
      }
      
      public function addRectEvent(param1:String, param2:Rectangle, param3:int = 0, param4:String = "", param5:Number = 0) : void
      {
         var _loc6_:Sprite = null;
         param1 ||= tipName;
         if(!data[param1])
         {
            if(param3 > 0)
            {
               param4 = this.getTipsById(param3);
            }
            else if(param4 != "")
            {
               param4 = TipsManager.white(param4);
            }
            _loc6_ = BasicUI.getRect(param2.width,param2.height,0,0,0,param5);
            _loc6_.x = param2.x;
            _loc6_.y = param2.y;
            _loc6_.name = param1;
            mainPanel.addChild(_loc6_);
            data[param1] = {
               "display":_loc6_,
               "tip":param4
            };
            if(param4 != "")
            {
               addEvent(param1);
            }
         }
      }
      
      public function addRectEventToStage(param1:String, param2:Rectangle, param3:int = 0, param4:String = "") : void
      {
         var _loc5_:Sprite = null;
         param1 ||= tipName;
         if(!data[param1])
         {
            if(param3 > 0)
            {
               param4 = this.getTipsById(param3);
            }
            else if(param4 != "")
            {
               param4 = TipsManager.white(param4);
            }
            _loc5_ = TipsManager.getIns().getshowSimple(param4);
            data[param1] = {
               "rect":param2,
               "tipView":_loc5_,
               "tip":param4
            };
            if(param4 != "")
            {
               addEvent(param1);
            }
         }
      }
      
      public function removeEvent(param1:String) : void
      {
         var _loc3_:DisplayObject = null;
         var _loc2_:Object = data[param1];
         if(_loc2_)
         {
            _loc3_ = _loc2_.display;
            if(_loc3_)
            {
               _loc3_.removeEventListener("mouseOver",onOver);
            }
            if(_loc2_["callBack"])
            {
               _loc3_.removeEventListener("click",onClick);
            }
            delete data[param1];
         }
      }
      
      public function addClickEvent(param1:String, param2:Function, param3:int = 1) : void
      {
         var _loc4_:DisplayObject = null;
         if(data[param1])
         {
            _loc4_ = data[param1].display;
            if(_loc4_)
            {
               if(_loc4_ is Sprite)
               {
                  Sprite(_loc4_).buttonMode = true;
               }
               else if(_loc4_ is TextField)
               {
                  TextField(_loc4_).mouseEnabled = true;
               }
               data[param1]["callBack"] = param2;
               data[param1]["clickNum"] = param3;
               data[param1]["clickCurr"] = 0;
               _loc4_.addEventListener("click",onClick);
            }
         }
      }
      
      public function updateTip(param1:String, param2:String = "", param3:int = 0) : void
      {
         var _loc5_:Object = null;
         var _loc4_:Sprite = null;
         if(data[param1])
         {
            if(param3 > 0)
            {
               param2 = this.getTipsById(param3);
            }
            else if(param2 != "")
            {
               param2 = TipsManager.white(param2);
            }
            _loc5_ = data[param1];
            _loc5_.tip = param2;
            this.removeTipView(_loc5_);
            if(_loc5_.hasOwnProperty("rect"))
            {
               _loc4_ = TipsManager.getIns().getshowSimple(param2);
               _loc5_["tipView"] = _loc4_;
            }
         }
      }
      
      private function getTipsById(param1:int) : String
      {
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(param1);
         return TipsManager.white(_loc2_);
      }
      
      private function removeTipView(param1:Object) : void
      {
         if(param1.hasOwnProperty("tipView"))
         {
            delete param1.tipView;
         }
      }
      
      public function updateTipView(param1:String, param2:Sprite) : void
      {
         var _loc3_:Object = null;
         if(data[param1])
         {
            _loc3_ = data[param1];
            _loc3_["tipView"] = param2;
         }
      }
      
      private function addEvent(param1:String) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:Object = data[param1];
         if(_loc3_.hasOwnProperty("display"))
         {
            _loc2_ = _loc3_.display;
            if(_loc2_)
            {
               if(_loc2_ is TextField)
               {
                  TextField(_loc2_).mouseEnabled = true;
               }
               else if(_loc2_ is SimpleButton)
               {
                  SimpleButton(_loc2_).mouseEnabled = true;
               }
               else
               {
                  Sprite(_loc2_).mouseEnabled = true;
               }
               _loc2_.addEventListener("mouseOver",onOver);
            }
         }
         else if(_loc3_.hasOwnProperty("rect"))
         {
            mainPanel.removeEventListener("mouseMove",onMove);
            mainPanel.addEventListener("mouseMove",onMove);
         }
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         var _loc3_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc2_:Object = data[_loc3_.name];
         if(_loc2_.hasOwnProperty("tipView"))
         {
            TipsManager.getIns().showSimpleCustom(_loc2_.tipView,_loc3_);
         }
         else
         {
            TipsManager.getIns().showSimple(_loc2_.tip,_loc3_);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc2_:Object = data[_loc3_.name];
         if(_loc2_.hasOwnProperty("callBack"))
         {
            _loc2_["clickCurr"]++;
            if(_loc2_["clickCurr"] == _loc2_["clickNum"])
            {
               _loc2_["clickCurr"] = 0;
               _loc2_.callBack();
            }
         }
      }
      
      private function onMove(param1:MouseEvent) : void
      {
         var _loc4_:Object = null;
         var _loc5_:Rectangle = null;
         var _loc2_:Sprite = null;
         if(mainPanel.parent)
         {
            for(var _loc3_:String in data)
            {
               _loc4_ = data[_loc3_];
               _loc5_ = _loc4_.rect;
               _loc2_ = _loc4_.tipView;
               if(_loc5_.containsPoint(new Point(mainPanel.mouseX,mainPanel.mouseY)))
               {
                  mainPanel.addChild(_loc2_);
                  _loc2_.x = mainPanel.mouseX + 15;
                  _loc2_.y = mainPanel.mouseY + 15;
                  if(_loc2_.x + _loc2_.width > 940)
                  {
                     _loc2_.x = mainPanel.mouseX - _loc2_.width - 5;
                  }
                  if(_loc2_.y + _loc2_.height > 590)
                  {
                     _loc2_.y = mainPanel.mouseY - _loc2_.height;
                  }
               }
               else if(mainPanel.contains(_loc2_))
               {
                  mainPanel.removeChild(_loc2_);
               }
            }
         }
      }
      
      public function removeAll() : void
      {
         while(Unify.objLength(data) > 0)
         {
            for(var _loc1_:String in data)
            {
               this.removeEvent(_loc1_);
            }
         }
      }
      
      public function dispose() : void
      {
         if(mainPanel)
         {
            mainPanel.removeEventListener("mouseMove",onMove);
         }
         this.removeAll();
         data = null;
         TipsManager.getIns().removeTips();
      }
   }
}

