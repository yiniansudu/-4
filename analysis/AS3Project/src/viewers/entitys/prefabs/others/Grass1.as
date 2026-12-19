package viewers.entitys.prefabs.others
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.ManResourceManager;
   import viewers.entitys.others.BattleItemEntity;
   
   public class Grass1 extends BattleItemEntity
   {
      
      private var canHit:Boolean;
      
      public function Grass1()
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
         var _loc2_:Class = param1.loaderInfo.applicationDomain.getDefinition("idle") as Class;
         _nowMc = new _loc2_();
         this.buildHB(_nowMc);
         _nowMc.visible = false;
      }
      
      override public function playLink(param1:String) : void
      {
         this.ToPlay(param1);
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
      
      override protected function CollideBeforeCan() : Boolean
      {
         if(_attackSkillConfigvo && _attackUserVo)
         {
            if(_attackUserVo.type == "role" || _attackUserVo.type == ManType.HORSE)
            {
               return BattleModelManager.isAttack(_attackSkillConfigvo,_attackUserVo);
            }
            return false;
         }
         return super.CollideBeforeCan();
      }
      
      override public function canCollide() : Boolean
      {
         if(this._armature.animation.movementID != "idle1")
         {
            return false;
         }
         return super.canCollide();
      }
      
      override protected function onHurt() : void
      {
         if(this._armature.animation.movementID != "idle1")
         {
            return;
         }
         super.onHurt();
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
   }
}

