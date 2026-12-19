package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.SkillModelManager;
   import models.skills.SkillControl;
   import models.vo.MonsterConfigVO;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3903 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      private var sks:Array = [];
      
      public function E3903()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.setLifeTime(this.userVo.configVo.param2.lifeTime || 5000);
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function getSkillConfigVo(param1:int) : SkillConfigVO
      {
         if(param1 == -1)
         {
            if(!_manConfigVo.skills["appearSkill"])
            {
               _manConfigVo.skills["appearSkill"] = SkillModelManager.getIns().getSkillConfigVOByID(MonsterConfigVO(this._manConfigVo).appearSkill).clone();
            }
            return _manConfigVo.skills["appearSkill"];
         }
         return super.getSkillConfigVo(param1);
      }
      
      override protected function onSetBleedBarY() : void
      {
         super.onSetBleedBarY();
         _bleedBar.y += 210;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         this.sks.push(_loc14_);
         return _loc14_;
      }
      
      override public function destory() : void
      {
         var _loc4_:int = 0;
         var _loc1_:SkillEntity = null;
         var _loc5_:int = 0;
         var _loc3_:SkillControl = null;
         super.destory();
         if(this.sks)
         {
            _loc4_ = 0;
            while(_loc4_ < this.sks.length)
            {
               _loc1_ = this.sks[_loc4_];
               if(_loc1_)
               {
                  _loc1_.destory();
               }
               _loc4_++;
            }
         }
         this.sks = null;
         var _loc2_:Array = this.skillControls.concat();
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            if(_loc3_)
            {
               _loc3_.destroy();
            }
            _loc5_++;
         }
      }
   }
}

