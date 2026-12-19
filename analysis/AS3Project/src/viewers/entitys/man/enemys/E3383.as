package viewers.entitys.man.enemys
{
   import models.managers.BuffModelManager;
   import models.vo.ManConfigVO;
   import models.vo.UserVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3383 extends MonsterEntity
   {
      
      private var _parentIn:Boolean = false;
      
      private var _dtime:Number = 0;
      
      public function E3383()
      {
         super();
      }
      
      override public function buildFromVO(param1:UserVO, param2:ManConfigVO) : void
      {
         param1.canNotAddBuff = true;
         super.buildFromVO(param1,param2);
      }
      
      override public function onCreateAfter() : void
      {
         this.userVo.canNotAddBuff = true;
         super.onCreateAfter();
         this.setLayerIndex(1100);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(skillConfigVo)
         {
            skillConfigVo.level = -2;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         checkParentIn();
         if(_parentIn)
         {
            _dtime += param1;
            if(_dtime >= 2000)
            {
               _dtime = 0;
               BuffModelManager.getIns().createBuff([8007501],[],1,_parent.userVo,null);
            }
         }
         super.advanceTime(param1);
      }
      
      private function checkParentIn() : void
      {
         _parentIn = false;
         if(_parent && _parent.isDie == false)
         {
            if(_parent.position.x - this.position.x < 400)
            {
               _parentIn = true;
            }
         }
         if(_parentIn == false)
         {
            _dtime = 2000;
         }
      }
   }
}

