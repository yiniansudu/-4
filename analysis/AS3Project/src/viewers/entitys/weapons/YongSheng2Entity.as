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
   import models.vo.BuffVO;
   import models.vo.PetUserVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class YongSheng2Entity extends MagicWeaponEntity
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
      
      private var currHuDunBuff:BuffVO;
      
      private var toCheckBuff:Boolean;
      
      private var isNotAddBuff:Boolean;
      
      private var mybuffId:Number;
      
      private var needCheck:Boolean;
      
      private var _cd:int = 0;
      
      public function YongSheng2Entity()
      {
         super();
      }
      
      override public function skill(param1:int) : void
      {
         this.mybuffId = this.skillConfigVo.myBuff[0];
         if(this.currHuDunBuff && !this.currHuDunBuff.deleted && GameFrame.time - _cd >= 200)
         {
            BuffModelManager.getIns().updateBuffNow(this.currHuDunBuff,this.currHuDunBuff.config.time);
            this.isNotAddBuff = true;
            needCheck = false;
            if(this.effect1_1)
            {
               this.effect1_1.destory();
               this.effect1_1 = null;
            }
         }
         super.skill(param1);
         _cd = GameFrame.time;
      }
      
      override protected function onSkill() : void
      {
         var _loc4_:int = 0;
         this.isNotAddBuff = false;
         needCheck = true;
         GameFrame.juggler.delayCall(this.aaa2,330);
         var _loc2_:Number = 1 + this.userVo.level * 0.1;
         _loc2_ *= 1000;
         var _loc1_:Array = [490003];
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc1_[_loc4_] = _loc1_[_loc4_] * 100 + this.userVo.level;
            _loc4_++;
         }
         this.toCheckBuff = true;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.y += -81;
         _mans = [];
         this.cdFrame = 0;
         GameFrame.juggler.delayCall(this.createCamp1,858,_loc3_,["effect1_3"],[0,0],1);
         GameFrame.juggler.delayCall(this.createCamp1,330,_loc3_,["effect1_2","effect1_4"],[0,0],1);
         GameFrame.juggler.delayCall(this.createCamp1,462,_loc3_,["effect1_2","effect1_4"],[0,0],-1);
         GameFrame.juggler.delayCall(this.createCamp1,462,_loc3_,["effect1_2","effect1_4"],[0,0],1);
         GameFrame.juggler.delayCall(this.createCamp1,594,_loc3_,["effect1_2","effect1_4"],[0,0],-1);
         GameFrame.juggler.delayCall(this.createCamp1,726,_loc3_,["effect1_2","effect1_4"],[0,0],1);
      }
      
      private function aaa2() : void
      {
         var _loc2_:SkillConfigVO = this.skillConfigVo.clone();
         _loc2_.arrow = 0;
         _loc2_.shootTime = 2772;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.y += -81;
         var _loc1_:SkillEntity = this.addSKillEntity("effect1_1",_loc2_,_loc3_,true,this.userVo.campId);
         this.effect1_1 = _loc1_;
         this.effect1_1_pos = _loc3_;
      }
      
      private function aaa1() : void
      {
      }
      
      private function createCamp1(param1:Vector2D, param2:Array, param3:Array, param4:int) : void
      {
         var _loc5_:PetUserVO = null;
         if(this.isNotAddBuff)
         {
            return;
         }
         this.createRole(param2,param1,this._master,param3,param4);
         try
         {
            _loc5_ = this._master.userVo.currentPet as PetUserVO;
            if(!_loc5_)
            {
            }
         }
         catch(error:Error)
         {
         }
      }
      
      override public function follow(param1:Entity) : void
      {
         super.follow(param1);
         needCheck = true;
         if(!this.currHuDunBuff && mybuffId > 0)
         {
            this.currHuDunBuff = BuffModelManager.getIns().getManBuffById(param1.userVo.entitieId,mybuffId);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc6_:Boolean = false;
         var _loc4_:CarBase = null;
         var _loc3_:Vector2D = null;
         var _loc2_:SkillEntity = null;
         _loc4_ = null;
         _loc2_ = null;
         var _loc7_:Array = null;
         super.advanceTime(param1);
         if(this.currHuDunBuff)
         {
            if(this.currHuDunBuff.deleted)
            {
               _loc6_ = false;
               if(this.currHuDunBuff.currTime >= this.currHuDunBuff.config.time)
               {
                  _loc6_ = true;
               }
               if(this.currHuDunBuff.value <= 0)
               {
                  _loc6_ = true;
               }
               if(_loc6_)
               {
                  this.releaseSkc(this.skillConfigVo.subs[0],true,this._master.position.clone());
               }
               this.currHuDunBuff = null;
            }
            else
            {
               needCheck = false;
            }
         }
         else if(needCheck)
         {
            if(!this.currHuDunBuff && mybuffId > 0 && skillConfigVo.nowCD > 0)
            {
               this.currHuDunBuff = BuffModelManager.getIns().getManBuffById(_master.userVo.entitieId,mybuffId);
            }
         }
         var _loc5_:* = -1;
         var _loc8_:int = 0;
         while(_loc8_ < this.cars.length)
         {
            _loc4_ = cars[_loc8_][0];
            _loc4_.advanceTime(param1 / 1000);
            _loc3_ = new Vector2D(_loc4_.end.x,_loc4_.end.y - 30);
            if(cars[_loc8_][2])
            {
               _loc3_ = cars[_loc8_][2].position.clone();
               _loc3_.y -= 30;
            }
            _loc4_.arrive(_loc3_);
            _loc2_ = cars[_loc8_][1];
            if(cars[_loc8_][2])
            {
               if(cars[_loc8_][2].isDie)
               {
                  _loc4_.end.y = -200;
               }
            }
            else
            {
               _loc4_.end.y = -200;
            }
            if(_loc2_.body)
            {
               _loc2_.body.rotation = _loc4_.Velocity.angle;
               _loc2_.body.position.setxy(_loc4_.Position.x,_loc4_.Position.y);
            }
            else
            {
               _loc5_ = _loc8_;
            }
            _loc8_++;
         }
         if(_loc5_ != -1)
         {
            this.cars.splice(_loc5_,1);
         }
         _loc8_ = 0;
         _loc5_ = -1;
         while(_loc8_ < this.cars2.length)
         {
            _loc4_ = cars2[_loc8_][0];
            _loc2_ = cars2[_loc8_][1];
            if(this.isNotAddBuff)
            {
               _loc8_++;
               _loc2_.destory();
               _loc4_.Destroy();
            }
            else
            {
               _loc4_.advanceTime(param1 / 1000);
               _loc7_ = cars2[_loc8_][3];
               if(_loc2_.body && cars2[_loc8_][2] != _master)
               {
                  _loc2_.body.userData.data.data.father = this._master;
                  _loc4_.end = cars2[_loc8_][2].position;
               }
               _loc4_.seek(new Vector2D(_loc4_.end.x + _loc7_[0],_loc4_.end.y - 30 + _loc7_[1]));
               if(_loc2_.body)
               {
                  _loc2_.body.rotation = _loc4_.Velocity.angle;
                  _loc2_.body.position.setxy(_loc4_.Position.x,_loc4_.Position.y);
               }
               else
               {
                  _loc5_ = _loc8_;
               }
               _loc8_++;
            }
         }
         if(this.isNotAddBuff)
         {
            _loc8_++;
            this.cars2.length = 0;
         }
         if(_loc5_ != -1)
         {
            this.cars2.splice(_loc5_,1);
         }
      }
      
      private function createRole(param1:Array, param2:Vector2D, param3:Entity, param4:Array, param5:int) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc10_:SkillConfigVO = this.skillConfigVo.clone();
         _loc10_.arrow = 1;
         _loc10_.shootThrough = 0;
         _loc10_.x = 0;
         _loc10_.y = 0;
         _loc10_.shootTime = 8000;
         _loc10_.assetLink = param1;
         var _loc9_:CarBase = new CarBase();
         _loc9_.Position = new Vector2D(param2.x + param5 * _loc10_.x,param2.y + _loc10_.y);
         _loc9_.MaxSpeed = 1500;
         _loc9_.Velocity = new Vector2D(200 * param5,0);
         _loc9_.MaxForce = 50;
         _loc9_.mass = 1;
         _loc9_.end = param3.position;
         var _loc6_:SkillEntity = this.addSKillEntity(param1[0],_loc10_,param2,true,1);
         var _loc8_:Body = _loc6_.body;
         var _loc7_:BodyUserData = _loc8_.userData.data;
         _loc7_.gameObject = this;
         _loc7_.data = {
            "father":param3,
            "type":"ban"
         };
         _loc8_.shapes.at(0).sensorEnabled = true;
         _loc8_.shapes.at(0).filter.sensorGroup = 1048576;
         _loc8_.shapes.at(0).filter.sensorMask = 1 | 2;
         this.cars2.push([_loc9_,_loc6_,param3,param4]);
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
         var _loc5_:int = 0;
         var _loc3_:SkillEntity = null;
         if(param1 && param1.entity && param2 && param2.data.type == "ban")
         {
            if(param1.entity is RoleEntity == false)
            {
               return;
            }
            if(param1.entity == param2.data.father)
            {
               _loc4_ = this.getRoleBuff();
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc4_[_loc5_] = _loc4_[_loc5_] * 100 + this.userVo.level;
                  _loc5_++;
               }
               _loc3_ = param2.entity;
               if(_loc3_ && _loc3_.skillConfigVo && _loc3_.skillConfigVo.assetLink.length > 1)
               {
                  _loc3_.toIdle();
               }
               else
               {
                  _loc3_.destory();
               }
               if(this.cars2.length == 1)
               {
                  BuffModelManager.getIns().createBuff([9901001],null,1,param1.entity.userVo,this.userVo);
                  addBombBuff();
               }
            }
         }
      }
      
      protected function getRoleBuff() : Array
      {
         return [490003];
      }
      
      private function addBombBuff() : void
      {
      }
      
      public function OnSensorExit(param1:Object) : void
      {
      }
   }
}

