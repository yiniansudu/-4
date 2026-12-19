package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4056 extends MonsterEntity
   {
      
      private var checkbuffIds:Object;
      
      private var summonNumMax:int;
      
      private var summonId:int;
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var seeks:Array = [];
      
      private var effect4_1_1:Object;
      
      private var effect4_1_2:Object;
      
      private var ef_hurtStandBones:Vector.<Bone> = new Vector.<Bone>();
      
      private var _delay:DelayedCall;
      
      public function E4056()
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
               this.checkbuffIds = this.userVo.configVo.param2.checkbuffIds;
               this.summonNumMax = this.userVo.configVo.param2.skill5.summonNumMax || 1;
               this.summonId = this.userVo.configVo.param2.skill5.summonId;
               this.effect4_1_1 = this.userVo.configVo.param2.skill4.effect4_1_1;
               this.effect4_1_2 = this.userVo.configVo.param2.skill4.effect4_1_2;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.onNormalTextureReady();
         if(this._armature)
         {
            _loc1_ = ["ef_hurtStand","ef_hurtStand1","ef_hurtStand2","ef_hurtStand3","ef_hurtStand4"];
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = this._armature.getBone(_loc1_[_loc3_]);
               if(_loc2_)
               {
                  _loc2_.visible = false;
                  ef_hurtStandBones.push(_loc2_);
               }
               _loc3_++;
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(this.seeks && this.seeks.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < seeks.length)
            {
               seeks[_loc2_].advanceTime(param1);
               _loc2_++;
            }
         }
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc4_:Array = null;
         var _loc5_:BuffVO = null;
         super.attacked2(param1,param2,param3);
         if(this.checkbuffIds)
         {
            if(isAddSkill(param3,this.manConfigVo.skills["attack1"].id))
            {
               _loc4_ = this.checkbuffIds["attack1"];
               if(_loc4_ && param1)
               {
                  _loc5_ = BuffModelManager.getIns().getManBuffById(param1.userVo.entitieId,_loc4_[0]);
                  if(_loc5_)
                  {
                     BuffModelManager.getIns().createBuff([_loc4_[1]],null,1,this.userVo);
                  }
               }
            }
            else if(this.manConfigVo.skills["effect2"].id == param3.id)
            {
               _loc4_ = this.checkbuffIds["effect2"];
               if(_loc4_ && param1)
               {
                  _loc5_ = BuffModelManager.getIns().getManBuffById(param1.userVo.entitieId,_loc4_[0]);
                  if(_loc5_)
                  {
                     BuffModelManager.getIns().createBuff([_loc4_[1]],null,1,param1.userVo);
                  }
               }
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "attack1_1" && _loc14_)
         {
         }
         return _loc14_;
      }
      
      override public function onAddNextSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : void
      {
         var _loc16_:int = 0;
         var _loc15_:SkillConfigVO = null;
         var _loc17_:int = 0;
         var _loc14_:SkillConfigVO = null;
         super.onAddNextSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect4_2")
         {
            _loc16_ = 0;
            while(_loc16_ < 4)
            {
               _loc15_ = param2.clone();
               _loc15_.param = getparam(effect4_1_1,_loc16_ * 90);
               releaseSkc(_loc15_,true,param3);
               _loc16_++;
            }
         }
         else if(param1 == "effect4_2_1")
         {
            _loc17_ = 0;
            while(_loc17_ < 4)
            {
               _loc14_ = param2.clone();
               _loc14_.param = getparam(effect4_1_2,45 + _loc17_ * 90);
               releaseSkc(_loc14_,true,param3);
               _loc17_++;
            }
         }
      }
      
      private function getparam(param1:Object, param2:Number) : String
      {
         return JSON.stringify([{
            "x":0,
            "y":0,
            "shootFrame":1,
            "shootTime":param1.shootTime || 1111,
            "collideWallBomb":0,
            "type":"bulletAngle",
            "shootSpeedX":param1.shootSpeedX || 1111,
            "assetLink":param1.assetLink || ["effect4_1_1","effect4_2_1"],
            "arrow":1,
            "alone":1,
            "dir":1,
            "angle":param2,
            "layerIndex":20
         }]);
      }
      
      private function isAttack1l(param1:SkillConfigVO) : Boolean
      {
         if(param1)
         {
            if(param1.id == this.manConfigVo.skills["attack1"].id)
            {
               return true;
            }
         }
         return false;
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:Entity = null;
         super.addSon(param1);
         if(param1 && param1.userVo && param1.userVo.charID == this.summonId)
         {
            if(_sons.length >= this.summonNumMax)
            {
               _loc2_ = _sons.shift();
               PlayerEntity(_loc2_).goToDie();
            }
            _sons.push(param1);
         }
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.addHurtEffect(param1);
         if(_delay)
         {
            GameFrame.juggler.remove(_delay);
         }
         _loc3_ = 0;
         while(_loc3_ < ef_hurtStandBones.length)
         {
            _loc2_ = ef_hurtStandBones[_loc3_];
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
         this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
      }
      
      private function hideef_hurtStandBone() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Bone = null;
         _loc2_ = 0;
         while(_loc2_ < ef_hurtStandBones.length)
         {
            _loc1_ = ef_hurtStandBones[_loc2_];
            if(_loc1_)
            {
               _loc1_.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function isAddSkill(param1:SkillConfigVO, param2:Number) : Boolean
      {
         var _loc3_:SkillConfigVO = null;
         if(param1)
         {
            if(param1.id == param2)
            {
               return true;
            }
            _loc3_ = param1.parent;
            while(_loc3_)
            {
               if(_loc3_.id == param2)
               {
                  return true;
               }
               _loc3_ = _loc3_.parent;
            }
         }
         return false;
      }
   }
}

