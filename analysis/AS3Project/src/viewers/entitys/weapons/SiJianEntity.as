package viewers.entitys.weapons
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.net.AssetItem;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SiJianEntity extends MagicWeaponEntity2
   {
      
      private var mc_effect_1_1:MovieClip;
      
      private var effect1_1:SkillEntity;
      
      public function SiJianEntity()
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
      
      override public function destory() : void
      {
         if(mc_effect_1_1 && mc_effect_1_1.parent)
         {
            mc_effect_1_1.parent.removeChild(mc_effect_1_1);
            mc_effect_1_1 = null;
         }
         super.destory();
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         super.onNormalLoadedAfter(param1);
      }
      
      override protected function onSkill() : void
      {
         this.addEffect1_1();
      }
      
      private function addEffect1_1() : void
      {
         var _loc1_:Vector2D = null;
         _loc1_ = this.getPos();
         effect1_1 = addSKillEntity("effect1_1",skillConfigVo,_loc1_,false,this.userVo.campId);
      }
      
      private function getPos() : Vector2D
      {
         var _loc3_:Entity = null;
         var _loc2_:* = null;
         var _loc1_:* = null;
         var _loc7_:Vector2D = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc3_ = _loc5_[_loc6_] as Entity;
            if(_loc3_ is RoleEntity)
            {
               if(!(_loc3_.isDie || _loc3_.Enabled == false || _loc3_.isHide))
               {
                  if(_loc3_.userVo.boss == 1)
                  {
                     _loc7_ = _loc3_.position.clone();
                     if(_loc3_.userVo.configVo.locateCenter)
                     {
                        _loc7_.x += _loc3_.direction * RoleConfigVO(_loc3_.userVo.configVo).locateCenter.x;
                        _loc7_.y += _loc3_.userVo.configVo.locateCenter.y;
                     }
                     return _loc7_;
                  }
               }
            }
            _loc6_++;
         }
         _loc3_ = BattleModelManager.getIns().getManInNearView(this,[]);
         if(_loc3_)
         {
            _loc7_ = _loc3_.position.clone();
            if(_loc3_.userVo && _loc3_.userVo.configVo.locateCenter)
            {
               _loc7_.x += _loc3_.direction * RoleConfigVO(_loc3_.userVo.configVo).locateCenter.x;
               _loc7_.y += _loc3_.userVo.configVo.locateCenter.y;
            }
            return _loc7_;
         }
         return this.position.clone();
      }
   }
}

