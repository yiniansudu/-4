package viewers.entitys.man.skills.wk2
{
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class W2e5 extends SkillEntity
   {
      
      private var currframe:int = 0;
      
      private var _huhp:Number = 0;
      
      private var _created:Boolean;
      
      public function W2e5(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function checkMyBuff() : void
      {
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc4_:PlayerEntity = null;
         super.attacked(param1,param2,param3);
         if(nowAnimation && nowAnimation.currentFrame != currframe)
         {
            currframe = nowAnimation.currentFrame;
            _loc4_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.entitieId) as PlayerEntity;
            if(_loc4_ && !_loc4_.buff_addhp_hu_dunVo36)
            {
               createMyBuffBySkillConfigVo(skillConfigVo);
            }
            if(_loc4_)
            {
               if(_loc4_.buff_addhp_hu_dunVo36)
               {
                  _loc4_.buff_addhp_hu_dunVo36.time = 0;
                  _huhp = _loc4_.buff_addhp_hu_dunVo36.config.attributeV1;
                  if(_loc4_.getHuDunhp36() >= _loc4_.buff_addhp_hu_dunVo36.config.attributeV2)
                  {
                     _huhp = 0;
                  }
                  _loc4_.updateFreeHuDun36(true,_huhp);
               }
            }
         }
      }
   }
}

