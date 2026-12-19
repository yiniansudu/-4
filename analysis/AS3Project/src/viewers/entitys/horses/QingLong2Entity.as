package viewers.entitys.horses
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.filters.ColorMatrixFilter;
   import models.managers.BattleModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class QingLong2Entity extends HorseEntity
   {
      
      private var _canZ1:Boolean;
      
      private var _canZ2:Boolean;
      
      private var _effect1_1:SkillEntity;
      
      private var _nowMc:MovieClip;
      
      private var url:String;
      
      private var _xis:Vector.<Object> = new Vector.<Object>();
      
      private var _xi:Boolean;
      
      private var _fan:Boolean;
      
      private var _skill1Rotation:Number;
      
      private var grayFilter:ColorMatrixFilter = new ColorMatrixFilter([0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0,0,0,1,0]);
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skill3:Boolean;
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_2:SkillEntity;
      
      private var _isR:Boolean;
      
      private var mc:MovieClip;
      
      public function QingLong2Entity()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      private function addeff1_1(param1:SkillConfigVO, param2:Vector2D) : SkillEntity
      {
         if(isDie || deleted)
         {
            return null;
         }
         if(!param1.assetLink || param1.assetLink.length < 1)
         {
            throw new Error(param1.name + "assetLink=null");
         }
         var _loc3_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         _loc3_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
         return _loc3_;
      }
      
      override protected function skill2() : void
      {
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = this.skillConfigVo;
         }
         super.skill2();
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = this._skillConfigVo2.clone();
         _loc1_.shootSpeedY = -50;
         GameFrame.juggler.delayCall(addSKillEntity,_loc1_.shootFrame * 33 + 33,"effect2_1",_loc1_,_loc2_,true,this.userVo.campId);
         _loc1_ = this._skillConfigVo2.clone();
         _loc1_.shootSpeedY = 50;
         GameFrame.juggler.delayCall(addSKillEntity,_loc1_.shootFrame * 33 + 33,"effect2_1",_loc1_,_loc2_,true,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      private function addEff31() : void
      {
         var _loc3_:Vector2D = null;
         var _loc4_:SkillConfigVO = _skillConfigVo3.clone();
         var _loc5_:Vector2D = this.position.clone();
         var _loc1_:Vector2D = new Vector2D();
         if(this.userVo.getHatredEntity())
         {
            _loc1_ = this.userVo.getHatredEntity().position.clone();
            _loc3_ = _loc1_.subtract(_loc5_);
            _loc4_.shootSpeedY = Math.sin(_loc3_.angle) * _loc4_.shootSpeedX;
            _loc4_.shootSpeedX = Math.abs(Math.cos(_loc3_.angle) * _loc4_.shootSpeedX);
         }
         var _loc2_:SkillEntity = addSKillEntity("effect3_1",_loc4_,_loc5_,true,this.userVo.campId);
      }
      
      override protected function skill4() : void
      {
         var _loc1_:int = 0;
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            GameFrame.juggler.delayCall(addSkill4,660 + _loc1_ * 330);
            _loc1_++;
         }
      }
      
      private function addSkill4() : void
      {
         var _loc2_:SkillConfigVO = null;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc6_:Vector2D = this.position.clone();
         var _loc1_:Array = MathUtil.randNum(0,5);
         var _loc5_:Number = BattleModelManager.getIns().viewPort.x;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            if(_loc1_[_loc3_] < 3)
            {
               _loc2_ = _skillConfigVo4.clone();
               _loc4_ = _loc5_ + Math.random() * 1000 + -200;
               if(this.direction == -1)
               {
                  _loc4_ += 310;
               }
               addeff4_1(_loc2_,new Vector2D(_loc4_,-120 * Math.random() + BattleModelManager.getIns().viewPort.y));
            }
            _loc3_++;
         }
      }
      
      private function addeff4_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(!param1.assetLink || param1.assetLink.length < 1)
         {
            throw new Error(param1.name + "assetLink=null");
         }
         var _loc3_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         _loc3_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Array = null;
         var _loc17_:PlayerEntity = null;
         var _loc16_:Vector2D = null;
         if(param1 == "effect1_1")
         {
            _loc15_ = BattleModelManager.getIns().getManInNearViewByX(this,[]);
            if(_loc15_ && _loc15_.length > 0)
            {
               _loc17_ = _loc15_[0];
            }
            param3 = param3.clone();
            param3.y = -100 + BattleModelManager.getIns().viewPort.y;
            if(_loc17_)
            {
               _loc16_ = _loc17_.position.clone();
               param3.x = _loc16_.x;
            }
            param10 = SkillArrowGround;
         }
         else if(param1 == "effect2_1")
         {
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect1_1")
         {
            _loc14_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc14_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
         }
         return _loc14_;
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc3_:String = ActionState.getName(param1);
         var _loc4_:int = 0;
         if(_direction == -1)
         {
            _loc4_ = 1;
         }
         if(param1 == 2 || param1 == ActionState.GET_UP || param1 == 5 || param1 == 41 || param1 == 71 || param1 == 72)
         {
            _loc3_ = ActionState.getName(1);
         }
         return _assetDict["hb"][_loc3_][_loc4_];
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param2)
         {
            param2.x = 40 * this.direction;
            param2.y = -60;
         }
      }
      
      override protected function onUpdateBuffEffectDir(param1:BuffEffectEntity) : void
      {
         if(param1)
         {
            param1.x = 40 * param1.scaleX;
            param1.y = -60;
         }
      }
   }
}

