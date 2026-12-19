package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E50027 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff2:Boolean;
      
      private var _eff4:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _eff3:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E50027()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_actionState == 72)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 16)
            {
               addEff2();
            }
         }
         else if(_actionState == 74)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 27)
            {
               addEff4();
            }
         }
         else if(_actionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 15)
            {
               addEff3();
            }
         }
         super.advanceTime(param1);
      }
      
      private function addEff3() : void
      {
         if(_eff3)
         {
            return;
         }
         _eff3 = true;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_ && _loc1_.deleted == false && _loc1_.userVo.isDie == false)
         {
            _loc2_ = _loc1_.position.clone();
         }
         _loc2_.y += 60;
         addSKillEntity("effect3_2",_skillConfigVo3,_loc2_,false,this.userVo.campId);
         addSKillEntity("effect3_1",_skillConfigVo3,_loc2_,false,this.userVo.campId,1,2,2,1000);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
         _eff2 = false;
      }
      
      override protected function skill4() : void
      {
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         _eff2 = _eff3 = _eff4 = false;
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
            "x":193,
            "y":-146,
            "sx":100,
            "sy":10
         },{
            "x":115,
            "y":-11,
            "sx":100,
            "sy":40
         },{
            "x":191,
            "y":-130,
            "sx":100,
            "sy":20
         },{
            "x":163,
            "y":-42,
            "sx":100,
            "sy":20
         },{
            "x":205,
            "y":-96,
            "sx":100,
            "sy":40
         }];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addEffect2_1,_loc2_ * 33 * 3,_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addEffect2_1(param1:Object) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo2;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += param1.x * this.direction;
         _loc3_.y += param1.y;
         _loc2_.shootThrough = 1;
         _loc2_.shootSpeedY = param1.sy;
         _loc2_.arrow = 1;
         addSKillEntity("effect2_1",_loc2_,_loc3_,true,userVo.campId);
      }
      
      private function addEff4() : void
      {
         var _loc2_:int = 0;
         if(_eff4)
         {
            return;
         }
         _eff4 = true;
         var _loc1_:Array = [{
            "x":233,
            "y":-10,
            "sca":0.78
         },{
            "x":431,
            "y":-10,
            "sca":1
         },{
            "x":703,
            "y":-10,
            "sca":1.25
         }];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addEffect4_1,_loc2_ * 33 * 21,_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addEffect4_1(param1:Object) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc3_:SkillConfigVO = _skillConfigVo4;
         var _loc4_:Vector2D = this.position.clone();
         _loc4_.x = _loc4_.x + param1.x * this.direction;
         _loc4_.y += param1.y;
         _loc4_.y = 600;
         var _loc2_:SkillEntity = addSKillEntity("effect4_1",_loc3_,_loc4_,true,userVo.campId);
         if(_loc2_)
         {
            _loc2_.display.scaleX = _loc2_.display.scaleY = param1.sca;
         }
      }
   }
}

