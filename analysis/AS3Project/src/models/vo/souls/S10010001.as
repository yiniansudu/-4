package models.vo.souls
{
   import models.managers.BuffModelManager;
   import models.vo.BuffConfigVO;
   import models.vo.module.SoulStoneVo;
   import viewers.entitys.man.RoleEntity;
   
   public class S10010001 extends TakeSoulStone
   {
      
      public function S10010001(param1:RoleEntity, param2:SoulStoneVo, param3:Object)
      {
         super(param1,param2,param3);
      }
      
      override protected function onMinTime(param1:Object) : void
      {
         this.onMaxTime(param1);
      }
      
      override protected function onMaxTime(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:BuffConfigVO = null;
         super.onMaxTime(param1);
         var _loc3_:Array = param1.addBuff || [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = new BuffConfigVO();
            _loc2_.buildFromObject(BuffModelManager.getIns().getBuffById(_loc3_[_loc4_]));
            _loc2_.attributeV2 = this.time / 1000;
            BuffModelManager.getIns().createBuff([_loc3_[_loc4_]],null,1,player.userVo,null,null,-1,_loc2_);
            _loc4_++;
         }
      }
   }
}

