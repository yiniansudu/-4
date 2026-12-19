package viewers.entitys.man.skills.nz1
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.Armature;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class NeZha1Skill4
   {
      
      private var man:RoleEntity;
      
      private var target:Entity;
      
      private var w:int;
      
      private var h:int;
      
      private var offset:Point;
      
      private var par:Sprite;
      
      private var skc:SkillConfigVO;
      
      private var cfg:Object;
      
      private var deleted:Boolean;
      
      private var dir:int;
      
      private var isShow:Boolean;
      
      private var isCanAddPower:Boolean;
      
      private var time:int = 0;
      
      private var currPower:int = 0;
      
      private var isFull:Boolean;
      
      private var ar:Armature;
      
      private var _lastAddTime:Number = 0;
      
      private var lv:int;
      
      private var rlv:int;
      
      public function NeZha1Skill4(param1:RoleEntity, param2:Object)
      {
         super();
         this.cfg = param2;
         this.skc = skc;
         this.offset = offset;
         this.man = param1;
         this.isShow = true;
         this.isCanAddPower = true;
         par = new Sprite();
         this.man.display.addChild(par);
         this.dir = this.man.direction;
         ar = param1.getSkillArmatureAlone("effect4_1");
         ar.animation.gotoAndPlay("charge0");
         par.addChild(ar.display as Sprite);
         ar.display.x = this.dir * -100;
         ar.display.y = -150;
      }
      
      public function get skill4Awake2() : Boolean
      {
         return this.man.getSkillConfigVo(74).id == 1113240;
      }
      
      public function get skill4Awake1() : Boolean
      {
         return this.man.getSkillConfigVo(74).id == 1113140;
      }
      
      public function getCanAddPower() : Boolean
      {
         return this.isCanAddPower;
      }
      
      public function setCanAddPower(param1:Boolean, param2:Boolean = false) : void
      {
         this.isCanAddPower = param1;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(deleted)
         {
            return;
         }
         if(this.ar)
         {
            ar.advanceTime(param1 / 1000);
            if(dir != this.man.direction)
            {
               dir = this.man.direction;
               ar.display.x = dir * -100;
            }
         }
         if(isCanAddPower && !this.isFull)
         {
            this.time += param1;
            if(this.time >= addPower_time)
            {
               this.time -= addPower_time;
               _loc3_ = this.consumeMp;
               if(this.man.userVo.mp < _loc3_)
               {
                  SimpleTextLog.getIns().log2("蓝不够扣了");
               }
               else
               {
                  this.man.userVo.updateMp(-_loc3_,false);
                  ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",this.man.userVo);
                  this.currPower += addPower_addPercent * 10;
                  if(this.currPower >= 10)
                  {
                     this.currPower = 10;
                     this.isFull = true;
                  }
                  this.ar.animation.gotoAndPlay("charge" + this.currPower / 2);
               }
               SimpleTextLog.getIns().log2("this.currPower",this.currPower,"this.isFull=" + this.isFull);
            }
         }
         var _loc4_:Boolean = man && man.userVo.hp / man.userVo.hpMax < cfg.con1_hpPer && this.currPower > 0;
         _loc4_ = _loc4_ && this.man.userVo.hp < this.man.userVo.hpMax - this.addHp;
         if(_loc4_)
         {
            if(GameFrame.time - _lastAddTime > this.addHpCD)
            {
               _lastAddTime = GameFrame.time;
               this.currPower -= 2;
               if(this.currPower > 0)
               {
               }
               this.ar.animation.gotoAndPlay("consume" + this.currPower / 2);
               _loc2_ = this.addHp;
               if(this.man.userVo.canAddHp == false)
               {
                  _loc2_ = 0;
               }
               else
               {
                  _loc2_ = this.man.userVo.getHpValue(_loc2_);
               }
               SimpleTextLog.getIns().log2("this.updateHP",_loc2_,"this.currPower=" + this.currPower);
               this.man.userVo.updateHP(_loc2_,true);
               this.isFull = false;
            }
         }
         if(this.lv != this.man.getSkillConfigVo(74).level)
         {
            this.lv = this.man.getSkillConfigVo(74).level;
         }
         if(this.rlv != this.man.getSkillConfigVo(74).getRealLevel)
         {
            this.rlv = this.man.getSkillConfigVo(74).getRealLevel;
         }
      }
      
      private function get addHpCD() : int
      {
         var _loc1_:Number = Number(cfg.addHp.cd);
         if(skill4Awake2)
         {
            _loc1_ = Number(cfg.awake2.addHp.cd);
         }
         return _loc1_;
      }
      
      private function get addHp() : int
      {
         var _loc2_:Number = this.man.userVo.getCalDamageAtk();
         var _loc3_:int = Math.min(cfg.addHp.v1.length,rlv);
         _loc3_--;
         var _loc1_:Number = Number(cfg.addHp.v1[_loc3_]);
         var _loc4_:Number = Number(cfg.addHp.v2[_loc3_]);
         if(skill4Awake2)
         {
            _loc1_ = Number(cfg.awake2.addHp.v1[_loc3_]);
            _loc4_ = Number(cfg.awake2.addHp.v2[_loc3_]);
         }
         return _loc2_ * _loc1_ + _loc4_;
      }
      
      private function get consumeMp() : int
      {
         var _loc1_:int = Math.min(cfg.consumeMp.length,lv);
         _loc1_--;
         return cfg.consumeMp[_loc1_];
      }
      
      private function get addPower_time() : int
      {
         if(skill4Awake1)
         {
            return cfg.awake1.addPower.time;
         }
         return cfg.addPower.time;
      }
      
      private function get addPower_addPercent() : Number
      {
         if(skill4Awake1)
         {
            return cfg.awake1.addPower.addPercent;
         }
         return cfg.addPower.addPercent;
      }
      
      private function checkTarget() : void
      {
         target = BattleModelManager.getIns().getManInNearViewBossFrist(this.man,[]);
      }
      
      public function destroy() : void
      {
         if(this.deleted)
         {
            return;
         }
         this.deleted = true;
         if(ar)
         {
            ar.dispose();
         }
         this.ar = null;
         this.man = null;
      }
   }
}

