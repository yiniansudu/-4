package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.events.FrameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import models.managers.ManResourceManager;
   import modules.skywars.RigidBody;
   import viewers.container.BattleMap;
   import viewers.entitys.prefabs.LookAt;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class HuoDui1 extends BattleItemEntity
   {
      
      public static var CurrJiuZhi:JiuZhi1;
      
      private var openState:Boolean;
      
      private var _currTime:Number;
      
      private var skills:Array;
      
      private var times:Array;
      
      private var triggerNames:Array;
      
      private var loop:int;
      
      private var currMonsterTriggers:Array;
      
      private var _waitMonster:int;
      
      private var isWin:Boolean;
      
      private var _stagerec:Rectangle;
      
      private var hurtCd:int;
      
      private var currHurtCd:int;
      
      private var hurtCount:int;
      
      public function HuoDui1()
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
         super.advanceTime(param1);
         if(this._armature)
         {
            this._armature.advanceTime(param1 / 1000);
         }
         if(this.currHurtCd > 0)
         {
            this.currHurtCd -= param1;
            if(this.currHurtCd <= 0)
            {
               this.playLink("close");
               this.Enabled = true;
               this.activeObjs(this.properties.properties.closeActiveObjs,true);
               this.activeObjs(this.properties.properties.closeInactiveObjs,false);
            }
         }
      }
      
      private function fail() : void
      {
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         var _loc3_:String = null;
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
            _loc3_ = this.properties.properties.triggerNames || "";
            this.triggerNames = _loc3_.split(",");
            this.loop = this.properties.properties.loop;
            this.ToPlay(this.properties.properties.aniName_first || "idle");
            Sprite(this._display.getChildAt(0)).addChildAt(this._armature.display as DisplayObject,0);
            if(this.properties.properties.hasOwnProperty("scale"))
            {
               this._armature.display.scaleX = this.properties.properties.scale;
               this._armature.display.scaleY = this.properties.properties.scale;
            }
            GameFrame.juggler.add(this);
            this.hurtCd = this.properties.properties.hurtCd || 0;
         }
         this.hurtCount = this.properties.properties.hurtCount || 5;
         var _loc2_:Class = param1.loaderInfo.applicationDomain.getDefinition("hb_idle") as Class;
         _nowMc = new _loc2_();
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
         super.onHurtAfter();
         if(_hurtNum >= this.hurtCount)
         {
            this.currHurtCd = this.hurtCd;
            this.Enabled = false;
            this.playLink("idle1");
            this._hurtNum = 0;
            this.activeObjs(this.properties.properties.openActiveObjs,true);
            this.activeObjs(this.properties.properties.openInactiveObjs,false);
         }
      }
      
      private function activeObjs(param1:String, param2:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:* = undefined;
         if(param1)
         {
            _loc3_ = param1.split(",");
            _loc5_ = 0;
            for(; _loc5_ < _loc3_.length; _loc5_++)
            {
               _loc4_ = Prefab.getObjByName(_loc3_[_loc5_]);
               if(_loc4_ is WTrigger)
               {
                  WTrigger(_loc4_).active = param2;
               }
               else if(_loc4_ is RigidBody)
               {
                  _loc4_.active = param2;
               }
               else if(!_loc4_)
               {
                  _loc4_ = BattleMap.Ins.map.getEntityByName(_loc3_[_loc5_]);
                  if(_loc4_)
                  {
                     try
                     {
                        _loc4_.active = param2;
                     }
                     catch(error:Error)
                     {
                     }
                     continue;
                  }
               }
            }
         }
      }
      
      override public function playLink(param1:String) : void
      {
         this._armature;
         this.ToPlay(param1);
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
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc1_:LookAt = null;
         var _loc5_:int = 0;
         var _loc4_:WTrigger = null;
         if(this.properties.properties.lookAt)
         {
            _loc2_ = JSON.parse(this.properties.properties.lookAt);
            _loc3_ = _loc2_.stageRec;
            _stagerec = new Rectangle(_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3]);
            if(LookAt.Curr)
            {
               LookAt.Curr.destroy();
            }
            _loc1_ = new LookAt(_stagerec,_loc2_.times,_loc2_.delayMove || 0);
            LookAt.Curr = _loc1_;
            if(GameFrame.juggler)
            {
               GameFrame.juggler.add(_loc1_);
            }
         }
         _loc5_ = 0;
         while(_loc5_ < this.triggerNames.length)
         {
            _loc4_ = Prefab.getObjByName(this.triggerNames[_loc5_]);
            if(_loc4_)
            {
               _loc4_.triggerBy(this);
            }
            _loc5_++;
         }
      }
   }
}

