package viewers.entitys.horses
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class BaiHuEntity extends HorseEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo31:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function BaiHuEntity()
      {
         super();
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = _skillConfigVo;
         }
      }
      
      override protected function skill3() : void
      {
         var _loc3_:PlayerEntity = null;
         var _loc4_:int = 0;
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length == 0)
         {
            _loc3_ = this.userVo.getHatredEntity();
            if(_loc3_)
            {
               _loc1_.push(_loc3_);
            }
         }
         var _loc2_:Array = _loc1_.concat();
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            _loc3_ = null;
            if(_loc2_.length > 0)
            {
               _loc3_ = _loc2_.shift();
            }
            else if(_loc1_.length > 0)
            {
               _loc2_ = _loc1_.concat();
               _loc3_ = _loc2_.shift();
            }
            GameFrame.juggler.delayCall(addeffect3_1,800 * (_loc4_ - 1) + 231,_loc3_);
            _loc4_++;
         }
      }
      
      private function addeffect3_1(param1:PlayerEntity) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:SkillConfigVO = _skillConfigVo3.clone();
         var _loc4_:Vector2D = this.position.clone();
         _loc4_.y = this.position.y - 590;
         _loc4_.x = this.position.x + this.direction * 200;
         if(param1)
         {
            _loc4_.x = param1.position.x;
         }
         var _loc2_:SkillEntity = addSKillEntity("effect3_1",_loc3_,_loc4_,true,this.userVo.campId);
         _loc2_.updateDirection(1);
      }
   }
}

