package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3474 extends MonsterEntity
   {
      
      private var Effect5Pos2:Vector.<Vector2D>;
      
      private var _tempEffect5poss:Vector.<Vector2D>;
      
      public function E3474()
      {
         super();
         Effect5Pos2 = new <Vector2D>[new Vector2D(1100),new Vector2D(1000),new Vector2D(900),new Vector2D(800),new Vector2D(700),new Vector2D(600),new Vector2D(500),new Vector2D(400),new Vector2D(300),new Vector2D(200)];
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _tempEffect5poss = Effect5Pos2.concat();
         var _loc1_:SkillConfigVO = _skillConfigVo.clone();
         GameFrame.juggler.delayCall(addeff2_1,33,_loc1_);
      }
      
      private function addeff2_1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted || !param1 || _tempEffect5poss.length < 1)
         {
            return;
         }
         var _loc2_:Vector2D = _tempEffect5poss.shift();
         _loc2_ = _loc2_.clone();
         _loc2_.x += this.screenRange.x;
         _loc2_.y = 1100;
         addSKillEntity("effect2_1",param1,_loc2_,false,this.userVo.campId);
         GameFrame.juggler.delayCall(addeff2_1,330,param1);
      }
   }
}

