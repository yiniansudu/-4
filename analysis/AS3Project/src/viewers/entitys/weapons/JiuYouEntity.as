package viewers.entitys.weapons
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import com.wdcgame.steering.CarBase;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BodyUserData;
   import models.vo.HorseVO;
   import models.vo.PetUserVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class JiuYouEntity extends MagicWeaponEntity
   {
      
      private var releaseMc:MovieClip;
      
      private var _ready:Boolean;
      
      private var _ind:int;
      
      private var ca:Class;
      
      private var cars:Array = [];
      
      private var cars2:Array = [];
      
      private var effect1_1:SkillEntity;
      
      private var cdFrame:int = 0;
      
      private var effect1_1_pos:Vector2D;
      
      private var _mans:Array = [];
      
      public function JiuYouEntity()
      {
         super();
      }
      
      override public function skill(param1:int) : void
      {
         super.skill(param1);
      }
      
      override protected function onSkill() : void
      {
         var _loc2_:SkillConfigVO = this.skillConfigVo.clone();
         _loc2_.arrow = 0;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += this._master.direction * 200;
         var _loc1_:SkillEntity = this.addSKillEntity("effect1_1",_loc2_,_loc3_,false,this.userVo.campId);
         this.effect1_1 = _loc1_;
         this.effect1_1_pos = _loc3_;
         _mans = [];
         this.cdFrame = 0;
         GameFrame.juggler.delayCall(this.createCamp1,495,_loc3_);
      }
      
      private function createCamp1(param1:Vector2D) : void
      {
         var _loc3_:PetUserVO = null;
         var _loc2_:Entity = null;
         var _loc4_:HorseVO = null;
         var _loc5_:Entity = null;
         this.createRole(param1,this._master);
         try
         {
            _loc3_ = this._master.userVo.currentPet as PetUserVO;
            if(_loc3_)
            {
               _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(_loc3_.entitieId);
               this.createRole(param1,_loc2_);
            }
            else
            {
               _loc4_ = this._master.userVo as HorseVO;
               if(_loc4_ && _loc4_.parent && _loc4_.parent.currentPet)
               {
                  _loc5_ = BattleModelManager.getIns().getPlayerByEntityId(_loc4_.parent.currentPet.entitieId);
                  if(_loc5_)
                  {
                     this.createRole(param1,_loc5_);
                  }
               }
            }
         }
         catch(error:Error)
         {
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc5_:CarBase = null;
         var _loc4_:Vector2D = null;
         var _loc2_:SkillEntity = null;
         _loc5_ = null;
         _loc2_ = null;
         super.advanceTime(param1);
         if(this.effect1_1)
         {
            this.cdFrame--;
            if(this.effect1_1.isDie == false && this.effect1_1.deleted == false)
            {
               if(this.cdFrame <= 0)
               {
                  this.cdFrame = 5;
                  _loc3_ = this.getPos();
                  if(_loc3_.length > 0)
                  {
                     this.createMonster(this.effect1_1_pos,_loc3_[0]);
                  }
               }
            }
            else
            {
               this.effect1_1 = null;
            }
         }
         var _loc6_:int = -1;
         var _loc7_:int = 0;
         while(_loc7_ < this.cars.length)
         {
            _loc5_ = cars[_loc7_][0];
            _loc5_.advanceTime(param1 / 1000);
            _loc4_ = new Vector2D(_loc5_.end.x,_loc5_.end.y - 30);
            if(cars[_loc7_][2])
            {
               _loc4_ = cars[_loc7_][2].position.clone();
               _loc4_.y = _loc4_.y - 30;
            }
            _loc5_.arrive(_loc4_);
            _loc2_ = cars[_loc7_][1];
            if(cars[_loc7_][2])
            {
               if(cars[_loc7_][2].isDie)
               {
                  _loc5_.end.y = -200;
               }
            }
            else
            {
               _loc5_.end.y = -200;
            }
            if(_loc2_.body)
            {
               _loc2_.body.rotation = _loc5_.Velocity.angle;
               _loc2_.body.position.setxy(_loc5_.Position.x,_loc5_.Position.y);
            }
            else
            {
               _loc6_ = _loc7_;
            }
            _loc7_++;
         }
         if(_loc6_ != -1)
         {
            this.cars.splice(_loc6_,1);
         }
         _loc7_ = 0;
         _loc6_ = -1;
         while(_loc7_ < this.cars2.length)
         {
            _loc5_ = cars2[_loc7_][0];
            _loc5_.advanceTime(param1 / 1000);
            _loc5_.seek(new Vector2D(_loc5_.end.x,_loc5_.end.y - 30));
            _loc2_ = cars2[_loc7_][1];
            if(_loc2_.body)
            {
               _loc2_.body.rotation = _loc5_.Velocity.angle;
               _loc2_.body.position.setxy(_loc5_.Position.x,_loc5_.Position.y);
            }
            else
            {
               _loc6_ = _loc7_;
            }
            _loc7_++;
         }
         if(_loc6_ != -1)
         {
            this.cars2.splice(_loc6_,1);
         }
      }
      
      private function createRole(param1:Vector2D, param2:Entity) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc7_:SkillConfigVO = this.skillConfigVo.clone();
         _loc7_.arrow = 1;
         _loc7_.shootThrough = 0;
         _loc7_.x = 30;
         _loc7_.y = -46;
         _loc7_.shootTime = 8000;
         var _loc6_:CarBase = new CarBase();
         _loc6_.Position = new Vector2D(param1.x + -this.direction * _loc7_.x,param1.y + _loc7_.y);
         _loc6_.MaxSpeed = 1300;
         _loc6_.Velocity = new Vector2D(200 * -this.direction,0);
         _loc6_.MaxForce = 50;
         _loc6_.mass = 1;
         _loc6_.end = param2.position;
         var _loc3_:SkillEntity = this.addSKillEntity("ef_zhidan2",_loc7_,param1,true,1);
         var _loc5_:Body = _loc3_.body;
         var _loc4_:BodyUserData = _loc5_.userData.data;
         _loc4_.gameObject = this;
         _loc4_.data = {
            "father":param2,
            "type":"ban"
         };
         _loc5_.shapes.at(0).sensorEnabled = true;
         _loc5_.shapes.at(0).filter.sensorGroup = 1048576;
         _loc5_.shapes.at(0).filter.sensorMask = 1 | 2;
         this.cars2.push([_loc6_,_loc3_]);
      }
      
      private function createMonster(param1:Vector2D, param2:PlayerEntity) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc7_:SkillConfigVO = this.skillConfigVo.clone();
         _loc7_.arrow = 1;
         _loc7_.x = 30;
         _loc7_.y = -12;
         _loc7_.shootThrough = 0;
         _loc7_.shootTime = 5000;
         var _loc6_:CarBase = new CarBase();
         _loc6_.Position = new Vector2D(param1.x + this.direction * _loc7_.x,param1.y + _loc7_.y);
         _loc6_.MaxSpeed = 800;
         _loc6_.Velocity = new Vector2D(this.direction * 200,0);
         _loc6_.MaxForce = 50;
         _loc6_.mass = 1;
         _loc6_.end = param2.position.clone();
         var _loc3_:SkillEntity = this.addSKillEntity("ef_zhidan1",_loc7_,param1,true,this.userVo.campId,1,2,2,-1,null,this.direction);
         var _loc5_:Body = _loc3_.body;
         var _loc4_:BodyUserData = _loc5_.userData.data;
         _loc4_.gameObject = this;
         _loc4_.data = {"type":"monster"};
         _loc5_.shapes.at(0).sensorEnabled = true;
         _loc5_.shapes.at(0).filter.sensorGroup = 1048576;
         _loc5_.shapes.at(0).filter.sensorMask = 1 | 2;
         this.cars.push([_loc6_,_loc3_,param2]);
      }
      
      private function getPos() : Array
      {
         var _loc3_:Entity = null;
         var _loc2_:* = null;
         var _loc1_:* = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         if(this.userVo.campId == 2)
         {
            _loc5_ = BattleModelManager.getIns().getCamp1();
         }
         var _loc4_:Array = [];
         _loc6_ = 0;
         for(; _loc6_ < _loc5_.length; _loc6_++)
         {
            _loc3_ = _loc5_[_loc6_] as Entity;
            if(!(!_loc3_ || _loc3_ is RoleEntity == false))
            {
               if(_loc3_ is RoleEntity)
               {
                  if(_loc3_.isDie || _loc3_.Enabled == false || _loc3_.isHide)
                  {
                     continue;
                  }
               }
               if(_loc3_ && _mans.indexOf(_loc3_) == -1)
               {
                  _loc4_.push(_loc3_);
                  _mans.push(_loc3_);
                  break;
               }
            }
         }
         return _loc4_;
      }
      
      public function OnSensorEnter(param1:Object) : void
      {
      }
      
      public function OnSensorEnter2(param1:Object, param2:Object) : void
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:SkillEntity = null;
         var _loc7_:int = 0;
         _loc3_ = null;
         var _loc5_:RoleEntity = null;
         _loc4_ = null;
         _loc6_ = 0;
         if(param1 && param1.entity && param2 && param2.data.type == "ban")
         {
            if(param1.entity is RoleEntity == false)
            {
               return;
            }
            if(param1.entity == param2.data.father)
            {
               _loc4_ = this.getRoleBuff();
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc4_[_loc6_] = _loc4_[_loc6_] * 100 + this.userVo.level;
                  _loc6_++;
               }
               BuffModelManager.getIns().createBuff(_loc4_,null,1,param1.entity.userVo,this.userVo);
               _loc3_ = param2.entity;
               _loc3_.destory();
            }
         }
         if(param1 && param1.entity && param2 && param2.data.type == "monster")
         {
            if(param1.entity is RoleEntity == false)
            {
               return;
            }
            if(param1.entity.userVo.campId == this._master.userVo.campId)
            {
               return;
            }
            _loc7_ = 0;
            while(_loc7_ < this.cars.length)
            {
               _loc3_ = cars[_loc7_][1];
               _loc5_ = cars[_loc7_][2] as RoleEntity;
               if(_loc3_ == param2.entity && _loc5_ == param1.entity)
               {
                  _loc4_ = this.getMonsterBuff();
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     _loc4_[_loc6_] = _loc4_[_loc6_] * 100 + this.userVo.level;
                     _loc6_++;
                  }
                  BuffModelManager.getIns().createBuff(_loc4_,null,1,param1.entity.userVo,this.userVo);
                  _loc3_.destory();
                  this.cars.splice(_loc7_,1);
                  break;
               }
               _loc7_++;
            }
         }
      }
      
      protected function getRoleBuff() : Array
      {
         return [230013,80163];
      }
      
      protected function getMonsterBuff() : Array
      {
         return [230014,80164];
      }
      
      public function OnSensorExit(param1:Object) : void
      {
      }
   }
}

