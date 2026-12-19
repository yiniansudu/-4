package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.Bone;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4132 extends MonsterEntity
   {
      
      private var skill2_buffs:Array;
      
      private var skill2_mid:int;
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var dmgRate:Number;
      
      private var damageSkills:Array;
      
      private var damageTime:int;
      
      private var currDamageCd:int;
      
      public function E4132()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill2_buffs = this.userVo.configVo.param2.skill2.buffs;
               this.skill2_mid = this.userVo.configVo.param2.skill2.mid;
               this.dmgRate = this.userVo.configVo.param2.passive.dmgRate;
               this.damageSkills = this.userVo.configVo.param2.passive.damageSkills;
               this.damageTime = this.userVo.configVo.param2.passive.damageTime;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!skill2_buffs)
         {
            skill2_buffs = [];
         }
         if(isNaN(dmgRate))
         {
            dmgRate = 0;
         }
         if(!damageSkills)
         {
            damageSkills = [];
         }
         showBone(["shield"],true);
         showBone(["broke"],false);
         this.userVo.updatePropertyBySoul(this.dmgRate,"dmgRate");
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         super.advanceTime(param1);
         if(_sons.length > 0)
         {
            _loc2_ = true;
            _loc4_ = 0;
            while(_loc4_ < _sons.length)
            {
               if(!_sons[_loc4_].isDie || !_sons[_loc4_].deleted)
               {
                  _loc2_ = false;
                  break;
               }
               _loc4_++;
            }
            if(_loc2_)
            {
               _sons.length = 0;
               _loc3_ = 0;
               while(_loc3_ < this.skill2_buffs.length)
               {
                  BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,this.skill2_buffs[_loc3_]);
                  _loc3_++;
               }
               showBone(["top"],true);
            }
         }
         if(currDamageCd > 0)
         {
            currDamageCd -= param1;
            if(currDamageCd <= 0)
            {
               currDamageCd = 0;
               showBone(["shield"],true);
               showBone(["broke"],false);
               this.userVo.updatePropertyBySoul(this.dmgRate,"dmgRate");
            }
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 && param1.userVo.charID == this.skill2_mid)
         {
            if(_sons.length == 0)
            {
               BuffModelManager.getIns().createBuff(this.skill2_buffs,null,1,this.userVo);
               showBone(["top"],false);
            }
            _sons.push(param1);
         }
      }
      
      private function showBone(param1:Array, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Bone = null;
         if(this._armature)
         {
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               _loc3_ = this._armature.getBone(param1[_loc4_]);
               if(_loc3_)
               {
                  _loc3_.visible = param2;
               }
               _loc4_++;
            }
         }
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc4_:Number = super.onCalDamage(param1,param2,param3);
         if(_attackUserVo && _attackSkillConfigvo && this.damageSkills.indexOf(_attackSkillConfigvo.id) > -1)
         {
            this.currDamageCd = this.damageTime;
            this.userVo.updatePropertyBySoul(-this.dmgRate,"dmgRate");
            showBone(["shield"],false);
            showBone(["broke"],true);
         }
         return _loc4_;
      }
   }
}

