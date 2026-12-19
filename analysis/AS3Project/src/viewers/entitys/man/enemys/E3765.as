package viewers.entitys.man.enemys
{
   import flash.geom.Point;
   import models.managers.BuffModelManager;
   import models.vo.AttackInfoVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3765 extends MonsterEntity
   {
      
      private var _son:E3766;
      
      private var _followOffset:Point;
      
      public function E3765()
      {
         super();
         this._maxAttak = 42;
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(param1 == 72 || param1 == 73 || param1 == 74)
         {
            if(_son)
            {
               _son.updateDirection(this.direction);
               _son.toAttack(param1);
            }
         }
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         var _loc1_:SkillConfigVO = new SkillConfigVO();
         _loc1_.summonMonster = 3766;
         _loc1_.summonCoord = new Point(-100,0);
         _loc1_.summonBuff = [];
         _loc1_.summonBuff_old = [];
         _followOffset = new Point(-100,0);
         this.checkZhaoHuan(_loc1_);
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override protected function onSetAttackInfo(param1:AttackInfoVO) : void
      {
         var _loc5_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:Number = NaN;
         super.onSetAttackInfo(param1);
         if(RoleConfigVO(this.manConfigVo).param2)
         {
            _loc5_ = RoleConfigVO(this.manConfigVo).param2.attackedRemoveBuff;
            if(param1 && param1.attSkill)
            {
               _loc3_ = _loc5_.skillId || [];
               if(_loc3_.indexOf(param1.attSkill.id) > -1)
               {
                  _loc4_ = _loc5_.buffIds;
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     _loc2_ = Number(_loc4_[_loc6_]);
                     BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_loc2_);
                     _loc6_++;
                  }
               }
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _son = param1 as E3766;
         if(_son)
         {
            _son.Follow(this,_followOffset);
         }
      }
      
      override public function destory() : void
      {
         if(_son)
         {
            try
            {
               _son.goToDie();
            }
            catch(error:Error)
            {
            }
            _son = null;
         }
         super.destory();
      }
   }
}

