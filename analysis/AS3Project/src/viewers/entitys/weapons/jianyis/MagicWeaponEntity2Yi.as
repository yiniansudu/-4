package viewers.entitys.weapons.jianyis
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.weapons.MagicWeaponEntity2;
   
   public class MagicWeaponEntity2Yi extends MagicWeaponEntity2
   {
      
      private var data:Object;
      
      private var _m:MagicweaponVo;
      
      public function MagicWeaponEntity2Yi(param1:Object, param2:MagicweaponVo)
      {
         var _loc3_:Object = null;
         _m = param2;
         data = param1;
         if(!_m)
         {
            _m = new MagicweaponVo();
         }
         _loc3_ = param1 == null ? null : ItemVoManager.getIns().getConfigVoById(param1.id,"SwordShi.xml");
         if(_loc3_ != null)
         {
            _m.resourceId = _loc3_.resourceId;
            _m.effect1 = _loc3_.effect1;
         }
         else
         {
            _m.resourceId = 6496;
            _m.effect1 = 9000700;
            if(param1 != null)
            {
               if(param1.id == 2)
               {
                  _m.resourceId = 6495;
                  _m.effect1 = 9000600;
               }
               else if(param1.id == 3)
               {
                  _m.resourceId = 6497;
                  _m.effect1 = 9000800;
               }
            }
         }
         super();
      }
      
      override public function getManconfig() : MagicweaponVo
      {
         return _m;
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         if(deleted || isDie || !userVo)
         {
            return;
         }
         ManResourceManager.getIns().buildResourceByMan(userVo.charID,param1,true,1,false,false,false,null,ResourceManager.getIns().getResourcesByID(_m.resourceId));
         setAssets(ManResourceManager.getIns().getResourceByManId(userVo.charID));
      }
      
      override protected function onSkill() : void
      {
         var _loc2_:RoleEntity = null;
         var _loc1_:Vector2D = null;
         if(this.userVo && this.userVo.parent)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.parent.entitieId) as RoleEntity;
            if(_loc2_)
            {
               _loc1_ = _loc2_.position.clone();
            }
         }
         if(!_loc1_ && _master)
         {
            _loc1_ = _master.position.clone();
         }
         if(!_loc1_)
         {
            _loc1_ = this.position.clone();
         }
         _loc1_.y -= 80;
         SimpleTextLog.getIns().log("SWORDYI_ONSKILL skill=" + (_skillConfigVo ? _skillConfigVo.id : "null") + " parent=" + (this.userVo && this.userVo.parent ? this.userVo.parent.entitieId : "null") + " pos=" + int(_loc1_.x) + "," + int(_loc1_.y));
         _skillEntity = addSKillEntity("effect1_1",_skillConfigVo,_loc1_,true,this.userVo.campId,1,125,16,this.layerIndex);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         super.advanceTime(param1);
         if(_master && display.visible != _master.display.visible)
         {
            _loc2_ = _master.display.visible;
            if(_loc2_ && skillConfigVo.nowCD > 0)
            {
               _loc2_ = false;
            }
            display.visible = _loc2_;
         }
      }
      
      override protected function getHasOther() : int
      {
         return 0;
      }
   }
}

