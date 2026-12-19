package viewers.entitys.weapons
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.SkillConfigVO;
   import modules.utils.CreateComponent;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class JinLunEntity extends MagicWeaponEntity
   {
      
      private var _rec:Rectangle;
      
      private var _mans:Vector.<RoleEntity> = new Vector.<RoleEntity>();
      
      private var pos:Vector2D;
      
      private var skc:SkillConfigVO;
      
      private var _masterPos:Vector2D;
      
      private var _masterHp:int;
      
      private var _masterMp:int;
      
      private var _over:Boolean;
      
      private var _using:Boolean;
      
      private var _speed:Vector2D;
      
      private var _skillEntity2:SkillEntity;
      
      private var _oldMaster:Entity;
      
      private var _oldMaxSpeed:Vec2;
      
      private var canRest:Boolean;
      
      private var cd:Number;
      
      public function JinLunEntity()
      {
         super();
      }
      
      override public function skill(param1:int) : void
      {
         if(_using)
         {
            if(GameFrame.time - this.cd < 1000)
            {
               CreateComponent.createAutoWarnBar("冷却中，请稍后",1);
               return;
            }
            onOver();
            return;
         }
         super.skill(param1);
      }
      
      override protected function onSkill() : void
      {
         _over = false;
         _using = true;
         if(_master)
         {
            _masterPos = _master.position.clone();
            _masterHp = _master.userVo.hp;
            _masterMp = _master.userVo.mp;
            _oldMaster = _master;
         }
         pos = this.position.clone();
         skc = _skillConfigVo.clone();
         skc.shootTime = 4000;
         _skillEntity = addSKillEntity("effect1_1",skc,pos,true,0,1,2,2,this.layerIndex,null);
         GameFrame.juggler.delayCall(onOver,4000);
         this.cd = GameFrame.time;
      }
      
      private function onOver() : void
      {
         var _loc1_:Vector2D = null;
         if(_using)
         {
            pos = _skillEntity.position.clone();
            if(_skillEntity)
            {
               _skillEntity.destory();
               _skillEntity = null;
            }
            _skillEntity2 = addSKillEntity("effect1_2",skc,pos,false,0,1,2,2,this.layerIndex,null);
            if(_master && _master.body && _oldMaster == _master)
            {
               canRest = true;
               if(_master.position.y > _masterPos.y)
               {
                  _masterPos.y -= 60;
               }
               _loc1_ = _masterPos.subtract(_master.position);
               _speed = _loc1_.divide(0.6);
               _speed = _speed.divide(3);
               _oldMaxSpeed = RoleEntity(_master).maxVelocity.copy();
               RoleEntity(_master).maxVelocity.setxy(Math.abs(_speed.x),Math.abs(_speed.y));
               _master.userVo.setHP(_masterHp);
               _master.userVo.setMP(_masterMp,false);
               GameFrame.juggler.delayCall(reSetMasterMaxVel,660,_master,_oldMaxSpeed);
            }
            else
            {
               canRest = false;
            }
         }
         _over = true;
         _using = false;
      }
      
      private function reSetMasterMaxVel(param1:RoleEntity, param2:Vec2) : void
      {
         if(param1)
         {
            param1.maxVelocity.setxy(0,param2.y);
         }
      }
      
      private function addeff1_2() : void
      {
      }
      
      override public function destory() : void
      {
         super.destory();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_skillEntity && _skillEntity.deleted)
         {
            _skillEntity = null;
         }
         if(_skillEntity2 && _skillEntity2.deleted)
         {
            _skillEntity2 = null;
         }
         if(_over && _master && _master.body && _skillEntity2 && _skillEntity2.body && canRest)
         {
            _master.body.velocity.x = _speed.x;
            _master.body.velocity.y = _speed.y;
         }
      }
   }
}

