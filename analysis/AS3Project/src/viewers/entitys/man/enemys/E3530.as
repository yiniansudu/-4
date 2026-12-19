package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.ManConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.RoleEntity;
   
   public class E3530 extends LZEntity
   {
      
      private var devLocal__time:Number = 0;
      
      private var _buffed:Boolean;
      
      public function E3530()
      {
         super();
      }
      
      override public function buildFromVO(param1:UserVO, param2:ManConfigVO) : void
      {
         super.buildFromVO(param1,param2);
         this.userVo.canNotAddBuff = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.advanceTime(param1);
         devLocal__time += param1;
         if(devLocal__time >= 1000)
         {
            devLocal__time -= 1000;
            _loc2_ = -this.userVo.hpMax * 0.025;
            this.userVo.updateHP(_loc2_,false);
         }
      }
      
      override public function toDie() : void
      {
         var _loc1_:Vector.<ICollide> = undefined;
         var _loc2_:int = 0;
         if(_buffed == false)
         {
            _buffed = true;
            createMyBuffBySkillConfigVo(dieSkillConfigVo);
            _loc1_ = BattleModelManager.getIns().getCamp1();
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(RoleEntity(_loc1_[_loc2_]))
               {
                  BuffModelManager.getIns().createOtherBuf(this.userVo,RoleEntity(_loc1_[_loc2_]).userVo,dieSkillConfigVo);
               }
               _loc2_++;
            }
         }
         super.toDie();
      }
   }
}

