package modules.cloudLadder.view
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.cloudLadder.utils.CloudLadderConst;
   import modules.utils.Unify;
   
   public class CLCloud extends BasicView
   {
      
      private var items:Array = [];
      
      private var total:int;
      
      private var type:String;
      
      public function CLCloud(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         this.create();
      }
      
      protected function create() : void
      {
         var _loc9_:int = 0;
         var _loc5_:Item = null;
         var _loc8_:int = 0;
         var _loc3_:int = 1;
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("CloudLadder.xml");
         Unify.arraySortByParam(_loc4_,"id");
         _loc4_.shift();
         type = CloudLadderConst.GAME_TYPE;
         var _loc6_:Object = {
            "spring":{
               "min":100,
               "max":120,
               "w":30,
               "h":20,
               "ox":160,
               "oy":150
            },
            "summer":{
               "min":100,
               "max":140,
               "w":0,
               "h":25,
               "ox":160,
               "oy":150
            }
         };
         _loc6_ = _loc6_[type];
         var _loc7_:int = int(_loc6_.ox);
         var _loc11_:int = 590 - _loc6_.oy;
         var _loc2_:int = _loc6_.max + _loc7_;
         var _loc1_:int = _loc6_.min + _loc7_;
         var _loc10_:String = "cloud-" + type;
         total = CloudLadderProxy.helpVo.maxCount;
         _loc9_ = 0;
         while(_loc9_ < total)
         {
            _loc5_ = new Item(this.getMovieClip(_loc10_));
            _loc5_.setData(_loc4_[_loc9_]);
            _loc5_.y = _loc11_ + _loc9_ * (_loc5_.h - _loc6_.h) * -1;
            _loc5_.x = _loc7_ + _loc8_ * (_loc5_.w - _loc6_.w);
            this.addIcon(_loc5_);
            items.push(_loc5_);
            _loc8_ += _loc3_;
            if(_loc5_.x > _loc2_)
            {
               _loc3_ = -1;
            }
            else if(_loc5_.x < _loc1_)
            {
               _loc3_ = 1;
            }
            _loc9_++;
         }
      }
      
      private function addIcon(param1:Item) : void
      {
         if(param1.y > -100 && param1.y < 590)
         {
            if(param1.parent == null && param1.iconLoad == null)
            {
               if(param1.isEnd)
               {
                  param1.setEnd(getMovieClip("cloudEnd-" + type));
               }
               this.addChild(param1);
               param1.update();
            }
         }
      }
      
      public function moveY(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc3_:int = int(items.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = items[_loc4_];
            this.addIcon(_loc2_);
            _loc2_.y += param1;
            if(_loc2_.iconLoad)
            {
               if(_loc2_.y > 590)
               {
                  _loc2_.removeFromParent();
                  _loc2_.iconLoad.removeFromParent(true);
                  _loc2_.iconLoad = null;
               }
            }
            _loc4_++;
         }
      }
      
      public function getItemPoint(param1:int) : Point
      {
         param1 = param1 == total ? total - 1 : param1;
         var _loc2_:Item = items[param1];
         return getPoint(_loc2_);
      }
      
      public function getPoint(param1:Sprite) : Point
      {
         return new Point(param1.x + param1.width / 2,param1.y + param1.height / 2);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import models.vo.module.CloudLadderVo;
import modules.basic.BasicView;
import modules.cloudLadder.model.CloudLadderProxy;
import modules.utils.IconLoad;
import org.moon.event.MoonEvent;

class Item extends BasicView
{
   
   public var iconLoad:IconLoad;
   
   public var vo:CloudLadderVo;
   
   public var w:Number;
   
   public var h:Number;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.setMc(param1);
   }
   
   private function setMc(param1:MovieClip) : void
   {
      this.mainPanel = param1;
      this.w = param1.width;
      this.h = param1.height;
      this.addChild(mainPanel);
   }
   
   public function setData(param1:CloudLadderVo) : void
   {
      this.vo = param1;
   }
   
   public function update() : void
   {
      if(vo.icon != "-1" && iconLoad == null)
      {
         iconLoad = new IconLoad();
         iconLoad.newAddEventListener("complete",onComplete);
         iconLoad.load(iconLoad.getIconUrlByType("cloudLadder",vo.icon));
         this.addChild(iconLoad);
         iconLoad.x = w - 50 >> 1;
         iconLoad.y = h - 66 >> 1;
      }
   }
   
   public function get isEnd() : Boolean
   {
      return vo.id == CloudLadderProxy.helpVo.maxCount;
   }
   
   public function setEnd(param1:MovieClip) : void
   {
      if(isEnd)
      {
         this.removeChild(mainPanel);
         this.setMc(param1);
      }
   }
   
   private function onComplete(param1:MoonEvent) : void
   {
   }
}
