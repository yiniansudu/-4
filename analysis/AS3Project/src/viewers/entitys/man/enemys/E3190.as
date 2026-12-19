package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3190 extends MonsterEntity
   {
      
      private var _eff2:Boolean;
      
      private var _eff4:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _releaseSon:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _sons:Vector.<Entity>;
      
      private var _hided:Boolean;
      
      public function E3190()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(currentActionState == 72)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 22)
            {
               addEff2();
            }
         }
         else if(currentActionState == 74)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 22)
            {
               addEff4();
            }
         }
         if(_sons && _sons.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _sons.length)
            {
               if(_sons[_loc2_])
               {
                  if(_sons[_loc2_].isDie || _sons[_loc2_].deleted)
                  {
                     _sons.splice(_loc2_,1);
                     break;
                  }
               }
               _loc2_++;
            }
         }
         if(_sons && _sons.length == 0)
         {
            _nowAnimation.resume();
            _sons = null;
            isReadyCanAI = true;
            _eff4 = false;
            _releaseSon = false;
         }
      }
      
      private function addEff2() : void
      {
         var _loc1_:SkillConfigVO = null;
         var _loc4_:int = 0;
         var _loc3_:Vector2D = null;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc2_:Array = [-200,0,200];
         _loc1_ = this._skillConfigVo2;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = this.position.clone();
            _loc3_.x += _loc2_[_loc4_];
            addSKillEntity("effect2_1",_loc1_,_loc3_,true,this.userVo.campId,1,2,2,0);
            _loc4_++;
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _eff2 = false;
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
      }
      
      override public function toIdle() : void
      {
         if(_eff4)
         {
            return;
         }
         super.toIdle();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         _eff4 = true;
         isReadyCanAI = false;
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         _releaseSon = false;
         _hided = false;
      }
      
      private function addEff4() : void
      {
         if(_hided)
         {
            return;
         }
         _hided = true;
         _releaseSon = true;
         _nowAnimation.pause();
         _sons = new Vector.<Entity>();
         checkZhaoHuan(_skillConfigVo4);
         _releaseSon = false;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc2_:Number = NaN;
         if(!param1)
         {
            return;
         }
         if(currentActionState != 74)
         {
            super.checkZhaoHuan(param1);
         }
         if(_releaseSon == true)
         {
            _loc2_ = 100;
            super.checkZhaoHuan(param1);
            param1 = param1.clone();
            param1.summonCoord = new Point(param1.summonCoord.x + 100,param1.summonCoord.y);
            super.checkZhaoHuan(param1);
            param1 = param1.clone();
            param1.summonCoord = new Point(param1.summonCoord.x + 100,param1.summonCoord.y);
            super.checkZhaoHuan(param1);
            param1 = param1.clone();
            param1.summonCoord = new Point(param1.summonCoord.x + 100,param1.summonCoord.y);
            super.checkZhaoHuan(param1);
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _sons.push(param1);
      }
   }
}

