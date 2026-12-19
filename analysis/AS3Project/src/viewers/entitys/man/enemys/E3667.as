package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3667 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var url:String;
      
      private var effect3_1:Class;
      
      private var eff3Mcs:Array = [];
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3667()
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
         _loc1_ = AssetManager.getIns().getClass(url,"effect3_1");
         effect3_1 = _loc1_;
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1 && skillConfigVo)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo1;
         GameFrame.juggler.delayCall(this.addEff1,1155,_loc1_);
         GameFrame.juggler.delayCall(this.addEff1,1650,_loc1_);
      }
      
      private function addEff1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.addSKillEntity(param1.assetLink[0],param1,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         var _loc2_:Vector2D = this.devLocal_getTargetPos();
         var _loc3_:Vector2D = _loc2_.subtract(this.position);
         var _loc1_:int = _loc3_.x > 0 ? 1 : -1;
         this.updateDirection(_loc1_);
         if(!_skillConfigVo3 && skillConfigVo)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addEff3,825);
      }
      
      private function addEff3() : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc5_:Point = new Point(940 / 2,590 / 2);
         var _loc6_:Point = BattleMap.Ins.globalToLocal(_loc5_);
         _loc6_.x = this.position.x + this.direction * 186;
         _loc6_.y = this.position.y + -73;
         var _loc4_:int = 6;
         var _loc1_:Number = 1.5707963267948966;
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            _loc7_ = Math.cos(_loc1_) * 54;
            _loc3_ = Math.sin(_loc1_) * 54;
            _loc2_ = new effect3_1();
            _loc2_.x = _loc6_.x + _loc7_;
            _loc2_.y = _loc6_.y + _loc3_;
            _loc2_["pos"] = new Vector2D(_loc2_.x,_loc2_.y);
            BattleMap.Ins.addChild1(_loc2_);
            this.eff3Mcs.push(_loc2_);
            _loc1_ += 3.141592653589793 * 2 / _loc4_;
            GameFrame.juggler.delayCall(this.shootEff3,_loc8_ * 500,_loc2_);
            _loc8_++;
         }
      }
      
      private function shootEff3(param1:MovieClip) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         param1.parent.removeChild(param1);
         var _loc4_:Vector2D = this.devLocal_getTargetPos();
         var _loc3_:Vector2D = _loc4_.subtract(param1["pos"]);
         var _loc5_:SkillConfigVO = _skillConfigVo3.clone();
         _loc5_.assetLink = ["effect3_1"];
         _loc5_.shootFrame = -1;
         if(_skillConfigVo3.shootSpeedX < 1)
         {
            _skillConfigVo3.shootSpeedX = 1000;
         }
         _loc5_.shootSpeedX = Math.cos(_loc3_.angle) * _skillConfigVo3.shootSpeedX;
         _loc5_.shootSpeedY = Math.sin(_loc3_.angle) * _skillConfigVo3.shootSpeedX;
         if(_loc5_.shootTime < 1)
         {
            _loc5_.shootTime = 300;
         }
         var _loc2_:int = 1;
         this.addSKillEntity(_loc5_.assetLink[0],_loc5_,new Vector2D(param1.x,param1.y),true,this.userVo.campId,1,2,2,-1,null,_loc2_);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         var _loc2_:Vector2D = this.devLocal_getTargetPos();
         var _loc3_:Vector2D = _loc2_.subtract(this.position);
         var _loc1_:int = _loc3_.x > 0 ? 1 : -1;
         this.updateDirection(_loc1_);
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(this.addEff4,726);
      }
      
      private function addEff4() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc5_:SkillConfigVO = _skillConfigVo4.clone();
         if(_loc5_.x == 0)
         {
            _loc5_.x = 27;
         }
         if(_loc5_.y == 0)
         {
            _loc5_.y = -75;
         }
         _loc5_.shootThrough = 1;
         if(_loc5_.shootSpeedX == 0)
         {
            _loc5_.shootSpeedX = 80;
         }
         if(_loc5_.shootSpeedY == 0)
         {
            _loc5_.shootSpeedY = -400;
         }
         if(_loc5_.shootTime < 1)
         {
            _loc5_.shootTime = 3300;
         }
         var _loc1_:SkillEntity = addSKillEntity("effect4_1",_loc5_,this.position.clone(),true,2,1,2,2,-1,Skill3277_4);
         _loc1_.updateDirection(1);
         var _loc2_:Body = Physics.Ins.createCircle2(new Rectangle(_loc1_.position.x,_loc1_.position.y,50,50),new Vec2());
         _loc2_.allowRotation = true;
         var _loc4_:BodyUserData = new BodyUserData();
         _loc4_.entity = _loc1_;
         _loc4_.group = "monster";
         _loc2_.userData.data = _loc4_;
         _loc2_.velocity = new Vec2(_loc5_.shootSpeedX * this.direction,_loc5_.shootSpeedY);
         var _loc3_:Material = new Material(2,0,0,1,0);
         _loc2_.gravMassScale = 4;
         _loc2_.shapes.at(0).material = _loc3_;
         _loc2_.shapes.at(0).filter.collisionGroup = 1;
         _loc2_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         Skill3277_4(_loc1_).add(_loc2_,this.onCollideGround);
      }
      
      private function onCollideGround(param1:BodyUserData, param2:Vec2) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc3_:SkillEntity = null;
         if(param1 && param1.group == "ground")
         {
            _loc4_ = _skillConfigVo4.clone();
            _loc4_.shootFrame = -1;
            _loc4_.shootSpeedX = _loc4_.shootSpeedY = 0;
            _loc3_ = addSKillEntity("effect4_2",_loc4_,new Vector2D(param2.x,param2.y),false,this.userVo.campId);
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
   }
}

