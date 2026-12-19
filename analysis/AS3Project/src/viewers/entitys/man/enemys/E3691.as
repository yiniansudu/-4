package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class E3691 extends MonsterEntity
   {
      
      private var mc_effect5_1:MovieClip;
      
      private var effect5_1_posArr:Array = [];
      
      private var effect5_1:SkillEntity;
      
      private var effect5_1pos:Array;
      
      private var effect5_1dir:int = 1;
      
      private var effect3_2s:Array = [];
      
      private var inEffect3_2Mans:Array = [];
      
      public function E3691()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(this.currentActionState == 43)
         {
            attack3();
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Vector2D = null;
         super.advanceTime(param1);
         if(this.effect5_1)
         {
            if(this.effect5_1pos.length > 0)
            {
               if(this.effect5_1dir == 1)
               {
                  _loc2_ = this.effect5_1pos.shift();
               }
               else
               {
                  _loc2_ = this.effect5_1pos.pop();
               }
               _loc3_ = new Vector2D(_loc2_[0],_loc2_[1]);
               _loc3_.x += this.position.x;
               _loc3_.y += this.position.y;
               this.effect5_1.bodyPosition.setxy(_loc3_.x,_loc3_.y);
            }
         }
      }
      
      private function attack3() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [[22,"attack3_1",20,[-149,-326],this.skillConfigVo.clone()],[26,"attack3_1",2,[-256,-210],this.skillConfigVo.clone()],[28,"attack3_1",28,[-287,-361],this.skillConfigVo.clone()],[30,"attack3_1",137,[179,-274],this.skillConfigVo.clone()],[33,"attack3_1",156,[252,-198],this.skillConfigVo.clone()],[37,"attack3_1",123,[94,-369],this.skillConfigVo.clone()],[39,"attack3_1",144,[260,-373],this.skillConfigVo.clone()]];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(this.addAttack3,_loc1_[_loc2_][0] * 33,_loc1_[_loc2_]);
            _loc2_++;
         }
         GameFrame.juggler.delayCall(this.addAttack3_2,858);
      }
      
      private function addAttack3_2() : void
      {
         var _loc2_:int = 0;
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc1_:Array = [410013,80162];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc1_[_loc2_] = _loc1_[_loc2_] * 100 + 0 + 1;
            _loc2_++;
         }
         BuffModelManager.getIns().createBuff(_loc1_,null,1,this.userVo);
      }
      
      private function addAttack3(param1:Array) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc4_:SkillConfigVO = param1[4];
         var _loc5_:Vector2D = new Vector2D(param1[3][0],param1[3][1]);
         _loc4_.x = _loc5_.x;
         _loc4_.y = _loc5_.y;
         _loc4_.assetLink = [param1[1]];
         _loc4_.shootSpeedX = 0;
         _loc4_.shootSpeedY = 0;
         var _loc3_:Number = 0.1;
         var _loc2_:Number = param1[2] / 180 * 3.141592653589793;
         _loc4_.shootSpeedX = Math.cos(_loc2_) * _loc3_;
         _loc4_.shootSpeedY = Math.sin(_loc2_) * _loc3_;
         _loc4_.isCanMove = false;
         _loc4_.arrow = 1;
         _loc4_.shootTime = 0;
         this.addSKillEntity(param1[1],_loc4_,this.position.clone(),false,this.userVo.campId);
      }
      
      override protected function skill1() : void
      {
         var _loc3_:int = 0;
         super.skill1();
         var _loc1_:Array = [[6,"effect1_1",45,[-186,-225],this.skillConfigVo.clone()],[16,"effect1_1",12,[-283,-131],this.skillConfigVo.clone()],[30,"effect1_1",50,[-328,-284],this.skillConfigVo.clone()],[41,"effect1_1",60,[66,-324],this.skillConfigVo.clone()]];
         var _loc2_:Array = [[23,"effect1_2",45,[-109,-300],this.skillConfigVo.clone()],[32,"effect1_2",12,[-220,-194],this.skillConfigVo.clone()],[49,"effect1_2",50,[-257,-344],this.skillConfigVo.clone()],[57,"effect1_2",60,[146,-377],this.skillConfigVo.clone()]];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(this.addAttack3,_loc1_[_loc3_][0] * 33,_loc1_[_loc3_]);
            GameFrame.juggler.delayCall(this.add_effect1_2,_loc2_[_loc3_][0] * 33,_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      private function add_effect1_2(param1:Array) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc5_:SkillConfigVO = param1[4];
         var _loc6_:Vector2D = new Vector2D(param1[3][0],param1[3][1]);
         _loc5_.x = _loc6_.x;
         _loc5_.y = _loc6_.y;
         var _loc4_:Number = _loc5_.shootSpeedX;
         _loc5_.shootSpeedX = 0;
         _loc5_.shootSpeedY = 0;
         var _loc3_:Number = param1[2] / 180 * 3.141592653589793;
         _loc5_.shootSpeedX = Math.cos(_loc3_) * _loc4_;
         _loc5_.shootSpeedY = Math.sin(_loc3_) * _loc4_;
         _loc5_.arrow = 1;
         _loc5_.shootTime = 3000;
         var _loc2_:SkillEntity = this.addSKillEntity(param1[1],_loc5_,this.position.clone(),false,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         _loc2_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc2_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override protected function skill2() : void
      {
         var _loc3_:int = 0;
         super.skill2();
         var _loc1_:Array = [[6,"effect1_1",0,[205,-225],this.skillConfigVo.clone()],[12,"effect1_1",0,[341,-173],this.skillConfigVo.clone()],[23,"effect1_1",0,[329,-275],this.skillConfigVo.clone()],[35,"effect1_1",0,[88,-308],this.skillConfigVo.clone()]];
         var _loc2_:Array = [[23,"effect1_2",150,[121,-258],this.skillConfigVo.clone()],[29,"effect1_2",130,[229,-184],this.skillConfigVo.clone()],[40,"effect1_2",160,[213,-335],this.skillConfigVo.clone()],[52,"effect1_2",120,[55,-333],this.skillConfigVo.clone()]];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(this.addAttack3,_loc1_[_loc3_][0] * 33,_loc1_[_loc3_]);
            GameFrame.juggler.delayCall(this.add_effect1_2,_loc2_[_loc3_][0] * 33,_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      override protected function skill3() : void
      {
         var _loc5_:int = 0;
         super.skill3();
         var _loc3_:SkillConfigVO = this.skillConfigVo.clone();
         _loc3_.buffId = [5016501];
         var _loc1_:Array = [[6,"effect3_1",0,[208,-262],_loc3_],[21,"effect3_1",-4.5,[-219,-249],_loc3_],[22,"effect3_1",-32,[290,-342],_loc3_],[24,"effect3_1",13,[-327,-201],_loc3_],[24,"effect3_1",-24,[303,-234],_loc3_],[28,"effect3_1",35,[-314,-330],_loc3_],[29,"effect3_1",12,[61,-337],_loc3_]];
         var _loc4_:int = 12;
         var _loc2_:Array = [[27,"effect3_2",0,[172,_loc4_],this.skillConfigVo.clone()],[31,"effect3_2",0,[-172,_loc4_],this.skillConfigVo.clone()],[31,"effect3_2",0,[516,_loc4_],this.skillConfigVo.clone()],[33,"effect3_2",0,[-334,_loc4_],this.skillConfigVo.clone()],[33,"effect3_2",0,[344,_loc4_],this.skillConfigVo.clone()],[37,"effect3_2",0,[-516,_loc4_],this.skillConfigVo.clone()],[38,"effect3_2",0,[0,_loc4_],this.skillConfigVo.clone()]];
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(this.addAttack3,_loc1_[_loc5_][0] * 33,_loc1_[_loc5_]);
            GameFrame.juggler.delayCall(this.add_effect3_2,_loc2_[_loc5_][0] * 33,_loc2_[_loc5_]);
            _loc5_++;
         }
      }
      
      private function add_effect3_2(param1:Array) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc7_:SkillConfigVO = param1[4];
         var _loc8_:Vector2D = new Vector2D(param1[3][0],param1[3][1]);
         _loc7_.x = _loc8_.x;
         _loc7_.y = _loc8_.y;
         var _loc4_:Number = _loc7_.shootSpeedX;
         _loc7_.shootSpeedX = 0;
         _loc7_.shootSpeedY = 0;
         var _loc3_:Number = param1[2] / 180 * 3.141592653589793;
         _loc7_.shootSpeedX = Math.cos(_loc3_) * _loc4_;
         _loc7_.shootSpeedY = Math.sin(_loc3_) * _loc4_;
         _loc7_.arrow = 1;
         _loc7_.shootTime = 10000;
         _loc7_.attMax = 0;
         _loc7_.alphaTo1 = 0.125;
         var _loc2_:SkillEntity = this.addSKillEntity(param1[1],_loc7_,this.position.clone(),true,this.userVo.campId,1,230,66,-1);
         _loc2_.display.alpha = 0;
         var _loc6_:Body = _loc2_.body;
         var _loc5_:BodyUserData = _loc6_.userData.data;
         _loc5_.gameObject = this;
         _loc5_.data = "ban";
         _loc6_.shapes.at(0).sensorEnabled = true;
         _loc6_.shapes.at(0).filter.sensorGroup = 1048576;
         _loc6_.shapes.at(0).filter.sensorMask = 1 | 2;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         var _loc1_:Class = null;
         var _loc2_:int = 0;
         super.skill5();
         if(!mc_effect5_1)
         {
            if(!_normalUrl)
            {
               getRes();
            }
            _loc1_ = AssetManager.getIns().getAsset(_normalUrl).loaderInfo.applicationDomain.getDefinition("mc_effect5_1") as Class;
            mc_effect5_1 = new _loc1_();
            _loc2_ = 1;
            while(_loc2_ <= mc_effect5_1.totalFrames)
            {
               mc_effect5_1.gotoAndStop(_loc2_);
               effect5_1_posArr.push([mc_effect5_1.mc.x,-85 + mc_effect5_1.mc.y]);
               _loc2_++;
            }
            trace("effect5_1_posArr=",effect5_1_posArr);
         }
         GameFrame.juggler.delayCall(this.add_effect5_1,924,this.skillConfigVo.clone());
      }
      
      private function add_effect5_1(param1:SkillConfigVO) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         param1.arrow = 0;
         param1.shootSpeedX = param1.shootSpeedY = 0;
         effect5_1pos = this.effect5_1_posArr.concat();
         var _loc3_:Vector2D = this.devLocal_getTargetPos();
         var _loc2_:Vector2D = this.position.subtract(_loc3_);
         if(_loc2_.x < 0)
         {
            effect5_1dir = 1;
         }
         else
         {
            effect5_1dir = -1;
         }
         effect5_1 = this.addSKillEntity(param1.assetLink[0],param1,this.position.clone(),true,this.userVo.campId,1,2,2,-1);
         advanceTime(0);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      public function OnSensorEnter(param1:Object) : void
      {
      }
      
      public function OnSensorEnter2(param1:Object, param2:Object) : void
      {
         if(param1 && param1.entity && param2 && param2.data == "ban")
         {
            if(param1.entity is RoleEntity == false)
            {
               return;
            }
            if(param1.entity.userVo.campId != this.userVo.campId)
            {
               inEffect3_2Mans.push(param1.entity);
               BuffModelManager.getIns().createBuff([5016401],null,1,param1.entity.userVo,this.userVo);
            }
         }
      }
      
      public function OnSensorExit(param1:Object) : void
      {
         var _loc2_:int = 0;
         param1;
         if(param1 && param1.entity)
         {
            _loc2_ = inEffect3_2Mans.indexOf(param1.entity);
            if(_loc2_ > -1)
            {
               inEffect3_2Mans.splice(_loc2_,1);
            }
            _loc2_ = inEffect3_2Mans.indexOf(param1.entity);
            if(_loc2_ < 0 && param1.entity.userVo)
            {
               BuffModelManager.getIns().delByconfigId(param1.entity.userVo.entitieId,5016401);
            }
         }
      }
      
      private function devLocal_getTargetPos() : Vector2D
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
            }
         }
         return _loc3_;
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["ef_hurtStand"];
         var _loc3_:BitmapSprite = new BitmapSprite(_loc2_,30);
         if(_loc3_)
         {
            _loc3_.loop = false;
            _loc3_.playCompleteRemove = true;
         }
         Sprite(this._display).addChild(_loc3_);
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(_loc3_);
         }
      }
      
      override public function toDie() : void
      {
         super.toDie();
         var _loc1_:RoleEntity = BattleModelManager.getIns().getPlayerByEntityChar(3692) as RoleEntity;
         if(_loc1_)
         {
            _loc1_.goToDie();
         }
         var _loc2_:RoleEntity = BattleModelManager.getIns().getPlayerByEntityChar(3693) as RoleEntity;
         if(_loc2_)
         {
            _loc2_.goToDie();
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param9 == -1)
         {
            param9 = this.layerIndex + 1;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

