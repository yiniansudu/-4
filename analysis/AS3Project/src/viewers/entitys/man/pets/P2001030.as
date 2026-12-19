package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class P2001030 extends PetEntity
   {
      
      private var _effect1_1:SkillEntity;
      
      private var _effect1_2:SkillEntity;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skill2Enemys:Array;
      
      public function P2001030()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         this._skill2Enemys = null;
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      private function addskill2() : void
      {
         if(this.isDie || deleted)
         {
            return;
         }
         this.addSKillEntity(_skillConfigVo2.assetLink[0],_skillConfigVo2,this.position.clone(),true,this.userVo.campId);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(_effect1_1)
         {
            this.bodyPosition.x = _effect1_1.position.x;
            this.bodyPosition.y = _effect1_1.position.y - 50;
            updateDisplay();
            if(_effect1_1.hited)
            {
               _loc2_ = _skillConfigVo1.clone();
               _loc2_.shootTime = -1;
               _effect1_2 = addSKillEntity("effect1_2",_loc2_,this.position,false,this.userVo.campId);
               _effect1_1 = null;
            }
            if(_effect1_1 && _effect1_1.deleted)
            {
               _effect1_1 = null;
               toIdle();
            }
         }
         if(_effect1_2 && _effect1_2.deleted)
         {
            _effect1_2 = null;
            toIdle();
         }
         super.advanceTime(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Array = null;
         if(param1 == "effect1_1")
         {
            param3 = param3.clone();
         }
         else if(param1 == "effect2_1")
         {
            if(!this._skill2Enemys)
            {
               _loc15_ = BattleModelManager.getIns().getManInNearViewByX(this,[]);
               this._skill2Enemys = _loc15_;
               if(this._skill2Enemys.length > 0 && this._skill2Enemys.length < 2)
               {
                  this._skill2Enemys.push(this._skill2Enemys[0]);
               }
            }
            if(this._skill2Enemys)
            {
               if(this._skill2Enemys.length > 0)
               {
                  param3 = this._skill2Enemys.shift().position;
               }
            }
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect1_1")
         {
            _effect1_1 = _loc14_;
            _effect1_1.body.shapes.at(0).filter.collisionGroup = 128;
         }
         return _loc14_;
      }
   }
}

