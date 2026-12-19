package viewers.entitys.horses
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.managers.DragonResourceManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class WenYuEntity extends HorseEntity
   {
      
      private var _skil1:SkillConfigVO;
      
      private var ar:Array;
      
      private var poss:Array;
      
      private var mc_effect2_3:MovieClip;
      
      private var effect2_1:SkillEntity;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var effect3_1:SkillEntity;
      
      private var armature2:Armature;
      
      private var eff2Center:int = 100;
      
      private var angs:Array;
      
      private var sk_effect2_3s:Array;
      
      private var eff2Postion:Vector2D;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function WenYuEntity()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc3_:String = null;
         var _loc1_:NativeFactory = null;
         var _loc2_:Armature = null;
         super.onNormalTextureReady();
         if(this is RoleEntity && this.assetDict && this.assetDict["armature"])
         {
            _loc3_ = this.assetDict["armature"];
            _loc1_ = DragonResourceManager.getIns().getFactory(_loc3_);
            _loc2_ = _loc1_.buildArmature("res2");
            if(_loc2_)
            {
               _loc2_.animation.gotoAndPlay("idle");
               this.display.addChild(_loc2_.display as DisplayObject);
            }
            this.armature2 = _loc2_;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:SkillEntity = null;
         var _loc9_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Vector.<ICollide> = undefined;
         var _loc8_:int = 0;
         var _loc4_:SkillEntity = null;
         if(deleted)
         {
            return;
         }
         super.advanceTime(param1);
         if(this.armature2)
         {
            this.armature2.advanceTime(param1 / 1000);
            this.armature2.display.scaleX = this.direction;
         }
         if(mc_effect2_3)
         {
            _loc2_ = mc_effect2_3.currentFrame + 1;
            mc_effect2_3.gotoAndStop(_loc2_);
            if(_loc2_ >= mc_effect2_3.totalFrames)
            {
               this.addEffect2_3(Vector2D.weak(mc_effect2_3.x,mc_effect2_3.y));
               mc_effect2_3.parent.removeChild(mc_effect2_3);
               mc_effect2_3 = null;
            }
         }
         if(this.sk_effect2_3s)
         {
            _loc7_ = 0;
            while(_loc7_ < this.sk_effect2_3s.length)
            {
               var _loc10_:int = _loc7_;
               var _loc11_:Number = this.angs[_loc10_] + 10;
               this.angs[_loc10_] = _loc11_;
               _loc3_ = this.sk_effect2_3s[_loc7_];
               if(_loc3_ && _loc3_.deleted == false)
               {
                  if(_loc3_.bodyPosition)
                  {
                     _loc9_ = Math.cos(this.angs[_loc7_] / 180 * 3.141592653589793) * this.eff2Center + this.eff2Postion.x;
                     _loc5_ = Math.sin(this.angs[_loc7_] / 180 * 3.141592653589793) * this.eff2Center + this.eff2Postion.y;
                     _loc3_.bodyPosition.setxy(_loc9_,_loc5_);
                  }
               }
               _loc7_++;
            }
         }
         if(effect2_1)
         {
            _loc6_ = BattleModelManager.getIns().getCamp1Att();
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc4_ = _loc6_[_loc8_] as SkillEntity;
               if(_loc4_)
               {
                  if(_loc4_.userVo == this.userVo)
                  {
                     if(_loc4_.effName == "effect2_2")
                     {
                        if(_loc4_.nowAnimation.currentFrame >= 7)
                        {
                           effect2_1 = null;
                           this.skill2_3(_loc4_.position.clone());
                        }
                     }
                  }
               }
               _loc8_++;
            }
         }
         if(effect3_1)
         {
            if(effect3_1.deleted || effect3_1.isDie)
            {
               effect3_1 = null;
            }
         }
         if(effect3_1)
         {
            if(effect3_1.bodyPosition)
            {
               effect3_1.bodyPosition.setxy(this.position.x,this.position.y);
            }
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = skillConfigVo;
         }
      }
      
      private function addEffect2_3(param1:Vector2D) : void
      {
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc2_:Vector2D = null;
         var _loc3_:SkillEntity = null;
         this.sk_effect2_3s = [];
         this.eff2Center = 100;
         this.eff2Postion = param1;
         this.angs = [0,90,180,270];
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc4_ = this._skillConfigVo2.clone();
            _loc4_.assetLink = ["effect2_3"];
            _loc4_.shootFrame = -1;
            _loc4_.shootSpeedX = 0;
            _loc4_.shootSpeedY = 0;
            _loc4_.shootDisDelay = 0;
            _loc4_.hurtDelay = 0;
            _loc4_.alone = 1;
            _loc4_.shootTime = 2000;
            _loc4_.shootThrough = 1;
            _loc4_.attMax = 3;
            _loc4_.attInterval = 267;
            _loc2_ = param1.clone();
            _loc2_.x = Math.cos(this.angs[_loc5_] / 180 * 3.141592653589793) * this.eff2Center + param1.x;
            _loc2_.y = Math.sin(this.angs[_loc5_] / 180 * 3.141592653589793) * this.eff2Center + param1.y;
            _loc3_ = addSKillEntity(_loc4_.assetLink[0],_loc4_,param1,true,this.userVo.campId);
            this.sk_effect2_3s.push(_loc3_);
            _loc5_++;
         }
      }
      
      private function skill2_3(param1:Vector2D) : void
      {
         var _loc2_:Class = assetItem.loaderInfo.applicationDomain.getDefinition("mc_effect2_3") as Class;
         if(_loc2_)
         {
            mc_effect2_3 = new _loc2_();
            mc_effect2_3.gotoAndPlay(1);
            mc_effect2_3.scaleX = 1;
            BattleMap.Ins.addChild1(mc_effect2_3);
            mc_effect2_3.x = param1.x;
            mc_effect2_3.y = param1.y;
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         var _loc1_:int = 0;
         super.skill4();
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
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      private function addEff1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Vector2D = poss.shift();
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",_skil1,_loc2_,true,userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect2_1")
         {
            effect2_1 = _loc14_;
         }
         else if(param1 == "effect3_1")
         {
            effect3_1 = _loc14_;
         }
         return _loc14_;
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
      
      override public function destory() : void
      {
         super.destory();
         if(this.effect2_1)
         {
            this.effect2_1.destory();
            this.effect2_1 = null;
         }
         if(this.effect3_1)
         {
            this.effect3_1.destory();
            this.effect3_1 = null;
         }
         if(this.armature2)
         {
            this.armature2.dispose();
            this.armature2 = null;
         }
      }
   }
}

