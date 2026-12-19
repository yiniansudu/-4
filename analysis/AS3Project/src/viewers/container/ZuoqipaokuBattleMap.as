package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import controllers.team2.TeamHorseModelManager;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.HorseVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.BodyType;
   import viewers.container.teamhorse.LookAtFengYin;
   import viewers.container.teamhorse.StartCountWait;
   import viewers.container.uis.TeamInfoView;
   import viewers.entitys.horses.HorseEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class ZuoqipaokuBattleMap extends Run1BattleMap
   {
      
      private var _go:Boolean;
      
      private var fixeds:Array;
      
      private var playerStartX:Number = -1;
      
      private var _dropInfo:Object = {};
      
      private var TotalDis:int = 15000;
      
      private var _dropMonsters:Array = [];
      
      private var _boxs:Array = [];
      
      private var _deleyBoxTime:int = 0;
      
      private var ready:Boolean;
      
      private var bg22Loop:int = 20;
      
      private var bg23X:int = 24960;
      
      private var lookItem:LookAtFengYin;
      
      private var _teamInfo:TeamInfoView;
      
      public function ZuoqipaokuBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:Object = null;
         if(this._levInfo && this._levInfo.param)
         {
            _loc2_ = JSON.parse(this._levInfo.param);
            this.TotalDis = _loc2_.totalDistance || this.TotalDis;
            this.bg22Loop = _loc2_.bg22Loop || this.bg22Loop;
            this.bg23X = _loc2_.bg23X || this.bg23X;
         }
         super.onMapComplete(param1);
         if(!TeamHorseModelManager.getIns().isPlaying)
         {
            _teamInfo = new TeamInfoView();
            tipsprite.addChild(_teamInfo);
         }
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 74 || param1.keyCode == 49)
         {
            return;
         }
         super.onKeyDown(param1);
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 74 || param1.keyCode == 49)
         {
            return;
         }
         super.onKeyUp(param1);
      }
      
      override protected function onMapComplete1() : void
      {
         super.onMapComplete1();
      }
      
      override protected function beforeDrawNext() : void
      {
         super.beforeDrawNext();
         this.onDrawAfter();
      }
      
      private function onStartCountComplete() : void
      {
         startRun();
         createRunTip2();
         this.ready = true;
      }
      
      override protected function onTip1C(param1:Event) : void
      {
         super.onTip1C(param1);
         this.ready = true;
      }
      
      override protected function createRunTip2() : void
      {
      }
      
      override protected function createUI() : void
      {
         new StartCountWait(this.tipsprite,this._levInfo.paramObjc.startCountDownUI,this.onStartCountComplete,false);
         var _loc2_:String = ResourceManager.getIns().getAssetURLByName("teamhorseMission");
         var _loc1_:AssetItem = AssetManager.getIns().getAsset(_loc2_);
         if(!_loc1_)
         {
            AssetManager.getIns().loadAsset(_loc2_,"swf",onLoadUI);
         }
         else
         {
            this.onLoadUI(null);
         }
      }
      
      private function onLoadUI(... rest) : void
      {
         var _loc2_:Class = AssetManager.getIns().getClass("teamhorseMission","run_tip4");
         _runTip2 = new _loc2_();
         tipsprite.addChild(_runTip2);
         _runTip2.x = 940 / 2;
         _runTip2.y = 35;
         _runTip2.mc_mask.scaleX = 0;
         _runTip2.mc_xing.x = _runTip2.mc_mask.x + _runTip2.mc_mask.width;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Point = null;
         var _loc4_:int = 0;
         _loc2_ = null;
         if(!_go && ready)
         {
            _player1.handKey(68,1);
            _player1.keyControl.double = true;
            if(_player2)
            {
               _player2.handKey(39,1);
               _player2.keyControl.double = true;
            }
         }
         super.onEnter(param1);
         if(_objectC && _objectC.waters.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _objectC.waters.length)
            {
               if(_objectC.waters[_loc3_].objectVo.properties.fixedx)
               {
                  _objectC.waters[_loc3_].getBody().type = BodyType.KINEMATIC;
                  _loc2_ = this.localToGlobal(new Point());
                  _objectC.waters[_loc3_].getBody().position.x = -_loc2_.x + _objectC.waters[_loc3_].getBody().bounds.width / 2;
               }
               _loc3_++;
            }
         }
         if(this.fixeds && this.fixeds.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this.fixeds.length)
            {
               _loc2_ = this.localToGlobal(new Point());
               if(this.fixeds[_loc4_].body)
               {
                  if(_loc2_.x < -(this.fixeds[_loc4_].body.position.x - this.fixeds[_loc4_].body.bounds.width / 2))
                  {
                     this.fixeds[_loc4_].body.position.x = -_loc2_.x + this.fixeds[_loc4_].body.bounds.width / 2;
                  }
               }
               _loc4_++;
            }
         }
         checkBoss();
         if(this.lookItem)
         {
            this.lookItem.advanceTime(param1);
         }
      }
      
      override protected function onDrawAfter() : void
      {
         var _loc1_:int = 0;
         super.onDrawAfter();
         if(_objectC && _objectC.items.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < _objectC.items.length)
            {
               if(_objectC.items[_loc1_] && _objectC.items[_loc1_].properties && _objectC.items[_loc1_].properties.properties.fixedx)
               {
                  if(!this.fixeds)
                  {
                     this.fixeds = [];
                  }
                  if(this.fixeds.indexOf(_objectC.items[_loc1_]) < 0)
                  {
                     this.fixeds.push(_objectC.items[_loc1_]);
                  }
               }
               _loc1_++;
            }
         }
      }
      
      override public function roleEnter(param1:UserVO, param2:HorseVO, param3:Vector2D, param4:int) : void
      {
         super.roleEnter(param1,param2,param3,param4);
         GameFrame.getCurrentFrame().pause();
         for each(var _loc5_:SkillConfigVO in param2.configVo.skills)
         {
            if(_loc5_)
            {
               _loc5_.closed = true;
            }
         }
         param2.isRun = true;
         param2.minSpeed = 80;
         ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",param2);
      }
      
      override protected function onEnterHorse(param1:RoleEntity, param2:RoleEntity) : void
      {
         super.onEnterHorse(param1,param2);
         if(param1 != param2)
         {
            param1.destory();
            param1 = null;
         }
         _player1 = param2;
      }
      
      override protected function createBG() : void
      {
         var _loc8_:TMXLayer = null;
         var _loc4_:Bitmap = null;
         var _loc10_:DisplayObject = null;
         var _loc11_:int = 0;
         var _loc6_:Bitmap = null;
         var _loc9_:int = 0;
         var _loc5_:Point = null;
         var _loc2_:TMXLayer = null;
         var _loc1_:TMXLayer = null;
         _loc10_ = null;
         _loc11_ = 0;
         _loc6_ = null;
         _loc9_ = 0;
         _loc5_ = null;
         if(!_bitmap1)
         {
            _loc8_ = TMXLayer(_bgContainer.bg1.getChildAt(0));
            _bitmap1 = _loc4_ = TMXLayer(_bgContainer.bg1.getChildAt(0)).getChildAt(0) as Bitmap;
         }
         var _loc3_:Number = -1;
         _loc11_ = 0;
         while(_loc11_ < _bgContainer.bg1.numChildren)
         {
            _loc10_ = _bgContainer.bg1.getChildAt(_loc11_);
            _loc3_ = _loc10_.x + _loc10_.width;
            _loc11_++;
         }
         if(_bgContainer.bg1.numChildren < 4)
         {
            _loc6_ = new Bitmap(_bitmap1.bitmapData);
            _loc6_.x = _loc3_;
            _loc6_.y = _bitmap1.parent.y;
            _bgContainer.bg1.addChild(_loc6_);
         }
         _loc9_ = 0;
         while(_loc9_ < _bgContainer.bg1.numChildren)
         {
            _loc10_ = _bgContainer.bg1.getChildAt(_loc9_);
            _loc5_ = _loc10_.localToGlobal(new Point());
            if(_loc5_.x < -1200)
            {
               _bgContainer.bg1.removeChildAt(_loc9_);
            }
            _loc9_++;
         }
         if(!_bitmap2 && _bgContainer.bg2.numChildren > 0)
         {
            _loc2_ = TMXLayer(_bgContainer.bg2.getChildAt(1));
            _loc1_ = TMXLayer(_bgContainer.bg2.getChildAt(2));
            _bitmap2 = TMXLayer(_loc2_).getChildAt(0) as Bitmap;
            _bitmap2.y = _loc2_.y;
            if(_loc1_)
            {
               _loc1_.x = this.bg23X;
            }
         }
         var _loc7_:Number = 0;
         _loc3_ = 0;
         _loc11_ = 0;
         while(_loc11_ < _bgContainer.bg2.numChildren)
         {
            _loc10_ = _bgContainer.bg2.getChildAt(_loc11_);
            if(_loc10_.name != "bg23")
            {
               _loc7_ = _loc10_.width;
               if(_loc10_.x + _loc7_ > _loc3_)
               {
                  _loc3_ = _loc10_.x + _loc10_.width;
               }
            }
            _loc11_++;
         }
         if(_bitmap2 && this.bg22Loop > 0 && _bgContainer.bg2.numChildren < 5)
         {
            this.bg22Loop--;
            _loc6_ = new Bitmap(_bitmap2.bitmapData);
            _loc6_.x = _loc3_;
            _loc6_.y = _bitmap2.y;
            _bgContainer.bg2.addChild(_loc6_);
         }
         _loc9_ = _bgContainer.bg2.numChildren - 1;
         while(_loc9_ >= 0)
         {
            _loc10_ = _bgContainer.bg2.getChildAt(_loc9_);
            _loc5_ = _loc10_.localToGlobal(new Point());
            if(_loc5_.x <= -_loc7_)
            {
               _bgContainer.bg2.removeChildAt(_loc9_);
            }
            _loc9_--;
         }
      }
      
      override public function roleExitHorse(param1:HorseEntity) : void
      {
         super.roleExitHorse(param1);
         ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
      }
      
      override protected function checkBoss() : void
      {
         var _loc2_:Number = NaN;
         if(_go)
         {
            return;
         }
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         if(_player1)
         {
            if(playerStartX == -1)
            {
               playerStartX = _player1.position.x;
            }
            _loc1_ = this._player1.position.x;
            _loc3_ = this._player1.position.y;
            if(_player2 && _player2.isDie == false)
            {
               _loc1_ = Math.min(_loc1_,this.player2.position.x);
               _loc3_ = Math.min(_loc3_,this.player2.position.y);
            }
         }
         if(_player1 || _player2)
         {
            _loc2_ = (_loc1_ - this.playerStartX) / TotalDis;
            if(_loc2_ >= 1)
            {
               _loc2_ = 1;
               goInNextScreen();
            }
            if(_runTip2)
            {
               _runTip2.mc_mask.scaleX = _loc2_;
               _runTip2.mc_xing.x = _runTip2.mc_mask.x + _runTip2.mc_mask.width;
            }
         }
      }
      
      override public function goInNextScreen() : void
      {
         if(_go)
         {
            return;
         }
         _go = true;
         if(_player1)
         {
            _player1.keyControl.reset();
            HorseVO(_player1.userVo).ridingFatigue = 0;
         }
         if(_player2)
         {
            _player2.keyControl.reset();
         }
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            this.lookItem = new LookAtFengYin();
         }
         else
         {
            super.goInNextScreen();
         }
         _running = true;
      }
      
      override public function destroy() : void
      {
         var _loc1_:HorseEntity = null;
         if(_player1 && _player1 is HorseEntity)
         {
            _loc1_ = _player1 as HorseEntity;
            if(_loc1_)
            {
               _loc1_.exitHorse();
            }
         }
         super.destroy();
      }
      
      private function over() : void
      {
         this.destroy();
      }
      
      override protected function getExitPos() : Point
      {
         return new Point(0,0);
      }
   }
}

