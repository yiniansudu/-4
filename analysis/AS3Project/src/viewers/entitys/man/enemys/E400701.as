package viewers.entitys.man.enemys
{
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class E400701 extends E400201
   {
      
      public function E400701()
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
            if(_loc3_)
            {
               BuffModelManager.getIns().createOtherBuf(this.userVo,_loc3_,param1);
            }
         }
      }
   }
}

