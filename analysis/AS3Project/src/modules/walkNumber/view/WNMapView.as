package modules.walkNumber.view
{
   import com.greensock.TweenMax;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.vo.module.GridEventsVo;
   import modules.basic.BasicView;
   import modules.walkNumber.model.WalkNumberManager;
   
   public class WNMapView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var grid:Sprite;
      
      protected var role:Role;
      
      protected var data:Object;
      
      protected var paramData:Object;
      
      protected var currStep:int = 1;
      
      protected var endStep:int = 1;
      
      protected var maxStep:int = 100;
      
      protected var currVo:Object;
      
      private var innerStage:Object;
      
      private var cwidth:int = 492;
      
      private var cheight:int = 350;
      
      private var mapWidth:int = 492;
      
      private var mapHeight:int = 490;
      
      private var sign:int = 1;
      
      public function WNMapView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.initStage();
         grid = new Sprite();
         this.addChild(grid);
      }
      
      private function initStage() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         innerStage = {
            "left":_loc2_,
            "top":_loc1_,
            "right":cwidth - _loc2_,
            "bottom":cheight - _loc1_
         };
      }
      
      public function updateMap() : void
      {
         var _loc1_:Object = WalkNumberManager.getIns().getMap();
         this.createMap(_loc1_);
      }
      
      public function createMap(param1:*) : void
      {
         var _loc5_:Object = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         grid.removeChildren();
         this.data = param1;
         this.currStep = this.endStep = WalkNumberManager.getIns().getCurrId();
         this.maxStep = WalkNumberManager.getIns().mapIsMaxStep();
         for(var _loc6_:String in param1)
         {
            _loc5_ = param1[_loc6_];
            _loc4_ = int(getPos(_loc5_)[0]);
            _loc3_ = int(getPos(_loc5_)[1]);
            _loc2_ = new Item(this.moduleName);
            grid.addChild(_loc2_);
            items.push(_loc2_);
            _loc2_.x = _loc2_.width * _loc4_;
            _loc2_.y = _loc2_.height * _loc3_;
            if(_loc5_.offset)
            {
               _loc2_.x += _loc5_.offset;
            }
            _loc2_.update(_loc5_);
         }
         if(!role)
         {
            role = new Role(this.moduleName);
            this.addChild(role);
         }
         this.x = this.y = 0;
         this.setRoleVo();
         this.moveEvery();
      }
      
      public function startGo(param1:Object) : void
      {
         this.paramData = param1;
         this.endStep += param1.gridNum;
         this.sign = 1;
         setTimeout(startMove,1000);
      }
      
      public function getPos(param1:*) : Array
      {
         return param1.pos.split("-");
      }
      
      public function setRoleVo() : void
      {
         currVo = data[currStep];
         var _loc2_:int = int(getPos(currVo)[0]);
         var _loc1_:int = int(getPos(currVo)[1]);
         role.x = role.width * _loc2_;
         role.y = role.height * _loc1_;
      }
      
      public function startMove() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(!this.parent)
         {
            return;
         }
         if(currStep != endStep)
         {
            if(currVo && currVo.event == 100)
            {
               this.endMove();
               return;
            }
            currStep += 1 * sign;
            currVo = data[currStep];
            if(currVo)
            {
               _loc2_ = int(getPos(currVo)[0]);
               _loc1_ = int(getPos(currVo)[1]);
               _loc2_ = role.width * _loc2_;
               _loc1_ = role.height * _loc1_;
               TweenMax.to(role,0.5,{
                  "x":_loc2_,
                  "y":_loc1_,
                  "onUpdate":moveEvery,
                  "onComplete":endMove
               });
            }
         }
      }
      
      private function showJumpTip(param1:*, param2:*) : void
      {
         var _loc4_:GridEventsVo = WalkNumberManager.getIns().getGridEventsVoById(param1);
         var _loc3_:String = _loc4_.describe + Math.abs(param2);
         this.alert(0,_loc3_);
      }
      
      public function endMove() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(!currVo)
         {
            return;
         }
         if(currVo.event == 100)
         {
            if(currStep != endStep)
            {
               _loc3_ = role.x + role.width / 2;
               _loc2_ = role.y + role.height / 2;
               TweenMax.to(role,0.5,{
                  "alpha":0,
                  "x":_loc3_,
                  "y":_loc2_,
                  "scaleX":0,
                  "scaleY":0,
                  "onComplete":onCompleteEvent1
               });
            }
         }
         else if(currVo.event == 6 || currVo.event == 7)
         {
            if(currStep == endStep)
            {
               _loc1_ = Number(this.paramData.upStep.shift());
               endStep += _loc1_;
               sign = _loc1_ > 0 ? 1 : -1;
               this.showJumpTip(currVo.event,_loc1_);
               this.setRoleVo();
               this.startMove();
            }
            else
            {
               this.startMove();
            }
         }
         else if(currStep == endStep)
         {
            this.showReward();
         }
         else
         {
            this.startMove();
         }
         if(currStep >= maxStep)
         {
            maxStep = 100;
            this.jumpMap();
         }
      }
      
      protected function showReward() : void
      {
         this.newDispatchEvent("showReward",this.paramData);
      }
      
      protected function jumpMap() : void
      {
         if(currStep != endStep)
         {
            this.showReward();
         }
         setTimeout(updateMap,500);
      }
      
      protected function onCompleteEvent1() : void
      {
         currStep = currStep + 1;
         currVo = data[currVo.id + 1];
         var _loc2_:int = int(getPos(currVo)[0]);
         var _loc1_:int = int(getPos(currVo)[1]);
         role.x = role.width * _loc2_;
         role.y = role.height * _loc1_;
         role.scaleX = role.scaleY = 1;
         _loc1_ = int(role.y);
         role.y -= 20;
         TweenMax.to(role,0.3,{
            "alpha":1,
            "y":_loc1_,
            "onComplete":startMove
         });
         if(currStep == endStep)
         {
            this.showReward();
         }
      }
      
      private function moveEvery() : void
      {
         var _loc1_:int = role.x + this.x;
         var _loc2_:int = role.y + this.y;
         if(_loc1_ < innerStage.left)
         {
            this.x = innerStage.left - role.x;
            if(this.x > 0)
            {
               this.x = 0;
            }
         }
         else if(_loc1_ > innerStage.right)
         {
            this.x = innerStage.right - role.x;
            if(this.x <= mapWidth - grid.width)
            {
               this.x = mapWidth - grid.width;
            }
         }
         if(_loc2_ < innerStage.top)
         {
            this.y = innerStage.top - role.y;
            if(this.y > 0)
            {
               this.y = 0;
            }
         }
         else if(_loc2_ > innerStage.bottom)
         {
            this.y = innerStage.bottom - role.y;
            if(this.y <= mapHeight - grid.height)
            {
               this.y = mapHeight - grid.height;
            }
         }
      }
   }
}

import flash.display.MovieClip;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.MaterialManager;
import modules.utils.Unify;

class Item extends BasicView
{
   
   public var vo:Object;
   
   private var iconLoad:IconLoad;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("mapItem");
      iconLoad = new IconLoad();
      this.addChild(iconLoad);
   }
   
   public function update(param1:Object) : void
   {
      this.vo = param1;
      if(param1.icon != "-1")
      {
         iconLoad.type = "grid";
         iconLoad.load(param1.icon + ".png");
      }
   }
}

class Role extends BasicView
{
   
   public function Role(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("role");
      var _loc1_:MovieClip = MaterialManager.getIns().getMovieClip("role_min_head");
      _loc1_.gotoAndStop(Unify.getP1Frame());
      this.addChild(_loc1_);
      _loc1_.x = 35;
      _loc1_.y = 27.5;
   }
   
   override public function get width() : Number
   {
      return mainPanel.width;
   }
   
   override public function get height() : Number
   {
      return mainPanel.height;
   }
}
