package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3069 extends MonsterEntity
   {
      
      private var _eff2:Boolean;
      
      private var _skill2:SkillConfigVO;
      
      public function E3069()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff2 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_actionState == 71)
         {
            if(_nowAnimation.currentFrame >= 24)
            {
            }
         }
         else if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 21)
            {
               addEff2();
            }
         }
         super.advanceTime(param1);
      }
      
      private function addEff1() : void
      {
      }
      
      private function addEff2() : void
      {
         var _loc2_:int = 0;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc1_:Array = [{
            "x":73,
            "y":-210,
            "sx":100,
            "sy":-10
         },{
            "x":-4,
            "y":-74,
            "sx":100,
            "sy":40
         },{
            "x":71,
            "y":-193,
            "sx":100,
            "sy":10
         },{
            "x":43,
            "y":-106,
            "sx":100,
            "sy":30
         },{
            "x":85,
            "y":-160,
            "sx":100,
            "sy":20
         }];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addEffect2_1,_loc2_ * 33 * 2,_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addEffect2_1(param1:Object) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(!_skill2)
         {
            _skill2 = _skillConfigVo;
         }
         var _loc2_:SkillConfigVO = _skill2.clone();
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += param1.x * this.direction;
         _loc3_.y += param1.y;
         _loc2_.shootThrough = 1;
         _loc2_.shootSpeedY = param1.sy;
         addSKillEntity("effect2_1",_loc2_,_loc3_,true,userVo.campId,1,2,2,1000);
         BattleMap.Ins.swapManLayerChild();
      }
   }
}

