package viewers.entitys.man.enemys
{
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class E400501 extends E400201
   {
      
      public function E400501()
      {
         super();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc3_:UserVO = null;
         var _loc2_:PlayerEntity = null;
         if(isKillBySelf == false)
         {
            _loc2_ = this.userVo.getHatredEntity();
            if(_loc2_)
            {
               _loc3_ = _loc2_.userVo;
            }
            else if(!_loc2_)
            {
               _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(_attackUserVo.entitieId) as PlayerEntity;
               if(_loc2_)
               {
                  _loc3_ = _loc2_.userVo;
               }
            }
            if(!_loc3_)
            {
               return;
            }
            BuffModelManager.getIns().createOtherBuf(this.userVo,_loc3_,param1);
         }
      }
   }
}

