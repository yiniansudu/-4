package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4046 extends MonsterEntity
   {
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_1_1:SkillEntity;
      
      private var _lifeTime:int;
      
      public function E4046()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.setLifeTime(this.userVo.configVo.param2.lifeTime || 10000);
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         toAttack(71);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this._effect4_1 && this.body)
         {
            this.body.position.setxy(this._effect4_1.position.x,this._effect4_1.position.y);
         }
      }
      
      override public function setToDie() : void
      {
         super.setToDie();
         if(this._effect4_1)
         {
            this._effect4_1.destory();
         }
         this._effect4_1 = null;
         if(this._effect4_1_1)
         {
            this._effect4_1_1.destory();
         }
         this._effect4_1_1 = null;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect4_1")
         {
            this._effect4_1 = _loc14_;
         }
         else if(param1 == "effect4_1_1")
         {
            this._effect4_1_1 = _loc14_;
         }
         else if(param1 == "effect4_2")
         {
            this.goToDie();
         }
         return _loc14_;
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         if(!BattleModelManager.isAttack(param2,_attackUserVo,false))
         {
            param1 = 0;
         }
         return super.onHurtCalDamageAfter(param1,param2);
      }
   }
}

