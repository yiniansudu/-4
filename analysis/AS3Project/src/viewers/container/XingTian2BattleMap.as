package viewers.container
{
   import models.vo.UserVO;
   
   public class XingTian2BattleMap extends BattleMap
   {
      
      public function XingTian2BattleMap()
      {
         super();
      }
      
      override public function addNewPet(param1:UserVO) : void
      {
      }
      
      override public function setPetOnOff(param1:UserVO) : void
      {
      }
      
      override public function createMagicWeapon(param1:UserVO, param2:Boolean) : void
      {
         super.createMagicWeapon(param1,param2);
      }
      
      override public function createMagicWeapon2(param1:UserVO, param2:Boolean) : void
      {
         super.createMagicWeapon2(param1,param2);
      }
   }
}

