package viewers.entitys.man.pets
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.enemys.E3858;
   
   public class P2011910 extends PetEntity
   {
      
      private var _son1:PlayerEntity;
      
      public function P2011910()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel != "toHide")
         {
            if(param1.frameLabel == "toSummonMonster")
            {
            }
         }
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         var _loc4_:Vec2 = BattleMap.Ins.lwpos;
         if(_loc4_)
         {
            if(param1.x - 200 <= _loc4_.x)
            {
               param1.x = _loc4_.x + 200;
            }
         }
         var _loc5_:Vec2 = BattleMap.Ins.rwpos;
         if(_loc5_)
         {
            if(param1.x > _loc5_.x - 200)
            {
               param1.x = _loc5_.x - 200;
            }
         }
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         super.onCreateUVOAtZhaoHuan(param1);
         if(param1)
         {
            param1.atk = this.userVo.allatk;
            param1.critical = this.userVo.allcritical;
            param1.hit = this.userVo.allhit;
            param1.lucky = this.userVo.alllucky;
            param1.protectedData.build(param1.cloneToObject());
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:Number = NaN;
         var _loc5_:SkillConfigVO = null;
         var _loc4_:* = undefined;
         var _loc3_:Number = NaN;
         super.addSon(param1);
         if(param1 is E3858)
         {
            if(_son1)
            {
               _son1.destory();
            }
            _son1 = param1 as PlayerEntity;
            _loc2_ = _son1.userVo.hpMax;
            _loc5_ = getSkillConfigVo(72).subs[0];
            if(SkillConfigVO(param1.userVo.configVo.skills["appearSkill"]))
            {
               _loc4_ = getSkillConfigVo(72).getRealLevel;
               SkillConfigVO(param1.userVo.configVo.skills["appearSkill"]).level = _loc4_;
            }
            _loc3_ = _loc5_.skillDefault + _loc5_.skillAdd;
            _son1.userVo.hpMax = this.userVo.hpMax * _loc3_;
            _son1.userVo.hp = _son1.userVo.hpMax;
            _son1.userVo.protectedData.setValue("hp",_son1.userVo.hp);
            _son1.userVo.protectedData.setValue("hpMax",_son1.userVo.hpMax);
            SimpleTextLog.getIns().log2("hpmax========",_loc2_,_son1.userVo.hpMax);
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_son1)
         {
            _son1.goToDie();
            _son1 = null;
         }
      }
   }
}

