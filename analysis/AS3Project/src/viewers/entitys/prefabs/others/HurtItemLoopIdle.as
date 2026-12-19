package viewers.entitys.prefabs.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetItem;
   import dragonBones.events.FrameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ManResourceManager;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.others.BattleItemEntity;
   
   public class HurtItemLoopIdle extends BattleItemEntity
   {
      
      private var canHit:Boolean;
      
      private var idleNum:int;
      
      public function HurtItemLoopIdle()
      {
         super();
      }
      
      override public function draw() : void
      {
         super.draw();
         this.idleNum = this.properties.properties.idleNum || 1;
      }
      
      override protected function buildKeyControl() : void
      {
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
      
      override public function SetHurtNum(param1:*) : void
      {
         super.SetHurtNum(param1);
         _hurtNum = param1;
         this.properties.properties.aniName_first = "idle" + _hurtNum;
         if(_assetDict)
         {
            this.playLink("idle" + _hurtNum);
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
      
      override protected function afterHurtNumAdd() : void
      {
         super.afterHurtNumAdd();
         if(_hurtNum > this.idleNum)
         {
            _hurtNum = 1;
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

