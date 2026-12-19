package viewers.entitys.weapons
{
   import models.vo.ManConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   
   public class MagicWeaponEntity2 extends MagicWeaponEntity
   {
      
      public function MagicWeaponEntity2()
      {
         super();
      }
      
      override public function getManconfig() : MagicweaponVo
      {
         return ItemVoManager.getIns().getSwordVoById(this._userVo.charID);
      }
      
      override protected function getHasOther() : int
      {
         if(_master && _master.userVo.magicWeapon != null)
         {
            return 2;
         }
         return super.getHasOther();
      }
      
      override public function buildFromVO(param1:UserVO, param2:ManConfigVO) : void
      {
         super.buildFromVO(param1,param2);
         this.userVo.canNotAddBuff = true;
      }
   }
}

