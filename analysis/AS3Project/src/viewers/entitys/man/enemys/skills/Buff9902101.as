package viewers.entitys.man.enemys.skills
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import models.GameEvent;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class Buff9902101 implements IAnimatable
   {
      
      private static var _buffs:Array = [];
      
      private var buff:BuffVO;
      
      private var currAtkNode:int = 0;
      
      private var currAddAtk:int = 0;
      
      private var buff_atk:int;
      
      private var seeks:Array = [];
      
      private var bid:int;
      
      private var p:PlayerEntity;
      
      private var buffEff:BuffEffectEntity;
      
      private var userVo:UserVO;
      
      private var skillConfigVo2:SkillConfigVO;
      
      private var allatk:Number;
      
      private var pet:PlayerEntity;
      
      private var cd:int = -1;
      
      private var deleted:Boolean;
      
      private var oldAtkNode:int;
      
      public function Buff9902101(param1:PlayerEntity, param2:PlayerEntity, param3:SkillConfigVO, param4:BuffEffectEntity, param5:Number, param6:int, param7:int)
      {
         super();
         this.pet = param1;
         this.buff_atk = param6;
         this.allatk = param5;
         this.skillConfigVo2 = param3;
         this.buffEff = param4;
         this.p = param2;
         this.userVo = param2.userVo;
         buff = BuffModelManager.getIns().getManBuffById(param2.userVo.entitieId,9902101);
         param2.addEventListener("evt_onHurt",this.evt_onHurt);
         this.seeks = [];
         this.currAtkNode = param7;
         this.currAddAtk = 0;
         this.updateAtk();
         this.oldAtkNode = param7;
      }
      
      public function copy(param1:PlayerEntity, param2:BuffEffectEntity) : Buff9902101
      {
         return new Buff9902101(this.pet,param1,this.skillConfigVo2,param2,this.allatk,this.buff_atk,this.oldAtkNode);
      }
      
      protected function evt_onHurt(param1:GameEvent) : void
      {
         var _loc2_:RoleEntity = param1.data.att;
         if(cd == -1 || GameFrame.time - cd >= 1000)
         {
            cd = GameFrame.time;
            this.checkAtk(_loc2_);
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(deleted)
         {
            return;
         }
         if(buff && buff.deleted)
         {
            buff = null;
            this.currAtkNode = 0;
            this.updateAtk();
            this.currAddAtk = 0;
         }
         if(seeks && seeks.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < seeks.length)
            {
               seeks[_loc2_].advanceTime(param1);
               _loc2_++;
            }
         }
      }
      
      private function updateAtk() : void
      {
         SimpleTextLog.getIns().log2("Buff9902101 this.currAddAtk",this.currAddAtk);
         this.userVo.updatePropertyByBuff(-this.currAddAtk,"atk");
         SimpleTextLog.getIns().log2("Buff9902101 this.userVo.allatk 1  ",this.userVo.allatk);
         if(currAtkNode > 0)
         {
            this.currAddAtk = (this.allatk * 0.025 + this.buff_atk) * this.currAtkNode;
            this.userVo.updatePropertyByBuff(this.currAddAtk,"atk");
         }
         else
         {
            this.currAddAtk = 0;
         }
         SimpleTextLog.getIns().log2("Buff9902101 this.userVo.allatk 2 ",this.userVo.allatk);
      }
      
      private function checkAtk(param1:RoleEntity = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SkillConfigVO = null;
         if(this.currAtkNode > 0)
         {
            this.currAtkNode--;
            this.oldAtkNode = this.currAtkNode;
            this.updateAtk();
            if(buffEff)
            {
               _loc2_ = 4 - this.currAtkNode + 1;
               if(_loc2_ == 5)
               {
                  buffEff.GotoAndPlay(_loc2_);
                  this.buff = null;
                  this.currAddAtk = 0;
               }
               else
               {
                  buffEff.GotoAndStop(_loc2_);
               }
            }
            if(param1 && this.pet && !this.pet.deleted)
            {
               _loc3_ = skillConfigVo2.subs[0].clone();
               _loc3_.assetLink = ["effect2_1"];
               _loc3_.arrow = 1;
               _loc3_.shootThrough = 0;
               _loc3_.shootTime = _loc3_.shootTime;
               this.seeks.push(new SeekSkill(this.p.position.clone(),param1,this.p.direction,_loc3_,this.pet.addSKillEntity("effect2_1",_loc3_,this.p.position,true,this.userVo.campId),this.userVo.campId));
            }
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:SeekSkill = null;
         if(deleted)
         {
            return;
         }
         deleted = true;
         if(p)
         {
            p.removeEventListener("evt_onHurt",this.evt_onHurt);
         }
         if(buff)
         {
            buff = null;
         }
         this.currAtkNode = 0;
         this.updateAtk();
         this.currAddAtk = 0;
         if(this.seeks && seeks.length > 0)
         {
            while(seeks.length > 0)
            {
               _loc1_ = seeks.shift();
               _loc1_.destroy();
            }
         }
      }
   }
}

