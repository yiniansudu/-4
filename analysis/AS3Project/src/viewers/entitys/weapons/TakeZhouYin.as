package viewers.entitys.weapons
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.DragonResourceManager;
   import models.managers.RecordNewManager;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ZhouYinVo;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.skills.szs.ZhouYinRes;
   
   public class TakeZhouYin implements IAnimatable
   {
      
      private static const BODHI_VISUAL_REPLAY_CD:Number = 20000;
      
      private static const RANGE_RETRY_CD:Number = 250;
      
      private var target:RoleEntity;
      
      private var _time:Number;
      
      private var data:Object;
      
      private var assetReady:Boolean;
      
      private var skillId:Number;
      
      private var skillResourceId:int;
      
      private var level:int;
      
      private var userVo:UserVO;
      
      private var isInSkillRange:Boolean;
      
      private var zvo:ZhouYinVo;
      
      private var armature:Armature;
      
      private var display:Sprite;
      
      private var visualReplayCd:Number;
      
      public function TakeZhouYin(param1:RoleEntity, param2:UserVO, param3:ZhouYinVo)
      {
         super();
         this.zvo = param3;
         userVo = param2;
         this.target = param1;
         var _loc5_:int = param3.skill_initCd;
         var _loc4_:Boolean = Boolean(param3.skill_isInSkillRange);
         this.isInSkillRange = _loc4_;
         this.skillId = param3.skillId;
         this.skillResourceId = param3.id;
         this.data = {"currCd":_loc5_};
         userVo.zhouYinCd = _loc5_;
         SimpleTextLog.getIns().log("ZhouYin map start: p=" + userVo.ps + " zhouYin=" + this.zvo.id + " skill=" + this.skillId + " initCd=" + _loc5_);
         start();
      }
      
      private function get isCloseAction() : Boolean
      {
         if(userVo && userVo.userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
         {
            return RecordNewManager.getIns().showZhouYin == 1;
         }
         return false;
      }
      
      private function get isCloseSkill() : Boolean
      {
         if(userVo && userVo.userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
         {
            return RecordNewManager.getIns().showZhouYinSkill == 1;
         }
         return false;
      }
      
      public function start() : void
      {
         this._time = 0;
         this.visualReplayCd = BODHI_VISUAL_REPLAY_CD;
         this.level = 1;
         if(!target)
         {
            this.target = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.entitieId) as RoleEntity;
         }
         new ZhouYinRes(this.zvo.id,onFacComplete);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:* = false;
         var _loc5_:SkillConfigVO = null;
         var _loc2_:Rectangle = null;
         var _loc4_:Array = null;
         if(!this.data)
         {
            return;
         }
         this._time += param1;
         this.data.currCd -= param1;
         this.visualReplayCd -= param1;
         if(armature)
         {
            if(!armature.animation.isComplete)
            {
               armature.advanceTime(param1 / 1000);
            }
         }
         if(display && target)
         {
            display.x = this.target.position.x;
            display.y = this.target.position.y;
         }
         if(this.skillId == 9300100 && this.assetReady && armature && !isCloseAction && this.visualReplayCd <= 0 && armature.animation.isComplete)
         {
            armature.animation.gotoAndPlay("effect1");
            this.visualReplayCd = BODHI_VISUAL_REPLAY_CD;
         }
         if(this.data.currCd <= 0 && this.assetReady)
         {
            _loc3_ = true;
            _loc5_ = SkillModelManager.getIns().getSkillConfigVOByID(this.skillId);
            if(!_loc5_)
            {
               this.data.currCd = 1000;
               userVo.zhouYinCd = this.data.currCd;
               return;
            }
            if(isInSkillRange && !isCloseSkill)
            {
               if(this.target.direction >= 0)
               {
                  _loc2_ = new Rectangle(this.target.position.x + _loc5_.skillScope[0],this.target.position.y + _loc5_.skillScope[2],_loc5_.skillScope[1] - _loc5_.skillScope[0],_loc5_.skillScope[3] - _loc5_.skillScope[2]);
               }
               else
               {
                  _loc2_ = new Rectangle(this.target.position.x - _loc5_.skillScope[1],this.target.position.y + _loc5_.skillScope[2],_loc5_.skillScope[1] - _loc5_.skillScope[0],_loc5_.skillScope[3] - _loc5_.skillScope[2]);
               }
               _loc4_ = BattleModelManager.getIns().getManInRecViewBy(this.target,-this.target.userVo.campId,[],_loc2_,false);
               _loc3_ = _loc4_.length > 0;
            }
            if(_loc3_ && target && target.assetDict)
            {
               if(armature && !isCloseAction)
               {
                  armature.animation.gotoAndPlay("effect1");
               }
               if(!isCloseSkill)
               {
                  SimpleTextLog.getIns().log("ZhouYin trigger: p=" + userVo.ps + " zhouYin=" + this.zvo.id + " skill=" + this.skillId + " nextCd=" + _loc5_.cd);
                  releaseSkill(this.skillId);
               }
               this.data.currCd = _loc5_.cd;
            }
            else
            {
               this.data.currCd = RANGE_RETRY_CD;
            }
         }
         userVo.zhouYinCd = this.data.currCd;
      }
      
      public function test() : void
      {
         releaseSkill(this.skillId);
      }
      
      private function releaseSkill(param1:int) : void
      {
         var _loc3_:SkillConfigVO = SkillModelManager.getIns().getSkillConfigVOByID(param1).clone();
         _loc3_.level = this.level;
         _loc3_.level2 = this.level + 10;
         _loc3_.updateBuff();
         _loc3_.zyId = this.skillResourceId;
         var _loc2_:Boolean = true;
         if(_loc3_.skillScope && _loc3_.skillScope.length == 4)
         {
         }
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("咒印放技能-",this.target.userVo.name,"skc.id=" + _loc3_.id,_loc3_.param);
         }
         if(_loc3_.id == 9300400 || _loc3_.id == 9300410 || _loc3_.id == 9300420)
         {
            reBuildSkc93004(_loc3_);
         }
         this.target.releaseSkc(_loc3_,true);
      }
      
      private function reBuildSkc93004(param1:SkillConfigVO) : void
      {
         var _loc8_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:Entity = null;
         var _loc7_:Vector2D = null;
         BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,param1.id,0,this.userVo.type,this.userVo.campId);
         var _loc3_:Object = JSON.parse(param1.param);
         var _loc9_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc8_].assetLink;
            if(_loc4_ && _loc4_[0] == "zhouyineffect1_1")
            {
               _loc9_.push(_loc3_[_loc8_]);
               break;
            }
            _loc8_++;
         }
         if(_loc9_.length > 0)
         {
            _loc5_ = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc2_ = _loc5_[_loc6_];
               _loc7_ = _loc2_.position.clone();
               if(!_loc9_[_loc6_])
               {
                  _loc9_[_loc6_] = JSON.parse(JSON.stringify(_loc9_[0]));
                  _loc3_.push(_loc9_[_loc6_]);
               }
               if(_loc9_[_loc6_])
               {
                  _loc9_[_loc6_].x = _loc7_.x - this.target.position.x;
                  _loc9_[_loc6_].y = _loc7_.y - this.target.position.y;
               }
               _loc6_++;
            }
            param1.param = JSON.stringify(_loc3_);
         }
      }
      
      private function onFacComplete(param1:*, param2:int = 0) : void
      {
         var _loc4_:String = param1 ? param1["armature"] : null;
         var _loc3_:Armature = DragonResourceManager.getIns().getArmature(_loc4_);
         if(param2 != 0)
         {
            this.skillResourceId = param2;
         }
         if(this.target && _loc3_)
         {
            armature = _loc3_;
            display = new Sprite();
            display.addChild(armature.display as Sprite);
            display.x = this.target.position.x;
            display.y = this.target.position.y;
            if(BattleMap.Ins)
            {
               BattleMap.Ins.addChild2(display);
            }
            this.assetReady = true;
            if(!isCloseAction)
            {
               _loc3_.animation.gotoAndPlay("effect1");
               this.visualReplayCd = BODHI_VISUAL_REPLAY_CD;
            }
            SimpleTextLog.getIns().log("ZhouYin battle view ready: " + this.zvo.id + " key=" + this.skillResourceId + " armature=" + _loc4_);
         }
         else
         {
            SimpleTextLog.getIns().log("ZhouYin battle view unavailable: " + this.zvo.id);
         }
      }
      
      public function destroy() : void
      {
         if(userVo && this.zvo)
         {
            SimpleTextLog.getIns().log("ZhouYin map destroy: p=" + userVo.ps + " zhouYin=" + this.zvo.id + " skill=" + this.skillId + " remainCd=" + (this.data ? this.data.currCd : -1));
         }
         target = null;
         this.data = null;
         this.userVo = null;
         if(armature)
         {
            armature.dispose();
            armature = null;
         }
         if(display)
         {
            if(display.parent)
            {
               display.parent.removeChild(display);
            }
            display = null;
         }
      }
   }
}

