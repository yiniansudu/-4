package models.skills
{
   import com.game.utils.Vector2D;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   
   public class SkillParam
   {
      
      private var _cfg:Object;
      
      public var skillConfig:SkillConfigVO;
      
      private var _endSpeedY:int;
      
      private var _locateTarget:int;
      
      private var _layerIndex:int;
      
      private var _jumpDown:Boolean;
      
      private var _useDisAngle:Boolean;
      
      public function SkillParam(param1:Object)
      {
         super();
         this._cfg = param1;
      }
      
      public static function build(param1:Object, param2:SkillConfigVO, param3:UserVO) : SkillParam
      {
         var _loc4_:SkillParam = new SkillParam(param1);
         if(_loc4_.addSubSkill > 0)
         {
            param2 = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_.addSubSkill);
            param1.assetLink = param2.assetLink;
         }
         _loc4_.skillConfig = param2;
         param1.campId = param3.campId;
         return _loc4_;
      }
      
      public function get useDisAngle() : Boolean
      {
         return this.cfg.useDisAngle == 1;
      }
      
      public function get delByDead() : Boolean
      {
         return this.cfg.delByDead;
      }
      
      public function get angle() : int
      {
         return int(this.cfg.angle) || 0;
      }
      
      public function get jumpDown() : Boolean
      {
         return this.cfg.jumpDown;
      }
      
      public function get dirToTarget() : Boolean
      {
         return this.cfg.dirToTarget == 1;
      }
      
      public function get dir() : int
      {
         return int(this.cfg.dir) || 0;
      }
      
      public function get layerIndex() : int
      {
         return int(cfg.layerIndex) || -1;
      }
      
      public function get locateTarget() : int
      {
         return int(cfg.locateTarget) || 0;
      }
      
      public function get locateCenter() : Boolean
      {
         return cfg.locateCenter == 1;
      }
      
      public function get endSpeedY() : int
      {
         return int(cfg.endSpeedY) || 0;
      }
      
      public function get cfg() : Object
      {
         return _cfg;
      }
      
      public function get shootTime() : Number
      {
         return cfg.shootTime;
      }
      
      public function get shootSpeedX() : Number
      {
         return cfg.shootSpeedX;
      }
      
      public function get shootSpeedY() : Number
      {
         return cfg.shootSpeedY;
      }
      
      public function get shootFrame() : Number
      {
         return cfg.shootFrame;
      }
      
      public function get assetLink() : Array
      {
         return cfg.assetLink;
      }
      
      public function get pos() : Vector2D
      {
         return cfg.pos;
      }
      
      public function get campId() : int
      {
         return cfg.campId;
      }
      
      public function get loop() : Boolean
      {
         return cfg.loop;
      }
      
      public function get addSubSkill() : int
      {
         return cfg.addSubSkill;
      }
      
      public function get nextSkillId() : int
      {
         return cfg.nextSkillId;
      }
      
      public function get x() : int
      {
         return int(cfg.x) || 0;
      }
      
      public function get y() : int
      {
         return int(cfg.y) || 0;
      }
      
      public function get buffIds() : Array
      {
         if(cfg.buffIds == "")
         {
            return [];
         }
         return cfg.buffIds;
      }
      
      public function get buffId2s() : Array
      {
         if(cfg.buffId2s == "")
         {
            return [];
         }
         return cfg.buffId2s;
      }
      
      public function get buffId_has_interval() : Array
      {
         if(cfg.buffId_has_interval == "")
         {
            return null;
         }
         return cfg.buffId_has_interval;
      }
      
      public function get targetFixedPos() : Array
      {
         if(typeof cfg.targetFixedPos == "string")
         {
            return null;
         }
         return cfg.targetFixedPos;
      }
      
      public function get reverseCollideWall() : Boolean
      {
         return cfg.reverseCollideWall > 0;
      }
      
      public function get stayGround() : int
      {
         return cfg.stayGround;
      }
      
      public function get circleBody() : int
      {
         return int(cfg.circleBody) || 0;
      }
      
      public function get collideGroundBomb() : int
      {
         return cfg.collideGroundBomb;
      }
      
      public function get collideWallBomb() : Boolean
      {
         return cfg.collideWallBomb == 1;
      }
      
      public function get attackedRemoveBuffs() : Array
      {
         if(!cfg.attackedRemoveBuffs || cfg.attackedRemoveBuffs == "")
         {
            return [];
         }
         return cfg.attackedRemoveBuffs;
      }
      
      public function get skillId() : Number
      {
         return Number(cfg.skillId) || 0;
      }
      
      public function get gravMassScale() : Number
      {
         return Number(cfg.gravMassScale) || 0;
      }
      
      public function get canMoveX() : int
      {
         return int(cfg.canMoveX) || 0;
      }
      
      public function get assetNoVertical() : int
      {
         return int(cfg.assetNoVertical) || 0;
      }
      
      public function get onceSpeedY() : int
      {
         return int(cfg.onceSpeedY) || 0;
      }
      
      public function get noDamge() : int
      {
         return int(cfg.noDamge) || 0;
      }
      
      public function get toClearShoot() : Boolean
      {
         if(cfg.hasOwnProperty("toClearShoot"))
         {
            return cfg.toClearShoot;
         }
         return true;
      }
      
      public function get mids() : Array
      {
         return cfg.mids || [];
      }
      
      public function get summonOffsetDir() : int
      {
         if(cfg.hasOwnProperty("summonOffsetDir"))
         {
            return cfg.summonOffsetDir;
         }
         return 1;
      }
      
      public function get fixedSpeed() : Boolean
      {
         return cfg.fixedSpeed == 1;
      }
      
      public function get calSpeedByDistance() : Boolean
      {
         return cfg.calSpeedByDistance == 1;
      }
      
      public function get changeDir() : Boolean
      {
         return cfg.changeDir == 1;
      }
      
      public function get reverseDir() : Boolean
      {
         return cfg.reverseDir == 1;
      }
      
      public function get syncAcState() : int
      {
         if(cfg.hasOwnProperty("syncAcState"))
         {
            return cfg.syncAcState;
         }
         return 0;
      }
      
      public function get followAcState() : int
      {
         if(cfg.hasOwnProperty("followAcState"))
         {
            return cfg.followAcState;
         }
         return 0;
      }
      
      public function get scaleVertical() : Boolean
      {
         if(cfg.hasOwnProperty("scaleVertical") && cfg.scaleVertical == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get scaleVerticalBullet() : Boolean
      {
         if(cfg.hasOwnProperty("scaleVerticalBullet") && cfg.scaleVerticalBullet == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get exitRemoveBuff() : Boolean
      {
         if(cfg.hasOwnProperty("exitRemoveBuff") && cfg.exitRemoveBuff == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get isSzSkill() : Boolean
      {
         if(cfg.hasOwnProperty("isSzSkill") && cfg.isSzSkill == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get isZySkill() : Boolean
      {
         if(cfg.hasOwnProperty("isZySkill") && cfg.isZySkill == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get destroyDelay() : int
      {
         return int(cfg.destroyDelay) || 0;
      }
      
      public function get useBulletPosition() : Boolean
      {
         if(cfg.hasOwnProperty("useBulletPosition") && cfg.useBulletPosition == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get delayShoot() : int
      {
         return int(cfg.delayShoot) || 0;
      }
      
      public function get limitInScreen() : Boolean
      {
         return cfg.limitInScreen == 1;
      }
      
      public function get scale() : Number
      {
         return Number(cfg.scale) || 1;
      }
   }
}

