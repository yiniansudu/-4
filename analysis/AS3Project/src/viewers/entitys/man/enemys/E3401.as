package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3401 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _child:Entity;
      
      public function E3401()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector.<ICollide> = undefined;
         var _loc4_:int = 0;
         var _loc2_:RoleEntity = null;
         if(_child && _child.deleted)
         {
            _child = null;
            BuffModelManager.getIns().delByconfigId2(32000101);
            _loc3_ = BattleModelManager.getIns().getCamp1();
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc4_] as RoleEntity;
               if(_loc2_)
               {
                  if(_loc2_.userVo.buff_cannot_equip)
                  {
                     _loc2_.userVo.buff_cannot_equip = null;
                     if(_loc2_.userVo.type == "role")
                     {
                        _loc2_.userVo.refreshRole();
                     }
                  }
               }
               _loc4_++;
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeffect21,825);
      }
      
      private function addeffect21() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo2;
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x + this.screenRange.width + 100,this.position.y);
         addSKillEntity("effect2_1",_loc1_,_loc2_,true,this.userVo.campId,1,2,2,-1,null,-1);
         _loc2_ = _loc2_.clone();
         _loc2_.x = this.screenRange.x - 100;
         addSKillEntity("effect2_1",_loc1_,_loc2_,true,this.userVo.campId,1,2,2,-1,null,1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_child)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      override public function addSon(param1:Entity) : void
      {
         if(_child)
         {
            return;
         }
         _child = param1;
         super.addSon(param1);
      }
      
      override protected function onDie() : void
      {
         if(_child)
         {
            MonsterEntity(_child).goToDie();
         }
         super.onDie();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

