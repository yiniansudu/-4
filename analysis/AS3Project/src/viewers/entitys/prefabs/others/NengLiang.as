package viewers.entitys.prefabs.others
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import dragonBones.events.FrameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import models.GameEvent;
   import models.managers.ManResourceManager;
   import viewers.container.BattleMap;
   import viewers.entitys.others.BattleItemEntity;
   import viewers.entitys.others.CheckBirthDead;
   
   public class NengLiang extends BattleItemEntity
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
      
      public function NengLiang()
      {
         super();
      }
      
      override public function draw() : void
      {
         var _loc1_:CheckBirthDead = null;
         super.draw();
         if(this.properties.properties.hasOwnProperty("births"))
         {
            GameFrame.stage.addEventListener(this.properties.properties.dispatchEvent,this.onDead);
            _loc1_ = new CheckBirthDead(this.properties);
         }
      }
      
      protected function onDead(param1:GameEvent) : void
      {
         if(param1.data == this.properties.properties.dispatchEvent)
         {
            GameFrame.stage.removeEventListener(this.properties.properties.dispatchEvent,this.onDead);
            this.ToPlay("idle1");
            this.canHit = true;
         }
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
      }
      
      public function Reset() : void
      {
         openState = false;
         this.GotoPlay("deactive");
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
         GameFrame.stage.removeEventListener(this.properties.properties.dispatchEvent,this.onDead);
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
         super.onHurtAfter();
      }
      
      override protected function onDie() : void
      {
         var _loc4_:int = 0;
         var _loc2_:TengMan = null;
         this.canHit = false;
         this.ToPlay("idle2");
         var _loc1_:String = this.properties.properties.onHitHitOtherNames || "";
         var _loc3_:Array = _loc1_.split(",");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc2_ = BattleMap.Ins.map.getEntityByName(_loc3_[_loc4_]) as TengMan;
            if(_loc2_)
            {
               _loc2_.Hit();
            }
            _loc4_++;
         }
      }
   }
}

