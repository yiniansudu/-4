package viewers.entitys.man.enemys
{
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4247 extends MonsterEntity
   {
      
      private var skill3_poss:Array;
      
      private var _lifeTime:int;
      
      public function E4247()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.skill3_poss = this.userVo.configVo.param2.logic.skill3.effect3_3_poss;
            this._lifeTime = this.userVo.configVo.param2.lifeTime || 10000;
         }
      }
      
      override protected function skill3() : void
      {
         MathUtil.randArr(this.skill3_poss);
         super.skill3();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this._lifeTime > 0)
         {
            this._lifeTime -= param1;
            if(this._lifeTime <= 0)
            {
               this._lifeTime = 0;
               this.goToDie();
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Object = null;
         if(param1 == "effect3_3")
         {
            param3 = param3.clone();
            _loc15_ = this.skill3_poss.shift();
            this.skill3_poss.push(_loc15_);
            param3.setXY(_loc15_[0],_loc15_[1]);
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
   }
}

