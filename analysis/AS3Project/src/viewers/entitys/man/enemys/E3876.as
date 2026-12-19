package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.skills.SkillParam;
   import models.skills.SkillTeleport;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3876 extends MonsterEntity
   {
      
      private var effect1_2_pos:Vector2D;
      
      private var _effect1_2:SkillEntity;
      
      private var _effect1_2Frame:int = 0;
      
      private var skill2_teleportTime:int;
      
      private var skill2_delEffect1_2Time:int;
      
      public function E3876()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         skill2_teleportTime = 495;
         skill2_delEffect1_2Time = 990;
         try
         {
            if(this.userVo.configVo.param2)
            {
               SimpleTextLog.getIns().log2("this.userVo.configVo.param=",this.userVo.configVo.param);
               this.skill2_teleportTime = this.userVo.configVo.param2.skill2.teleportTime;
               this.skill2_delEffect1_2Time = this.userVo.configVo.param2.skill2.delEffect1_2Time;
            }
         }
         catch(error:Error)
         {
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this._effect1_2)
         {
            this._effect1_2Frame += param1;
            if(this._effect1_2Frame >= this.skill2_delEffect1_2Time)
            {
               this._effect1_2.destory();
               this._effect1_2 = null;
               if(_AI)
               {
                  _AI.destroyByStop();
               }
               clearStiff();
               toIdle();
               isReadyCanAI = true;
            }
         }
      }
      
      override public function addSKillEntityOnSkillBulleAfter(param1:SkillEntity, param2:SkillParam) : void
      {
         super.addSKillEntityOnSkillBulleAfter(param1,param2);
         if(param2 && param2.assetLink[0])
         {
            if(param2.assetLink[0] == "effect1_1")
            {
               if(param1 && param1.body)
               {
                  param1.body.shapes.at(0).filter.collisionMask = param1.body.shapes.at(0).filter.collisionMask | 0x200000;
               }
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect1_2")
         {
            effect1_2_pos = param3;
            _effect1_2Frame = 0;
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            this.toAttack(72);
            this._effect1_2 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function skill2() : void
      {
         GameFrame.juggler.delayCall(toskill2_1,this.skill2_teleportTime);
      }
      
      private function toskill2_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Vector2D = effect1_2_pos;
         var _loc1_:Object = {
            "x":0,
            "y":0,
            "pos":_loc2_,
            "shootFrame":0,
            "type":"teleport",
            "locateTarget":0
         };
         new SkillTeleport(this,new SkillParam(_loc1_),null);
      }
   }
}

