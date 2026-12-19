package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3666 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var url:String;
      
      private var mc_effect4_1:MovieClip;
      
      private var _nowMc:MovieClip;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3666()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Class = null;
         var _loc2_:int = _manConfigVo.resourcesId;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         url = _loc3_.getManNormalURL();
         super.onNormalTextureReady();
         _loc1_ = AssetManager.getIns().getClass(url,"mc_effect4_1");
         mc_effect4_1 = new _loc1_();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_effect2_1 && _effect2_1.deleted == false)
         {
            this.bodyPosition.x = _effect2_1.position.x;
            updateDisplay();
         }
         if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 18)
            {
               addeffect2_2();
            }
         }
         if(_nowMc)
         {
            _nowMc.gotoAndStop(_nowAnimation.currentFrame);
            if(_nowMc.currentFrame >= _nowMc.totalFrames && _nowMc.parent && _nowMc.parent.contains(_nowMc))
            {
               _nowMc.parent.removeChild(_nowMc);
               _nowMc = null;
            }
         }
      }
      
      private function addeffect2_2() : void
      {
         if(_effect2_2)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo.subs[0];
         _effect2_2 = addSKillEntity("effect2_2",_loc1_,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2 && skillConfigVo)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         _effect2_2 = null;
         if(_effect2_1)
         {
            _effect2_1.destory();
         }
         _effect2_1 = null;
         var _loc3_:SkillConfigVO = _skillConfigVo2;
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc2_)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         }
         if(!_loc2_)
         {
            return;
         }
         var _loc4_:Vector2D = this.position.clone();
         if(_loc4_.x > this.position.x)
         {
            _loc4_.x -= 100;
         }
         else if(_loc4_.x < this.position.x)
         {
            _loc4_.x += 100;
         }
         if(_loc4_.x < 100)
         {
            _loc4_.x = 100;
         }
         else if(_loc4_.x > this.screenRange.x + this.screenRange.width)
         {
            _loc4_.x = this.screenRange.x + this.screenRange.width - 100;
         }
         var _loc1_:Vector2D = _loc2_.position.subtract(_loc4_);
         _loc3_.shootSpeedX = Math.abs(_loc1_.x) / (_loc3_.shootTime / 1000) / 3;
         _effect2_1 = addSKillEntity("effect2_1",_loc3_,this.position.clone(),false,this.userVo.campId);
         _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
      
      override protected function skill3() : void
      {
         var _loc4_:SkillConfigVO = null;
         super.skill3();
         if(!_skillConfigVo3 && skillConfigVo)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         var _loc6_:int = 0;
         var _loc1_:int = 53;
         var _loc5_:int = 1;
         var _loc2_:int = 0;
         while(_loc5_ < 10)
         {
            _loc4_ = this._skillConfigVo3.clone();
            _loc4_.x = this._skillConfigVo3.x + _loc6_;
            _loc2_ = this.position.x + _loc4_.x * this.direction;
            if(!(_loc2_ > 0 && _loc2_ < this.screenRange.x + this.screenRange.width))
            {
               break;
            }
            GameFrame.juggler.delayCall(addSkill3_1,_loc1_ * 33,_loc4_,this.position.clone(),this.direction);
            _loc5_++;
            _loc6_ += 190;
         }
         var _loc3_:int = -1;
         if(this.direction == -1)
         {
            _loc3_ = 1;
         }
         _loc5_ = 1;
         _loc6_ = 190;
         while(_loc5_ < 10)
         {
            _loc4_ = this._skillConfigVo3.clone();
            _loc4_.x = this._skillConfigVo3.x + _loc6_;
            _loc2_ = this.position.x + _loc4_.x * _loc3_;
            if(!(_loc2_ > 0 && _loc2_ < this.screenRange.x + this.screenRange.width))
            {
               break;
            }
            GameFrame.juggler.delayCall(addSkill3_1,_loc1_ * 33,_loc4_,this.position.clone(),_loc3_);
            _loc5_++;
            _loc6_ += 190;
         }
      }
      
      private function addSkill3_1(param1:*, param2:Vector2D, param3:int) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,null,param3);
      }
      
      override protected function skill4() : void
      {
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:SkillConfigVO = null;
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(repos,429);
         GameFrame.juggler.delayCall(addSkill4_1,693);
         var _loc2_:Array = [[31,41],[37,-99],[38,167],[42,32],[49,41],[59,32],[64,-99],[66,41]];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc5_][0] - 16;
            _loc4_ = int(_loc2_[_loc5_][1]);
            _loc3_ = this._skillConfigVo4.clone();
            _loc3_.x = _loc4_;
            GameFrame.juggler.delayCall(addSkill4_2,_loc1_ * 33,_loc3_);
            _loc5_++;
         }
      }
      
      private function repos() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = this.position.clone();
         _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         if(!_loc2_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
         }
         if(!_loc2_)
         {
            _loc2_ = this.userVo.getHatredEntity();
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0 && !_loc2_)
         {
            _loc2_ = _loc1_[0];
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(RoleConfigVO(_loc2_.manConfigVo).targetCenter)
            {
               _loc3_.x += _loc2_.direction * RoleConfigVO(_loc2_.manConfigVo).targetCenter.x;
               _loc3_.y -= RoleConfigVO(_loc2_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc2_.manConfigVo).targetCenter.y == 0)
               {
                  _loc3_.y -= 60;
               }
            }
            else
            {
               _loc3_.y -= 60;
            }
            if(this.body)
            {
               _loc3_.y -= 10;
               this.body.position = new Vec2(_loc3_.x,_loc3_.y);
            }
         }
      }
      
      private function addSkill4_2(param1:SkillConfigVO) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Vector2D = this.position.clone();
         addSKillEntity(param1.assetLink[0],param1,_loc2_,true,this.userVo.campId);
      }
      
      private function addSkill4_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         _nowMc = mc_effect4_1;
         _nowMc.y = -300;
         Sprite(_nowAnimation).addChildAt(_nowMc,0);
      }
   }
}

