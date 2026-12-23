package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3136 extends MonsterEntity
   {
      
      private var _sons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _sonIds:Array = [3147,3148,3149,3150,3151,3152,3153];
      
      private var _sonIds1:Array = [3147,3148,3149,3150,3151];
      
      private var _skillConfigVo0:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _sonAllAdded:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _appearMc:MovieClip;
      
      private var _canHurtTime:Number = -1;
      
      public function E3136()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         var _loc2_:int = _manConfigVo.resourcesId;
         var _loc4_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         var _loc1_:Class = _loc4_ ? AssetManager.getIns().getClass(_loc4_.getManNormalURL(),"mc_none") : null;
         if(!_loc1_)
         {
            return;
         }
         _appearMc = new _loc1_();
         _appearMc.gotoAndStop(1);
         this._display.getChildAt(0).visible = false;
         Sprite(this._display.getChildAt(1)).addChild(_appearMc);
      }
      
      override public function collided(param1:ICollide, param2:ICollide) : void
      {
         if(param2 != this)
         {
            return;
         }
         if(this._canHurtTime > 0)
         {
            super.collided(param1,param2);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:MonsterEntity = null;
         var _loc3_:int = 0;
         if(_appearMc)
         {
            if(_appearMc.currentFrame >= _appearMc.totalFrames)
            {
               if(_canHurtTime <= 0)
               {
                  _appearMc.gotoAndStop(1);
               }
               else
               {
                  _appearMc.stop();
               }
            }
         }
         if(_canHurtTime > 0)
         {
            _canHurtTime -= 33;
         }
         if(_sons.length < 7 && _sonAllAdded == false)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds[_sons.length]) as MonsterEntity;
            if(_loc2_)
            {
               _sons.push(_loc2_);
            }
         }
         else
         {
            _sonAllAdded = true;
         }
         if(_sonAllAdded)
         {
            _loc3_ = 0;
            while(_loc3_ < _sons.length)
            {
               if(_sons[_loc3_].isDie || _sons[_loc3_].deleted)
               {
                  _sons.splice(_loc3_,1);
                  break;
               }
               _loc3_++;
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["hurtStand"];
         var _loc3_:BitmapSprite = new BitmapSprite(_loc2_);
         GameFrame.juggler.add(_loc3_);
         _loc3_.loop = false;
         _loc3_.playCompleteRemove = true;
         this.display.addChild(_loc3_);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(_appearMc)
         {
            _appearMc.gotoAndPlay(2);
         }
         super.toAttack(param1);
      }
      
      override public function attack(param1:int = 41) : void
      {
         var _loc2_:SkillConfigVO = null;
         var _loc4_:Vector.<MonsterEntity> = undefined;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         super.attack(param1);
         if(_actionState == 41)
         {
            if(!_skillConfigVo0)
            {
               _skillConfigVo0 = skillConfigVo;
            }
            _loc2_ = _skillConfigVo0;
            _loc4_ = new Vector.<MonsterEntity>();
            _loc5_ = 0;
            while(_loc5_ < _sons.length)
            {
               if(_sonIds1.indexOf(_sons[_loc5_].manConfigVo.id) != -1)
               {
                  _loc4_.push(_sons[_loc5_]);
               }
               _loc5_++;
            }
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               GameFrame.juggler.delayCall(attack1,_loc3_ * 1000,_loc4_[_loc3_],_loc2_);
               _loc3_++;
            }
         }
      }
      
      override protected function skill1() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         super.skill1();
         var _loc2_:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
         _loc3_ = 0;
         while(_loc3_ < _sons.length)
         {
            if(_sonIds1.indexOf(_sons[_loc3_].manConfigVo.id) != -1)
            {
               _loc2_.push(_sons[_loc3_]);
            }
            _loc3_++;
         }
         _loc2_ = _loc2_.reverse();
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            GameFrame.juggler.delayCall(attack1,_loc1_ * 1000,_loc2_[_loc1_],skillConfigVo);
            _loc1_++;
         }
      }
      
      override protected function skill2() : void
      {
         var _loc1_:MonsterEntity = null;
         super.skill2();
         if(this.isDie || this.deleted)
         {
            return;
         }
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo2;
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds1[0]) as MonsterEntity;
         if(_loc1_)
         {
            attack1(_loc1_,_loc2_);
         }
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds1[2]) as MonsterEntity;
         if(_loc1_)
         {
            attack1(_loc1_,_loc2_);
         }
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds1[4]) as MonsterEntity;
         if(_loc1_)
         {
            attack1(_loc1_,_loc2_);
         }
      }
      
      override protected function skill3() : void
      {
         var _loc1_:MonsterEntity = null;
         super.skill3();
         if(this.isDie || this.deleted)
         {
            return;
         }
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo3;
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds1[1]) as MonsterEntity;
         if(_loc1_)
         {
            attack1(_loc1_,_loc2_);
         }
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds1[3]) as MonsterEntity;
         if(_loc1_)
         {
            attack1(_loc1_,_loc2_);
         }
      }
      
      override protected function skill4() : void
      {
         var _loc1_:MonsterEntity = null;
         super.skill4();
         if(this.isDie || this.deleted)
         {
            return;
         }
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         _skillConfigVo4.shootSpeedX = 100;
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds[_sonIds.length - 2]) as MonsterEntity;
         if(_loc1_)
         {
            GameFrame.juggler.delayCall(skill41,0,_loc1_);
         }
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds[_sonIds.length - 1]) as MonsterEntity;
         if(_loc1_)
         {
            GameFrame.juggler.delayCall(skill41,0,_loc1_);
         }
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc1_:SkillConfigVO = null;
         if(_actionState == 75)
         {
            if(!_skillConfigVo5)
            {
               _skillConfigVo5 = skillConfigVo;
               _loc1_ = _skillConfigVo5;
            }
         }
         super.onBeginSkil();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         var _loc1_:Vector2D = this.position.clone();
         GameFrame.juggler.delayCall(addSKillEntity,700,"effect5_1",_skillConfigVo5,_loc1_,true,this.userVo.campId);
         _canHurtTime = 10000;
      }
      
      private function attack1(param1:MonsterEntity, param2:SkillConfigVO) : void
      {
         var _loc3_:Vector2D = null;
         if(this.isDie || this.deleted)
         {
            return;
         }
         param1.toIdle();
         param1.toAttack(71);
         _loc3_ = param1.position.clone();
         _loc3_.y = 550;
         GameFrame.juggler.delayCall(addSKillEntity,1188,"effect1_1",param2,_loc3_,true,this.userVo.campId,1,2,2,this.layerIndex + 10);
      }
      
      private function skill41(param1:MonsterEntity) : void
      {
         var _loc7_:Vector2D = null;
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo4.clone();
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         _loc7_ = new Vector2D(param1.position.x + direction * 100,param1.position.y);
         if(_loc5_)
         {
            _loc7_ = _loc5_.position.clone();
         }
         var _loc4_:Vector2D = _loc7_.subtract(param1.position);
         _loc4_ = _loc4_.normalize();
         var _loc3_:Number = _loc6_.shootSpeedX;
         _loc4_ = _loc4_.multiply(_loc3_);
         _loc6_.shootSpeedX = _loc4_.x;
         _loc6_.shootSpeedY = _loc4_.y;
         param1.toIdle();
         param1.toAttack(71);
         _loc7_ = param1.position.clone();
         var _loc2_:int = 1;
         GameFrame.juggler.delayCall(addSKillEntitys2,1188,_loc6_,_loc7_,_loc2_);
      }
      
      private function addSKillEntitys2(param1:SkillConfigVO, param2:Vector2D, param3:int) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc4_:SkillEntity = addSKillEntity("effect2_1",param1,param2,true,this.userVo.campId,1,2,2,this.layerIndex + 10,null,param3);
      }
      
      override public function toDie() : void
      {
         var _loc1_:int = 0;
         if(_appearMc && _appearMc.parent && _appearMc.parent.contains(_appearMc))
         {
            _appearMc.parent.removeChild(_appearMc);
         }
         super.toDie();
         _loc1_ = 0;
         while(_loc1_ < _sons.length)
         {
            if(_sons[_loc1_].userVo.isDie == false)
            {
            }
            _sons[_loc1_].goToDie();
            _loc1_++;
         }
         _sons.length = 0;
      }
   }
}

