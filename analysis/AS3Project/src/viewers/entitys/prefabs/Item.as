package viewers.entitys.prefabs
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import models.managers.DragonResourceManager;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   
   public class Item extends Entity
   {
      
      public function Item()
      {
         super();
      }
      
      public function draw() : void
      {
         this._userVo = new UserVO();
         this._userVo.charID = properties.properties.itemId;
         this._userVo.entitieId = UserVO.EID;
         var _loc1_:RoleConfigVO = new RoleConfigVO();
         _loc1_.resourcesId = this.resourceVo.resourcesId;
         this._userVo.configVo = _loc1_;
         this.getRes();
         onNormalLoadComplete(null);
         GameFrame.juggler.add(this);
      }
      
      override protected function getBattleUrl() : String
      {
         return this.resourceVo.getSeedURL();
      }
      
      public function setResource(param1:ResourceVO) : void
      {
         this.resourceVo = param1;
      }
      
      override protected function getRes() : void
      {
         _normalUrl = this.resourceVo.getItemURL();
         if(this.resourceVo.resourceType == 13)
         {
            _normalUrl = this.resourceVo.getSeedURL();
         }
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
         var _loc3_:String = null;
         var _loc2_:Armature = null;
         if(this.deleted || isDie)
         {
            return;
         }
         if(this.resourceVo && this.resourceVo.resourceType == 13)
         {
            _loc3_ = this._normalUrl;
            _loc2_ = DragonResourceManager.getIns().getArmature(_loc3_);
            this._armature = _loc2_;
            Sprite(this._display.getChildAt(0)).addChildAt(this._armature.display as DisplayObject,0);
            if(this.properties.properties.hasOwnProperty("scale"))
            {
               this._armature.display.scaleX = this.properties.properties.scale;
               this._armature.display.scaleY = this.properties.properties.scale;
            }
         }
         GotoPlay(ActionState.getName(1));
      }
      
      public function ToPlay(param1:String) : void
      {
         this.GotoPlay(param1);
      }
      
      override protected function GotoPlay(param1:String) : void
      {
         if(deleted || !GameFrame.juggler || !this._armature)
         {
            return;
         }
         this._armature.animation.stop();
         this._armature.animation.gotoAndPlay(param1);
         this._armature.animation.timeScale = 1;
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

