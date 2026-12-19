package viewers.entitys.others
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetItem;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.events.FrameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.ManResourceManager;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.prefabs.LookAt2;
   
   public class ShiTouShe extends BattleItemEntity
   {
      
      public static var CurrJiuZhi:JiuZhi1;
      
      private var _currTime:Number;
      
      private var skills:Array;
      
      private var times:Array;
      
      private var delBgs:Array;
      
      private var currMonsterTriggers:Array;
      
      private var _waitMonster:int;
      
      private var isWin:Boolean;
      
      private var _stagerec:Rectangle;
      
      private var hurtCd:int;
      
      private var currHurtCd:int;
      
      private var hideBgs:Array = [];
      
      private var openGateDelayTime:Number;
      
      private var delayHideTime:int = 0;
      
      public function ShiTouShe()
      {
         super();
      }
      
      override protected function getRes() : void
      {
         super.getRes();
         this.resourceVo.isItem = true;
      }
      
      override protected function buildIdle() : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         super.advanceTime(param1);
         if(this._armature)
         {
            this._armature.advanceTime(param1 / 1000);
         }
         if(this.delayHideTime > 0)
         {
            this.delayHideTime -= param1;
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < hideBgs.length)
         {
            _loc2_ = hideBgs[_loc4_];
            _loc2_.alpha -= param1 / 1000 * 0.5;
            if(_loc4_ == hideBgs.length - 1 && _loc2_.alpha <= 0)
            {
               hideBgs.length = 0;
            }
            _loc4_++;
         }
         if(openGateDelayTime > 0)
         {
            openGateDelayTime -= param1;
            if(openGateDelayTime <= 0)
            {
               _loc3_ = int(this.properties.properties.gateTriggerID || -1);
               if(_loc3_ > -1)
               {
                  BattleMap.Ins.map.findEntityByTriggerID(_loc3_);
               }
            }
         }
      }
      
      public function Reset() : void
      {
         this.GotoPlay("deactive");
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         var _loc2_:String = null;
         if(this.deleted || isDie)
         {
            return;
         }
         ManResourceManager.getIns().buildResourceByMan(userVo.charID,param1,true);
         setAssets(ManResourceManager.getIns().getResourceByManId(userVo.charID));
         if(this.resourceVo && this.resourceVo.resourceType == 13)
         {
            if(this.properties.properties.hasOwnProperty("aniName_first"))
            {
            }
            _loc2_ = this.properties.properties.delBgs || "";
            this.delBgs = _loc2_.split(",");
            this.ToPlay(this.properties.properties.aniName_first || "idle");
            Sprite(this._display.getChildAt(0)).addChildAt(this._armature.display as DisplayObject,0);
            if(this.properties.properties.hasOwnProperty("scaleX"))
            {
               this._armature.display.scaleX = this.properties.properties.scaleX;
            }
            GameFrame.juggler.add(this);
            this.hurtCd = this.properties.properties.hurtCd || 0;
         }
         var _loc3_:Class = param1.loaderInfo.applicationDomain.getDefinition(ActionState.getName(1)) as Class;
         _nowMc = new _loc3_();
         this.buildHB(_nowMc);
         _nowMc.visible = false;
      }
      
      override protected function buildHB(param1:MovieClip) : void
      {
         super.buildHB(param1);
      }
      
      public function ToPlay(param1:String) : void
      {
         this.GotoPlay(param1);
      }
      
      override protected function GotoPlay(param1:String) : void
      {
         if(deleted || !GameFrame.juggler)
         {
            return;
         }
         trace("acstr=" + param1);
         this._armature.animation.gotoAndPlay(param1);
      }
      
      override public function destory() : void
      {
         if(this._armature)
         {
            this._armature.dispose();
            this._armature = null;
         }
         super.destory();
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         trace("onFrameEvent",param1.frameLabel);
      }
      
      override protected function onHurt() : void
      {
         if(this.currHurtCd > 0)
         {
            return;
         }
         super.onHurt();
      }
      
      override protected function onHurtAfter() : void
      {
         var _loc5_:int = 0;
         var _loc1_:TMXLayer = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Point = null;
         super.onHurtAfter();
         this.currHurtCd = 999;
         finish();
         ToPlay("idle1");
         var _loc2_:Array = [];
         if(this.properties.properties.hasOwnProperty("checkBgs"))
         {
            _loc2_ = this.properties.properties.checkBgs.split(",");
         }
         var _loc6_:Boolean = true;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = getBgByName(_loc2_[_loc5_]);
            if(_loc1_ && _loc1_.alpha == 1)
            {
               _loc6_ = false;
            }
            _loc5_++;
         }
         if(_loc6_)
         {
            openGateDelayTime = 500;
            _loc4_ = this.position;
            _loc3_ = new Point(_loc4_.x,_loc4_.y);
            ApplicationFacade.getInstance().sendNotification("nfShake",_loc3_);
         }
      }
      
      override public function playLink(param1:String) : void
      {
      }
      
      private function finish() : void
      {
         if(this.properties.properties.hasOwnProperty("onSuccessEvent"))
         {
            EventManager.emit(this.properties.properties.onSuccessEvent);
         }
         this.toTrigger();
      }
      
      private function toTrigger() : void
      {
         var _loc6_:int = 0;
         var _loc1_:TMXLayer = null;
         var _loc3_:Object = null;
         var _loc5_:Array = null;
         var _loc2_:LookAt2 = null;
         var _loc4_:Boolean = false;
         _loc6_ = 0;
         while(_loc6_ < this.delBgs.length)
         {
            _loc1_ = getBgByName(this.delBgs[_loc6_]);
            if(_loc1_)
            {
               _loc1_.alpha -= 0.1;
               this.hideBgs.push(_loc1_);
            }
            _loc6_++;
         }
         this.delayHideTime = this.properties.properties.delayHideBg || 0;
         if(this.properties.properties.lookAt)
         {
            _loc3_ = JSON.parse(this.properties.properties.lookAt);
            _loc5_ = _loc3_.stageRec;
            _stagerec = new Rectangle(_loc5_[0],_loc5_[1],_loc5_[2],_loc5_[3]);
            _loc2_ = new LookAt2(_stagerec,_loc3_.times,_loc3_.delayMove || 0);
            LookAt2.Curr = _loc2_;
            if(GameFrame.juggler)
            {
               GameFrame.juggler.add(_loc2_);
            }
         }
      }
      
      public function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

