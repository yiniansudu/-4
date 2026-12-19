package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3633_4;
   
   public class E3633 extends MonsterEntity
   {
      
      private var _sonPos:Number;
      
      private var _skillConfigVo4:Object;
      
      private var _canNots:Array = [];
      
      private var _effect4AutoDestroy:Boolean;
      
      public function E3633()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         var _loc2_:SkillConfigVO = this.skillConfigVo;
         var _loc1_:Number = 1353;
         GameFrame.juggler.delayCall(skill2_1,_loc1_,_loc2_);
         _loc1_ = 2310;
         GameFrame.juggler.delayCall(skill2_1,_loc1_,_loc2_);
      }
      
      private function skill2_1(param1:SkillConfigVO) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         this.addSKillEntity(param1.assetLink[0],param1,this.position,true,this.userVo.campId);
      }
      
      override protected function skill4() : void
      {
         _effect4AutoDestroy = true;
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = this.skillConfigVo;
         }
      }
      
      private function skill4_1(param1:SkillConfigVO) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         this.addSKillEntity(param1.assetLink[0],param1,this.position,true,this.userVo.campId);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:* = null;
         var _loc12_:int = 0;
         var _loc6_:SkillEntity = null;
         var _loc3_:Rectangle = null;
         var _loc5_:Vector.<ICollide> = undefined;
         var _loc9_:int = 0;
         var _loc8_:RoleEntity = null;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         _loc10_ = 0;
         super.advanceTime(param1);
         var _loc11_:Boolean = false;
         var _loc7_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2Att();
         _loc12_ = 0;
         while(_loc12_ < _loc7_.length)
         {
            _loc6_ = _loc7_[_loc12_] as SkillEntity;
            if(_loc6_ && _loc6_.effName == "effect4_2")
            {
               _loc11_ = true;
               _loc3_ = new Rectangle(_loc6_.position.x - 150,_loc6_.position.y - 40,300,400);
               _loc5_ = BattleModelManager.getIns().getCamp1();
               _loc9_ = 0;
               while(_loc9_ < _loc5_.length)
               {
                  _loc8_ = _loc5_[_loc9_] as RoleEntity;
                  if(_loc8_)
                  {
                     if(_loc3_.contains(_loc8_.position.x,_loc8_.position.y))
                     {
                        if(this._canNots.indexOf(_loc8_) == -1)
                        {
                           _loc8_.userVo.canAddHp = false;
                           _loc8_.userVo.canAddMp = false;
                           _loc8_.setYun(true);
                           _loc8_.canManual = false;
                           _loc8_.canuseMagic = true;
                           this._canNots.push(_loc8_);
                        }
                     }
                     else
                     {
                        _loc4_ = this._canNots.indexOf(_loc8_);
                        if(_loc4_ > -1)
                        {
                           _loc8_.userVo.canAddHp = true;
                           _loc8_.userVo.canAddMp = true;
                           _loc8_.setYun(false);
                           _loc8_.canManual = true;
                           _loc8_.canuseMagic = false;
                           this._canNots.splice(_loc4_,1);
                        }
                     }
                  }
                  _loc9_++;
               }
               break;
            }
            _loc12_++;
         }
         if(_loc11_ == false)
         {
            _loc10_ = _canNots.length - 1;
            while(_loc10_ >= 0)
            {
               if(_canNots[_loc10_].isDie || _canNots[_loc10_].deleted)
               {
                  _canNots.splice(_loc10_,1);
               }
               _loc10_--;
            }
            _loc10_ = 0;
            while(_loc10_ < _canNots.length)
            {
               _canNots[_loc10_].userVo.canAddHp = true;
               _canNots[_loc10_].userVo.canAddMp = true;
               _canNots[_loc10_].setYun(false);
               _canNots[_loc10_].canManual = true;
               _canNots[_loc10_].canuseMagic = true;
               if(this._effect4AutoDestroy)
               {
                  _canNots[_loc10_].userVo.updateHP(-_canNots[_loc10_].userVo.hpMax * 0.25,true);
               }
               _loc10_++;
            }
            if(_canNots.length > 0 && this._effect4AutoDestroy)
            {
               this.userVo.updateHP(this.userVo.hpMax * 0.1,true);
            }
            _canNots.length = 0;
         }
      }
      
      override public function collided(param1:ICollide, param2:ICollide) : void
      {
         var _loc3_:SkillEntity = null;
         var _loc4_:MagicweaponVo = null;
         var _loc6_:Vector.<ICollide> = undefined;
         var _loc7_:int = 0;
         var _loc5_:SkillEntity = null;
         super.collided(param1,param2);
         if(param2 == this)
         {
            _loc3_ = param1 as SkillEntity;
            if(_loc3_ && _loc3_.userVo)
            {
               _loc4_ = ItemVoManager.getIns().getMagicweaponVoById(_loc3_.userVo.charID);
               if(_loc4_ && _loc4_.classType == "ZuDIan")
               {
                  _loc6_ = BattleModelManager.getIns().getCamp2Att();
                  _loc7_ = 0;
                  while(_loc7_ < _loc6_.length)
                  {
                     _loc5_ = _loc6_[_loc7_] as SkillEntity;
                     if(_loc5_ && _loc5_.effName == "effect4_2")
                     {
                        this._effect4AutoDestroy = false;
                        _loc5_.destory();
                        break;
                     }
                     _loc7_++;
                  }
               }
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc18_:PlayerEntity = null;
         var _loc15_:Vector2D = null;
         var _loc19_:Vector2D = null;
         var _loc17_:Vector2D = null;
         var _loc14_:Number = NaN;
         var _loc16_:Number = NaN;
         _loc18_ = null;
         _loc15_ = null;
         _loc19_ = null;
         _loc17_ = null;
         _loc14_ = NaN;
         if(param1 == "effect4_1")
         {
            param10 = Skill3633_4;
            param2 = param2.clone();
            _loc18_ = this.getPlayer();
            if(!_loc18_)
            {
               _loc18_ = this.userVo.getHatredEntity();
            }
            _loc15_ = this.position.clone();
            _loc15_.y = _loc15_.y - 350;
            if(_loc18_)
            {
               _loc15_ = _loc18_.position.clone();
               _loc15_.y = _loc15_.y - 350;
            }
            if(_loc15_.y < 200)
            {
               _loc15_.y = 200;
            }
            _loc19_ = new Vector2D(param3.x + this.direction * param2.x,param3.y + param2.y);
            _loc17_ = _loc15_.subtract(_loc19_);
            _loc14_ = param2.shootSpeedX;
            _loc16_ = _loc17_.length / _loc14_ * 3 * 1000;
            param2.shootSpeedX = Math.abs(Math.cos(_loc17_.angle) * _loc14_);
            param2.shootSpeedY = Math.sin(_loc17_.angle) * _loc14_;
            _loc16_ = Math.abs(_loc17_.length) / _loc14_ * 1000 / 3;
            param2.shootTime = _loc16_;
         }
         else if(param1 == "effect2_1")
         {
            param2 = param2.clone();
            _loc18_ = this.getPlayer();
            if(!_loc18_)
            {
               _loc18_ = this.userVo.getHatredEntity();
            }
            _loc15_ = this.position.clone();
            _loc15_.y = _loc15_.y - 60;
            _loc15_.x += 100;
            if(_loc18_)
            {
               _loc15_ = _loc18_.position.clone();
               _loc15_.y = _loc15_.y - 60;
            }
            _loc19_ = new Vector2D(param3.x + this.direction * param2.x,param3.y + param2.y);
            _loc17_ = _loc15_.subtract(_loc19_);
            _loc14_ = param2.shootSpeedX;
            param2.shootSpeedX = Math.abs(Math.cos(_loc17_.angle) * _loc14_);
            param2.shootSpeedY = Math.sin(_loc17_.angle) * _loc14_;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc3_:PlayerEntity = null;
         var _loc4_:Vector2D = null;
         var _loc2_:int = 0;
         if(param1 == 73)
         {
            _loc3_ = this.userVo.getHatredEntity();
            _loc4_ = this.position.clone();
            if(_loc3_)
            {
               _loc4_ = _loc3_.position.clone();
            }
            _loc2_ = 1;
            if(Math.random() >= 0.5)
            {
               _loc2_ = -1;
            }
            _sonPos = _loc4_.x + 100 * _loc2_;
            if(_sonPos < 200)
            {
               _sonPos = 200;
            }
            else if(_sonPos > screenRange.x + screenRange.width - 200)
            {
               _sonPos = screenRange.x + screenRange.width - 200;
            }
         }
         super.toAttack(param1);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.x = _sonPos;
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 && param1.userVo && param1.userVo.charID == 3634)
         {
            RoleEntity(param1).dieVelocity.setXY(0,0);
         }
      }
      
      override public function destory() : void
      {
         var _loc4_:int = 0;
         var _loc1_:SkillEntity = null;
         var _loc3_:int = 0;
         var _loc2_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2Att();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc4_] as SkillEntity;
            if(_loc1_)
            {
               _loc1_.destory();
            }
            _loc4_++;
         }
         if(_canNots && _canNots.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _canNots.length)
            {
               try
               {
                  _canNots[_loc3_].userVo.canAddHp = true;
                  _canNots[_loc3_].userVo.canAddMp = true;
                  _canNots[_loc3_].setYun(false);
                  _canNots[_loc3_].canManual = true;
                  _canNots[_loc3_].canuseMagic = true;
               }
               catch(error:Error)
               {
               }
               _loc3_++;
            }
            _canNots.length = 0;
         }
         super.destory();
      }
   }
}

