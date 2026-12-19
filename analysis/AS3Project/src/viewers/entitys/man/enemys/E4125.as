package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E4125 extends MonsterEntity
   {
      
      private var ef_hurtStandBones:Vector.<Bone> = new Vector.<Bone>();
      
      private var _delay:DelayedCall;
      
      private var bossId:int;
      
      private var bossUserVo:UserVO;
      
      private var _effect2_1:SkillEntity;
      
      public function E4125()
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
               this.bossId = this.userVo.configVo.param2.bossId;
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
            _loc1_ = ["ef_hurtStand1","ef_hurtStand2"];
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
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Entity = null;
         if(this.bossId > 0 && !bossUserVo)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(bossId);
            if(_loc2_)
            {
               bossUserVo = _loc2_.userVo;
               this.userVo.shareUvo = bossUserVo;
            }
         }
         super.advanceTime(param1);
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = -1;
         super.updateDirection(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Body = null;
         var _loc17_:BodyUserData = null;
         var _loc16_:Material = null;
         if(param1 == "effect2_1")
         {
            param7 = 100;
            param8 = 110;
            param10 = Skill3277_4;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect2_1")
         {
            _effect2_1 = _loc14_;
            _loc15_ = Physics.Ins.createCircle(new Rectangle(_loc14_.position.x,_loc14_.position.y,50,50));
            _loc15_.gravMass = 0;
            _loc17_ = new BodyUserData();
            _loc17_.entity = null;
            _loc17_.group = "monster";
            _loc15_.userData.data = _loc17_;
            _loc15_.velocity = new Vec2(param2.shootSpeedX,param2.shootSpeedY);
            _loc16_ = new Material(1,0,0,1,0);
            _loc15_.shapes.at(0).material = _loc16_;
            _loc15_.shapes.at(0).filter.collisionGroup = 1;
            _loc15_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            Skill3277_4(_loc14_).add(_loc15_);
         }
         return _loc14_;
      }
   }
}

