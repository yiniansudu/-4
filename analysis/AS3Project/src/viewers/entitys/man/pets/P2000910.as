package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000910 extends PetEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _eff2Bati:Boolean;
      
      public function P2000910()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         _eff2Bati = false;
         if(_effect2_1 && _actionState == 41)
         {
            if(_effect2_1.deleted)
            {
               _effect2_1 = null;
               toIdle();
            }
            else
            {
               _eff2Bati = true;
               this.bodyPosition.x = _effect2_1.bodyPosition.x;
               this.bodyPosition.y = _effect2_1.bodyPosition.y - 40;
            }
         }
      }
      
      override public function getIsBaTi() : Boolean
      {
         if(_eff2Bati)
         {
            return true;
         }
         return super.getIsBaTi();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function onHurt() : void
      {
         if(_effect2_1)
         {
            _effect2_1.destory();
         }
         _effect2_1 = null;
         super.onHurt();
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 10, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillConfigVO = null;
         var _loc15_:int = 0;
         if(param1 == "attack1_1")
         {
            _effect2_1 = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param7 = 80,param9);
            _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
            _effect2_1.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400 | 0x0100;
            return _effect2_1;
         }
         if(param1 == "effect1_1")
         {
            _loc15_ = 1;
            while(_loc15_ <= 2)
            {
               _loc14_ = param2.clone();
               _loc14_.shootSpeedY = -_loc15_ * 50;
               super.addSKillEntity(param1,_loc14_,param3,param4,param5,param6,param7,param8,param9);
               _loc15_++;
            }
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
   }
}

