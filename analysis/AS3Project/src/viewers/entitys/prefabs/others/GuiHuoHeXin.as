package viewers.entitys.prefabs.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetItem;
   import dragonBones.events.FrameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import models.GameData;
   import models.GameEvent;
   import models.managers.ManResourceManager;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.others.BattleItemEntity;
   import viewers.entitys.prefabs.Item;
   import viewers.entitys.prefabs.Prefab;
   
   public class GuiHuoHeXin extends BattleItemEntity
   {
      
      private var openState:Boolean;
      
      private var _currTime:Number;
      
      private var skills:Array;
      
      private var times:Array;
      
      private var triggerNames:Array;
      
      private var currMonsterTriggers:Array;
      
      private var _waitMonster:int;
      
      private var isWin:Boolean;
      
      private var _stagerec:Rectangle;
      
      private var canHit:Boolean;
      
      private var onHitHitPlayObjNames:Array;
      
      private var idle2CD:Array;
      
      private var _cd1:Array;
      
      private var _cd2:Array;
      
      public function GuiHuoHeXin()
      {
         super();
      }
      
      override public function draw() : void
      {
         super.draw();
         this.onHitHitPlayObjNames = [];
         this.idle2CD = [];
         if(this.properties.properties.hasOwnProperty("onHitHitPlayObjNames"))
         {
            this.onHitHitPlayObjNames = this.properties.properties.onHitHitPlayObjNames.split(",");
            this.idle2CD = this.properties.properties.idle2CD.split(",");
         }
         GameData.stage.addEventListener("evt_toIdle",this.evt_toIdle);
      }
      
      protected function evt_toIdle(param1:GameEvent) : void
      {
         this._cd1 = null;
         this._cd2 = null;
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
         if(_cd1)
         {
            var _loc2_:* = 0;
            var _loc3_:* = _cd1[_loc2_] - param1;
            _cd1[_loc2_] = _loc3_;
            if(_cd1[0] <= 0)
            {
               Item(_cd1[1]).ToPlay("idle2");
               _cd1 = null;
            }
         }
         if(_cd2)
         {
            _loc3_ = 0;
            _loc2_ = _cd2[_loc3_] - param1;
            _cd2[_loc3_] = _loc2_;
            if(_cd2[0] <= 0)
            {
               MovieClip(_cd2[1]).gotoAndPlay("idle2");
               _cd2 = null;
            }
         }
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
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
            this.ToPlay(this.properties.properties.aniName_first || "idle");
            Sprite(this._display.getChildAt(0)).addChildAt(this._armature.display as DisplayObject,0);
            if(this.properties.properties.hasOwnProperty("scale"))
            {
               this._armature.display.scaleX = this.properties.properties.scale;
               this._armature.display.scaleY = this.properties.properties.scale;
            }
            GameFrame.juggler.add(this);
            this.canHit = this.properties.properties.canHit;
         }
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
         if(!this.canHit)
         {
            return;
         }
         super.onHurt();
      }
      
      override protected function onHurtAfter() : void
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc2_:* = undefined;
         var _loc1_:MovieClip = null;
         super.onHurtAfter();
         _loc4_ = 0;
         while(_loc4_ < this.onHitHitPlayObjNames.length)
         {
            _loc3_ = this.onHitHitPlayObjNames[_loc4_];
            _loc2_ = Prefab.getObjByName(_loc3_);
            if(!_loc2_)
            {
               _loc2_ = BattleMap.Ins.map.getEntityByName(_loc3_);
               trace(_loc2_);
               if(Item(_loc2_))
               {
                  trace(_loc2_);
                  Item(_loc2_).ToPlay("idle1");
                  _cd1 = [this.idle2CD[_loc4_],_loc2_];
               }
            }
            if(!_loc2_)
            {
               _loc2_ = getBgByName(_loc3_);
               if(_loc2_)
               {
                  trace(_loc2_);
                  _loc1_ = TMXLayer(_loc2_).getChildAt(0) as MovieClip;
                  _loc1_.gotoAndPlay("idle1");
                  _cd2 = [this.idle2CD[_loc4_],_loc1_];
               }
            }
            _loc4_++;
         }
      }
      
      override public function playLink(param1:String) : void
      {
         this.ToPlay(param1);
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

