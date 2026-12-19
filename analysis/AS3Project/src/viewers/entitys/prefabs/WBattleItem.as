package viewers.entitys.prefabs
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import dragonBones.events.FrameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ManResourceManager;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.others.BattleItemEntity;
   
   public class WBattleItem extends BattleItemEntity
   {
      
      private var _currTime:Number;
      
      public var isComplete:Boolean;
      
      private var hurtCd:int;
      
      protected var currHurtCd:int;
      
      public function WBattleItem()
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
         if(currHurtCd > 0)
         {
            currHurtCd -= param1;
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
            if(this.properties.properties.hasOwnProperty("scaleX"))
            {
               this._armature.display.scaleX = this.properties.properties.scaleX;
            }
            GameFrame.juggler.add(this);
            this.hurtCd = this.properties.properties.hurtCd || 0;
         }
         var _loc2_:Class = param1.loaderInfo.applicationDomain.getDefinition(ActionState.getName(1)) as Class;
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
         if(this.currHurtCd > 0)
         {
            return;
         }
         super.onHurt();
      }
      
      override protected function onHurtAfter() : void
      {
         var _loc6_:int = 0;
         var _loc3_:WBattleItem = null;
         var _loc4_:Array = null;
         _loc6_ = 0;
         var _loc2_:Entity = null;
         super.onHurtAfter();
         var _loc1_:String = this.properties.properties.onHitHitOtherNames || "";
         var _loc5_:Array = _loc1_.split(",");
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc3_ = _loc3_ = BattleMap.Ins.map.getEntityByName(_loc5_[_loc6_]) as WBattleItem;
            if(_loc3_)
            {
               _loc3_.Hit();
            }
            _loc6_++;
         }
         if(properties.properties.hasOwnProperty("hitNumTrigger"))
         {
            _loc4_ = properties.properties.hitNumTrigger.split(",");
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc2_ = BattleMap.Ins.map.getEntityByName(_loc4_[_loc6_ + 1]);
               if(_hurtNum % int(_loc4_[_loc6_]) == 0)
               {
                  if(_loc2_)
                  {
                     _loc2_.trigger(this);
                     _hurtNum = 0;
                  }
               }
               _loc6_ += 2;
            }
         }
         this.currHurtCd = this.hurtCd;
      }
      
      override public function playLink(param1:String) : void
      {
      }
      
      public function Hit() : void
      {
         this._hurtNum++;
         this.ToPlay("idle" + this._hurtNum);
      }
   }
}

