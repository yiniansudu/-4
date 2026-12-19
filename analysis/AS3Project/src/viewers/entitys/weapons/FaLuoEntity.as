package viewers.entitys.weapons
{
   import com.game.net.AssetItem;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import viewers.entitys.man.SkillEntity;
   
   public class FaLuoEntity extends MagicWeaponEntity
   {
      
      private var mc_effect_1_1:MovieClip;
      
      private var effect1_1:SkillEntity;
      
      public function FaLuoEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.effect1_1 && this.effect1_1.deleted == false)
         {
            if(mc_effect_1_1)
            {
               mc_effect_1_1.gotoAndStop(this.effect1_1.getAnimationCurrentFrame());
               mc_effect_1_1.visible = true;
               mc_effect_1_1.scaleX = this.effect1_1.direction;
               if(!mc_effect_1_1.parent)
               {
                  this.effect1_1.display.parent.addChild(mc_effect_1_1);
               }
               mc_effect_1_1.x = this.effect1_1.position.x;
               mc_effect_1_1.y = this.effect1_1.position.y;
            }
         }
         else if(mc_effect_1_1)
         {
            mc_effect_1_1.visible = false;
         }
      }
      
      override protected function onSkill() : void
      {
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x = BattleModelManager.getIns().viewPort.x;
         if(direction == -1)
         {
            _loc2_.x += 940;
         }
         _loc2_.y -= 100;
         var _loc1_:Class = FaLuoSkillEntity;
         _skillEntity = addSKillEntity("effect1_1",_skillConfigVo,_loc2_,true,this.userVo.campId,1,1860,16,99999,_loc1_);
         this.effect1_1 = _skillEntity;
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         var _loc2_:Class = null;
         super.onNormalLoadedAfter(param1);
         try
         {
            _loc2_ = param1.loaderInfo.applicationDomain.getDefinition("mc_effect1_1") as Class;
            mc_effect_1_1 = new _loc2_();
         }
         catch(error:Error)
         {
         }
      }
      
      override public function destory() : void
      {
         if(mc_effect_1_1 && mc_effect_1_1.parent)
         {
            mc_effect_1_1.parent.removeChild(mc_effect_1_1);
            mc_effect_1_1 = null;
         }
         super.destory();
      }
   }
}

