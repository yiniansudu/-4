package viewers.entitys.horses
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class QZSWEntity extends HorseEntity
   {
      
      private var _effect1_1:SkillEntity;
      
      private var _effect1_2:SkillEntity;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function QZSWEntity()
      {
         super();
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         if(_effect1_1 && _effect1_1.body)
         {
            param1.x = _effect1_1.body.velocity.x;
            param1.y = _effect1_1.body.velocity.y;
            updateDisplay();
            maxVelocity.x = Math.abs(param1.x);
         }
         super.updateBodyVelocity(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(_effect1_1)
         {
            if(_effect1_1.deleted)
            {
               _effect1_1 = null;
               _loc2_ = _skillConfigVo1.clone();
               _loc2_.shootTime = -1;
               _effect1_2 = addSKillEntity("effect1_2",_loc2_,this.position,false,this.userVo.campId);
            }
            else
            {
               updateDisplay();
            }
         }
         if(_effect1_2)
         {
            if(_effect1_2.deleted)
            {
               _effect1_2 = null;
               toIdle();
            }
            else
            {
               this.bodyPosition.x = _effect1_2.position.x;
               this.bodyPosition.y = _effect1_2.position.y - 40;
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         if(_effect1_1)
         {
            _effect1_1.destory();
         }
         _effect1_1 = null;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Vector2D = null;
         var _loc17_:PlayerEntity = null;
         var _loc16_:Vector2D = null;
         if(param1 == "effect1_1")
         {
            _loc15_ = this.position.clone();
            _loc17_ = this.userVo.getHatredEntity();
            if(!_loc17_)
            {
               _loc17_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
            }
            if(_loc17_)
            {
               _loc15_ = _loc17_.position.clone();
            }
            _loc15_.x -= this.direction * 90;
            if(_loc15_.x <= BattleModelManager.getIns().viewPort.x + 50)
            {
               _loc15_.x = BattleModelManager.getIns().viewPort.x + 50;
            }
            else if(_loc15_.x >= BattleModelManager.getIns().viewPort.x + BattleModelManager.getIns().viewPort.width - 50)
            {
               _loc15_.x = BattleModelManager.getIns().viewPort.x + BattleModelManager.getIns().viewPort.width - 50;
            }
            _loc16_ = _loc15_.subtract(this.position);
         }
         param9 = this.layerIndex - 1;
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect1_1")
         {
            _effect1_1 = _loc14_;
            _effect1_1.body.shapes.at(0).filter.collisionGroup = this.body.shapes.at(0).filter.collisionGroup;
            _effect1_1.body.shapes.at(0).filter.collisionGroup = this.body.shapes.at(0).filter.collisionMask;
         }
         BattleMap.Ins.swapManLayerChild();
         return _loc14_;
      }
   }
}

