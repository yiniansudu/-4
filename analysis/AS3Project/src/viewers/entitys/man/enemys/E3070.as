package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3070 extends MonsterEntity
   {
      
      private var _effect3_2s:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _effect3_2ms:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var _dieNum:int = 0;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3070()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.toAttack(param1);
         if(param1 == 74)
         {
            GameFrame.juggler.delayCall(toAttack,5000,74);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(_effect3_2s)
         {
            _loc2_ = 0;
            while(_loc2_ < _effect3_2s.length)
            {
               if(_effect3_2ms[_loc2_].currentFrame != _effect3_2ms[_loc2_].totalFrames)
               {
                  if(_effect3_2s[_loc2_].deleted == false)
                  {
                     _effect3_2s[_loc2_].bodyPosition.setxy(_effect3_2ms[_loc2_].x + _effect3_2ms[_loc2_].mc.x,_effect3_2ms[_loc2_].y + _effect3_2ms[_loc2_].mc.y);
                  }
               }
               else
               {
                  BattleModelManager.getIns().removeEntityByUid(_effect3_2s[_loc2_].Id,false);
                  _effect3_2s[_loc2_].destory();
               }
               _loc2_++;
            }
         }
         if(this._dieNum > 0)
         {
            this.isReadyCanAI = false;
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _skillConfigVo2 = skillConfigVo;
         GameFrame.juggler.delayCall(addEffect2_1,700);
      }
      
      private function addEffect2_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc3_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc1_)
         {
            _loc3_ = _loc1_.position.clone();
         }
         _loc3_.y = this.position.y;
         var _loc2_:SkillConfigVO = _skillConfigVo2;
         addSKillEntity("effect2_1",_loc2_,_loc3_,false,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc1_:Class = null;
         var _loc4_:Class = null;
         var _loc5_:Class = null;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc15_:int = 0;
         var _loc12_:Vector2D = null;
         var _loc13_:MovieClip = null;
         var _loc2_:Class = null;
         var _loc3_:Vector.<Texture> = undefined;
         var _loc14_:BitmapSprite = null;
         super.skill3();
         if(!_skillConfigVo3 && skillConfigVo)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         getRes();
         _loc8_ = 0;
         while(_loc8_ < _effect3_2s.length)
         {
            _effect3_2s[_loc8_].destory();
            _loc8_++;
         }
         _effect3_2s.length = 0;
         _loc9_ = 0;
         while(_loc9_ < _effect3_2ms.length)
         {
            _effect3_2ms[_loc9_].gotoAndPlay(1);
            _loc9_++;
         }
         var _loc7_:Array = [100,200,300,400,500,600,700,800,900,1000,1100];
         if(_effect3_2ms.length == 0)
         {
            _loc1_ = AssetManager.getIns().getAsset(_normalUrl).loaderInfo.applicationDomain.getDefinition("mc_piao1") as Class;
            _loc4_ = AssetManager.getIns().getAsset(_normalUrl).loaderInfo.applicationDomain.getDefinition("mc_piao2") as Class;
            _loc5_ = AssetManager.getIns().getAsset(_normalUrl).loaderInfo.applicationDomain.getDefinition("mc_piao3") as Class;
            _loc10_ = [_loc1_,_loc4_,_loc5_,_loc1_,_loc4_,_loc5_,_loc1_,_loc4_,_loc5_,_loc1_,_loc4_];
         }
         var _loc6_:Array = MathUtil.randNum(0,10);
         _loc11_ = 0;
         while(_loc11_ < 8)
         {
            _loc15_ = int(_loc6_[_loc11_]);
            _loc12_ = new Vector2D(_loc7_[_loc15_],this.position.y - 400);
            if(_effect3_2ms.length != 8)
            {
               _loc2_ = _loc10_[_loc15_];
               _loc13_ = new _loc2_();
               _effect3_2ms.push(_loc13_);
            }
            else
            {
               _loc13_ = _effect3_2ms[_loc11_];
            }
            _loc13_.x = _loc12_.x;
            _loc13_.y = _loc12_.y;
            _loc13_.gotoAndStop(1);
            _loc3_ = _assetDict["ac"]["effect3_1"];
            _loc14_ = new BitmapSprite(_loc3_);
            _loc14_.x = _loc12_.x;
            _loc14_.y = _loc12_.y;
            GameFrame.juggler.add(_loc14_);
            _loc14_.loop = false;
            _loc14_.playCompleteRemove = true;
            BattleMap.Ins.addChild(_loc14_);
            GameFrame.juggler.delayCall(addeffect3_1,600,_loc12_,_loc13_);
            _loc11_++;
         }
      }
      
      override protected function skill4() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         super.skill4();
         _skillConfigVo4 = skillConfigVo;
         var _loc3_:Array = [100,200,300,400,500,600,700,800,900,1000,1100];
         var _loc2_:Array = MathUtil.randNum(0,7);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc4_]);
            GameFrame.juggler.delayCall(addeffect4_1,_loc4_ * 500,new Vector2D(_loc3_[_loc1_],this.position.y - 400));
            _loc4_++;
         }
      }
      
      private function addeffect4_1(param1:Vector2D) : void
      {
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["effect4_1"];
         var _loc3_:BitmapSprite = new BitmapSprite(_loc2_);
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         GameFrame.juggler.add(_loc3_);
         _loc3_.loop = false;
         _loc3_.playCompleteRemove = true;
         BattleMap.Ins.addChild(_loc3_);
         GameFrame.juggler.delayCall(addeffect4_2,300,param1);
      }
      
      private function addeffect3_1(param1:Vector2D, param2:MovieClip) : void
      {
         var _loc4_:SkillConfigVO = this._skillConfigVo3;
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:SkillEntity = addSKillEntity("effect3_2",_loc4_,param1,true,this.userVo.campId);
         _effect3_2s.push(_loc3_);
         param2.gotoAndPlay(1);
      }
      
      private function addeffect4_2(param1:Vector2D) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc3_:SkillConfigVO = this._skillConfigVo4;
         var _loc2_:SkillEntity = addSKillEntity("effect3_2",_loc3_,param1,true,0);
         GameFrame.juggler.delayCall(addeffect4_21,300,param1,_loc2_);
      }
      
      private function addeffect4_21(param1:Vector2D, param2:SkillEntity) : void
      {
         var _loc5_:Vector2D = null;
         var _loc4_:Number = NaN;
         var _loc3_:SkillEntity = null;
         param2.destory();
         if(deleted || isDie)
         {
            return;
         }
         var _loc7_:SkillConfigVO = this._skillConfigVo4.clone();
         var _loc6_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc6_)
         {
            _loc5_ = _loc6_.position.subtract(param1);
            _loc4_ = _loc7_.shootSpeedX;
            _loc7_.shootSpeedX = Math.cos(_loc5_.angle) * _loc4_;
            _loc7_.shootSpeedY = Math.sin(_loc5_.angle) * _loc4_;
            _loc3_ = addSKillEntity("effect4_2",_loc7_,param1,true,this.userVo.campId);
            _loc3_.updateDirection(1);
         }
      }
      
      override public function setToDie() : void
      {
         _dieNum = _dieNum + 1;
         if(_dieNum == 1)
         {
            this.userVo.isDie = false;
            this.userVo.setHP(this.userVo.hpMax * 0.01);
            clearStiff();
            toAttack(74);
            ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
            this.isReadyCanAI = false;
         }
         else
         {
            super.setToDie();
         }
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(_dieNum > 0)
         {
            return param1 != 74;
         }
         if(param1 == 74)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
   }
}

