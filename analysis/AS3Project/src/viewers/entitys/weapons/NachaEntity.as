package viewers.entitys.weapons
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.vo.BuffVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class NachaEntity extends MagicWeaponEntity
   {
      
      private var _skill2:Object = {};
      
      private var _waitTime:int;
      
      private var devLocal__skillConfigVo2:SkillConfigVO;
      
      private var effect1_1:SkillEntity;
      
      public function NachaEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_waitTime > 0)
         {
            _waitTime -= 33;
            if(_waitTime <= 0)
            {
               _needFollow = true;
            }
         }
         super.advanceTime(param1);
      }
      
      override public function calDamageByBuff92(param1:Number, param2:PlayerEntity) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc9_:int = 0;
         var _loc13_:BuffVO = null;
         var _loc12_:Array = null;
         var _loc7_:int = 0;
         var _loc11_:Array = null;
         var _loc15_:int = 0;
         var _loc10_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         _loc9_ = 0;
         var _loc14_:int = 0;
         var _loc8_:Array = param2.getBuff92();
         if(_loc8_.length > 0)
         {
            _loc3_ = 0;
            _loc4_ = 0;
            _loc9_ = 0;
            while(_loc9_ < _loc8_.length)
            {
               _loc13_ = _loc8_[_loc9_];
               _loc12_ = _loc13_.config.attributeT.split("|");
               _loc7_ = 0;
               while(_loc7_ < _loc12_.length)
               {
                  _loc12_[_loc7_] = _loc12_[_loc7_].split(",");
                  _loc12_[_loc7_][0] = parseFloat(_loc12_[_loc7_][0]);
                  _loc12_[_loc7_][1] = parseFloat(_loc12_[_loc7_][1]);
                  _loc7_++;
               }
               _loc11_ = _loc12_[0];
               _loc3_ += _loc11_[0] + (_loc11_[1] - _loc11_[0]) * BattleModelManager.getIns().getRandom();
               _loc15_ = 1;
               while(_loc15_ < _loc12_.length)
               {
                  _loc11_ = _loc12_[_loc15_];
                  _loc10_ = Number(_loc11_[0]);
                  _loc16_ = Number(_loc11_[1]);
                  if(param2.userVo.hp / param2.userVo.allhpMax >= _loc10_)
                  {
                     SimpleTextLog.getIns().log2("血量百分比=",param2.userVo.hp / param2.userVo.allhpMax,"设置精神状态=",_loc16_);
                     _loc4_ += _loc16_;
                     break;
                  }
                  _loc15_++;
               }
               _loc9_++;
            }
            SimpleTextLog.getIns().log2("法宝原伤害s=" + param1);
            param1 = param1 * (_loc3_ / _loc8_.length) + param1 * (_loc4_ / _loc8_.length);
            SimpleTextLog.getIns().log2("法宝最终伤害s=" + param1,"随机=",_loc3_ / _loc8_.length,"最终精神状态系数m",_loc4_ / _loc8_.length);
         }
         if(this.getManconfig().param2 && this.getManconfig().param2.buffs)
         {
            _loc5_ = [];
            _loc6_ = int(getManconfig().param2.buffs.length);
            _loc9_ = 0;
            while(_loc9_ < _loc6_)
            {
               _loc5_.push(getManconfig().param2.buffs[_loc9_] * 100 + this.userVo.level);
               _loc9_++;
            }
            _loc14_ = BattleModelManager.getIns().getRandom() * _loc6_;
            BuffModelManager.getIns().createBuff([_loc5_[_loc14_]],null,1,param2.userVo,this.userVo);
         }
         return param1;
      }
      
      override protected function onSkill() : void
      {
         _skill2 = {};
         BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,this.magicConfig.effect2,0,this.userVo.type,this.userVo.campId);
         _waitTime = 2000;
         _needFollow = false;
         if(this.getManconfig().param && !this.getManconfig().param2)
         {
            this.getManconfig().param2 = JSON.parse(this.getManconfig().param);
         }
      }
      
      override public function ToSkill(param1:uint, param2:PlayerEntity) : void
      {
         if(_skill2[param2.Id])
         {
            return;
         }
         _skill2[param2.Id] = 1;
         var _loc3_:Vector2D = param2.position.clone();
         if(param2 && RoleConfigVO(param2.manConfigVo).locateCenter)
         {
            _loc3_.x += param2.direction * RoleConfigVO(param2.manConfigVo).locateCenter.x;
            _loc3_.y += RoleConfigVO(param2.manConfigVo).locateCenter.y;
         }
         if(!devLocal__skillConfigVo2)
         {
            devLocal__skillConfigVo2 = SkillModelManager.getIns().getSkillConfigVOByID(this.magicConfig.effect2);
            devLocal__skillConfigVo2 = devLocal__skillConfigVo2.clone();
            devLocal__skillConfigVo2.level = _userVo.level;
            devLocal__skillConfigVo2.level2 = _userVo.level + 10;
            devLocal__skillConfigVo2.updateBuff();
         }
         releaseSkc(devLocal__skillConfigVo2,true,_loc3_);
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect1_1")
         {
            this.effect1_1 = _loc14_;
            this._position.setXY(param3.x,param3.y);
            this.updateDisplay();
         }
         return _loc14_;
      }
   }
}

