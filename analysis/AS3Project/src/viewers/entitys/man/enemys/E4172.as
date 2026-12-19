package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.UserModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillBack11;
   
   public class E4172 extends MonsterEntity
   {
      
      private var effect1_2:SkillEntity;
      
      private var skill1Cfg:Object;
      
      private var skill5Cfg:Object;
      
      public function E4172()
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
               this.skill1Cfg = this.userVo.configVo.param2.skill1;
               this.skill5Cfg = this.userVo.configVo.param2.skill5;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!skill1Cfg)
         {
            skill1Cfg = {
               "shootFrame":8,
               "shootTime":5000,
               "num":5
            };
         }
         if(!skill5Cfg)
         {
            skill5Cfg = {
               "buff1Ids":[99007],
               "buff2Id":99007,
               "stackMax":10,
               "buff3Ids":[1111],
               "buff3Targets":[4171,"player"]
            };
         }
         EventManager.on("onEntityDead",this.onEntityDead);
      }
      
      private function onEntityDead(param1:UserVO) : void
      {
         var _loc4_:Boolean = false;
         var _loc6_:int = 0;
         var _loc2_:* = undefined;
         var _loc3_:BuffVO = null;
         var _loc5_:int = 0;
         if(!param1 || !param1.configVo)
         {
            return;
         }
         _loc6_ = 0;
         while(_loc6_ < skill5Cfg.buff3Targets.length)
         {
            _loc2_ = skill5Cfg.buff3Targets[_loc6_];
            if(typeof _loc2_ == "number")
            {
               if(param1.configVo.id == _loc2_)
               {
                  _loc4_ = true;
                  break;
               }
            }
            else if(param1.type == _loc2_)
            {
               _loc4_ = true;
               break;
            }
            _loc6_++;
         }
         if(_loc4_)
         {
            _loc5_ = 0;
            while(_loc5_ < skill5Cfg.buff1Ids.length)
            {
               _loc3_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,skill5Cfg.buff1Ids[_loc5_]);
               if(_loc3_)
               {
                  BuffModelManager.getIns().del(_loc3_);
               }
               _loc5_++;
            }
         }
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         toSkill1_2();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:Boolean = false;
         if(param1 == "effect1_2")
         {
            param10 = SkillBack11;
         }
         var _loc15_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect1_2")
         {
            this.effect1_2 = _loc15_;
         }
         return _loc15_;
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc9_:int = 0;
         var _loc7_:RoleEntity = null;
         var _loc6_:RoleEntity = null;
         var _loc10_:int = 0;
         var _loc5_:* = undefined;
         super.attacked2(param1,param2,param3);
         var _loc8_:BuffVO = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,skill5Cfg.buff2Id);
         var _loc4_:int = 1;
         if(_loc8_ && _loc8_.children && _loc8_.children.length > 0)
         {
            _loc4_ += _loc8_.children.length;
         }
         if(_loc4_ >= skill5Cfg.stackMax)
         {
            BuffModelManager.getIns().del(_loc8_);
            _loc9_ = 0;
            while(_loc9_ < skill5Cfg.buff1Ids.length)
            {
               _loc8_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,skill5Cfg.buff1Ids[_loc9_]);
               if(_loc8_)
               {
                  BuffModelManager.getIns().del(_loc8_);
               }
               _loc9_++;
            }
            _loc10_ = 0;
            while(_loc10_ < skill5Cfg.buff3Targets.length)
            {
               _loc5_ = skill5Cfg.buff3Targets[_loc10_];
               if(typeof _loc5_ == "number")
               {
                  _loc7_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc5_) as RoleEntity;
               }
               else if(_loc5_ == "role" || _loc5_ == "horse")
               {
                  if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
                  {
                     _loc7_ = getPlayer1() as RoleEntity;
                     _loc6_ = getPlayer2() as RoleEntity;
                  }
                  else
                  {
                     _loc7_ = getPlayer() as RoleEntity;
                  }
               }
               if(_loc7_)
               {
                  break;
               }
               _loc10_++;
            }
            BuffModelManager.getIns().createBuff(skill5Cfg.buff3Ids,null,1,_loc7_.userVo,this.userVo);
            if(_loc6_)
            {
               BuffModelManager.getIns().createBuff(skill5Cfg.buff3Ids,null,1,_loc6_.userVo,this.userVo);
            }
         }
      }
      
      private function toSkill1_2() : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:* = null;
         _loc3_ = skillConfigVo.clone();
         _loc3_.shootFrame = skill1Cfg.shootFrame;
         if(_loc3_.shootTime < 1)
         {
            _loc3_.shootTime = 5000;
         }
         var _loc2_:int = int(skill1Cfg.num);
         var _loc1_:Number = 0;
         if(this.direction == -1)
         {
            _loc1_ = -180;
         }
         var _loc5_:Array = getparam({
            "x":_loc3_.x * this.direction,
            "y":_loc3_.y,
            "shootTime":_loc3_.shootTime / _loc2_,
            "shootSpeedX":_loc3_.shootSpeedX,
            "shootFrame":_loc3_.shootFrame,
            "assetLink":_loc3_.assetLink,
            "fixedAssetDir":1,
            "assetNoVertical":1,
            "layerIndex":this.layerIndex + 1,
            "alone":1,
            "back11":_loc2_
         },_loc1_,0);
         _loc3_.param = JSON.stringify(_loc5_);
         _loc3_.x = _loc3_.y = 0;
         _loc3_.shootFrame = -1;
         releaseSkc(_loc3_,true);
      }
      
      private function getparam(param1:Object, param2:Number, param3:int = 1) : Array
      {
         var _loc4_:Object = {
            "x":param1.x || 0,
            "y":param1.y || 0,
            "shootFrame":param1.shootFrame || 1,
            "shootTime":param1.shootTime || 1111,
            "collideWallBomb":0,
            "type":"bulletAngle",
            "shootSpeedX":param1.shootSpeedX || 1111,
            "assetLink":param1.assetLink || ["effect1_2"],
            "arrow":param3,
            "alone":param1.alone || 1,
            "dir":1,
            "angle":param2,
            "layerIndex":param1.layerIndex || -1,
            "fixedAssetDir":param1.fixedAssetDir || 0,
            "assetNoVertical":param1.assetNoVertical || 0
         };
         for(var _loc5_:String in param1)
         {
            if(_loc4_.hasOwnProperty(_loc5_) == false)
            {
               _loc4_[_loc5_] = param1[_loc5_];
            }
         }
         return [_loc4_];
      }
      
      override public function destory() : void
      {
         super.destory();
         if(effect1_2)
         {
            effect1_2.destory();
         }
         effect1_2 = null;
         EventManager.off("onEntityDead",this.onEntityDead);
      }
   }
}

