package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserPropertyVo;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class E4167 extends MonsterEntity
   {
      
      private var ef_hurtStandBone:Bone;
      
      private var _delay:DelayedCall;
      
      private var buffId:int;
      
      private var diDanDamagePercent:Number;
      
      private var skill3Cfg:Object;
      
      private var ind3:int;
      
      private var currPlayItems:Array;
      
      private var _delayFrame:int;
      
      private var _effect3_1:SkillEntity;
      
      public function E4167()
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
               this.buffId = this.userVo.configVo.param2.diDanBuffId;
               this.diDanDamagePercent = this.userVo.configVo.param2.diDanDamagePercent;
               this.skill3Cfg = this.userVo.configVo.param2.skill3;
            }
         }
         catch(error:Error)
         {
         }
         if(!buffId)
         {
            buffId = 9903701;
         }
         if(isNaN(diDanDamagePercent))
         {
            diDanDamagePercent = 0.5;
         }
         if(!this.userVo.propertyVo)
         {
            this.userVo.propertyVo = new UserPropertyVo(null,this.userVo);
            this.userVo.propertyVo.reduce_m3027_damge = 1;
         }
         currPlayItems = [];
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param1.config.id == buffId)
         {
            this.userVo.propertyVo.reduce_m3027_damge = diDanDamagePercent;
         }
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.id == buffId)
         {
            this.userVo.propertyVo.reduce_m3027_damge = 1;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc5_:WTrigger = null;
         var _loc3_:int = 0;
         var _loc2_:WTrigger = null;
         super.advanceTime(param1);
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < this.currPlayItems.length)
         {
            _loc5_ = this.currPlayItems[_loc6_].item;
            _loc3_ = int(this.currPlayItems[_loc6_].time);
            if(isDie || deleted)
            {
               _loc3_ = 1;
            }
            if(_loc3_ > 0)
            {
               _loc3_ -= param1;
               if(_loc3_ <= 0)
               {
                  _loc5_.PlayAni("idle");
               }
            }
            this.currPlayItems[_loc6_].time = _loc3_;
            if(_loc3_ <= 0)
            {
               _loc4_++;
            }
            _loc6_++;
         }
         if(_delayFrame > 0)
         {
            _delayFrame = _delayFrame - 1;
            if(_delayFrame <= 0)
            {
               _loc2_ = Prefab.getObjByName(this.skill3Cfg.item1Names[ind3]);
               _loc2_.PlayAni("idle1");
            }
         }
         if(_loc4_ >= this.currPlayItems.length)
         {
            this.currPlayItems.length = 0;
         }
      }
      
      override protected function skill3() : void
      {
         var _loc4_:Array = null;
         var _loc2_:String = null;
         var _loc1_:WTrigger = null;
         var _loc3_:WTrigger = null;
         super.skill3();
         if(skill3Cfg)
         {
            ind3 = BattleModelManager.getIns().getRandom() * this.skill3Cfg.poss.length;
            _loc4_ = this.skill3Cfg.poss[ind3];
            _loc2_ = this.skill3Cfg.item1Names[ind3];
            _loc1_ = Prefab.getObjByName(_loc2_);
            currPlayItems.push({
               "item":_loc1_,
               "time":this.skill3Cfg.item1Time + 1199.8799999999999
            });
            _delayFrame = 36;
            _loc3_ = Prefab.getObjByName(this.skill3Cfg.item4Name);
            _loc3_.PlayAni("idle" + (ind3 + 1));
            currPlayItems.push({
               "item":_loc3_,
               "time":this.skill3Cfg.item4Time
            });
         }
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         super.onHurtCalDamageAfter(param1,param2);
         var _loc4_:Boolean = GameData.uid == 2002 || GameData.uid == 100;
         var _loc3_:BuffVO = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.buffId);
         if(_loc3_)
         {
            param1 *= diDanDamagePercent;
         }
         return param1;
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Bone = null;
         super.onNormalTextureReady();
         if(this._armature)
         {
            _loc1_ = this._armature.getBone("ef_hurtStand");
            if(_loc1_)
            {
               _loc1_.visible = false;
               ef_hurtStandBone = _loc1_;
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect3_1" && this.skill3Cfg)
         {
            param3 = param3.clone();
            param3.setXY(this.skill3Cfg.poss[ind3][0],this.skill3Cfg.poss[ind3][1]);
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect3_1" && this.skill3Cfg)
         {
            _effect3_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
         if(ef_hurtStandBone)
         {
            ef_hurtStandBone.visible = true;
            if(_delay)
            {
               GameFrame.juggler.remove(_delay);
            }
            this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
         }
      }
      
      private function hideef_hurtStandBone() : void
      {
         if(ef_hurtStandBone)
         {
            ef_hurtStandBone.visible = false;
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         _delay = null;
         currPlayItems = null;
         ef_hurtStandBone = null;
         skill3Cfg = null;
         if(_effect3_1)
         {
            _effect3_1.destory();
            _effect3_1 = null;
         }
      }
   }
}

