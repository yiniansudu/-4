package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3654 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _effect3_1:SkillEntity;
      
      private var _effect5_1:SkillEntity;
      
      private var _hurt5Hp:int;
      
      private var _ismove:Boolean;
      
      public function E3654()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         super.advanceTime(param1);
         if(this._effect3_1 && this._effect3_1.deleted)
         {
            this._effect3_1 = null;
         }
         if(this._effect5_1 && this._effect5_1.deleted)
         {
            this._effect5_1 = null;
         }
         if(this._effect5_1)
         {
            if(this._effect5_1.deleted == false)
            {
               _loc2_ = this.position.clone();
               this._effect5_1.body.position.setxy(_loc2_.x,_loc2_.y);
            }
            else
            {
               this._effect5_1 = null;
            }
         }
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         if(!this._ismove)
         {
            super.updateBodyVelocity(param1);
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = this.skillConfigVo;
         }
         this._ismove = true;
         GameFrame.juggler.delayCall(this.setjump,165);
         GameFrame.juggler.delayCall(this.setdown,462);
         GameFrame.juggler.delayCall(this.setdownOver,660);
      }
      
      private function setdownOver() : void
      {
         this._ismove = false;
      }
      
      private function setjump() : void
      {
         var _loc2_:PlayerEntity = this.getHatredEntity();
         var _loc1_:Vector2D = _loc2_.position.subtract(this.position);
         var _loc4_:Number = _loc1_.x / 0.462 / 3;
         var _loc3_:Number = -300;
         this.body.velocity.setxy(_loc4_,_loc3_);
      }
      
      private function setdown() : void
      {
         var _loc1_:Number = 300;
         this.body.velocity.y = _loc1_;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = this.skillConfigVo;
         }
         GameFrame.juggler.delayCall(addskill3_1,594);
      }
      
      private function addskill3_1() : void
      {
         var _loc3_:Vector2D = this.position.clone();
         var _loc2_:PlayerEntity = this.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
         }
         var _loc1_:SkillEntity = addSKillEntity("effect3_1",this._skillConfigVo3,_loc3_,false,this.userVo.campId);
         this._effect3_1 = _loc1_;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = this.skillConfigVo;
         }
         GameFrame.juggler.delayCall(addskill4_1,825);
      }
      
      private function addskill4_1() : void
      {
         var _loc3_:Vector2D = this.position.clone();
         var _loc2_:PlayerEntity = this.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
         }
         _loc3_.y = 516;
         var _loc1_:SkillEntity = addSKillEntity("effect4_1",this._skillConfigVo4,_loc3_,false,this.userVo.campId);
         _loc1_.setLayerIndex(this.layerIndex - 5);
         BattleMap.Ins.swapManLayerChild();
         GameFrame.juggler.delayCall(addskill4_2,330,_loc3_);
      }
      
      private function addskill4_2(param1:Vector2D) : void
      {
         var _loc2_:SkillEntity = addSKillEntity("effect4_2",this._skillConfigVo4,param1,false,this.userVo.campId);
         _loc2_.setLayerIndex(this.layerIndex - 4);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         this._hurt5Hp = 0;
         GameFrame.juggler.delayCall(addskill5_1,825);
      }
      
      private function addskill5_1() : void
      {
         var _loc3_:Vector2D = this.position.clone();
         var _loc2_:SkillConfigVO = this._skillConfigVo5.clone();
         _loc2_.x = 0;
         _loc2_.y = 0;
         _loc2_.shootSpeedX = 0;
         _loc2_.shootSpeedY = 0;
         var _loc1_:SkillEntity = addSKillEntity("effect5_1",_loc2_,_loc3_,true,this.userVo.campId);
         _loc1_.setLayerIndex(this.layerIndex + 1);
         BattleMap.Ins.swapManLayerChild();
         this._effect5_1 = _loc1_;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         var _loc3_:Number = NaN;
         super.OnHurtAfter(param1,param2);
         if(this._effect5_1)
         {
            _hurt5Hp += param1;
            _loc3_ = 0.15;
            if(this.userVo.charID == 3655)
            {
               _loc3_ = 0.2;
            }
            if(_hurt5Hp >= this.userVo.hpMax * _loc3_)
            {
               eff5Over();
            }
         }
      }
      
      private function eff5Over() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(this._effect5_1)
         {
            this._effect5_1.destory();
            this._effect5_1 = null;
         }
         if(this._skillConfigVo5)
         {
            _loc1_ = this._skillConfigVo5.myBuff || [];
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_loc1_[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      override protected function onDie() : void
      {
         super.onDie();
         this.eff5Over();
      }
      
      override public function getRealCD() : Boolean
      {
         return false;
      }
   }
}

