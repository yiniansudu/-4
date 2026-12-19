package viewers.entitys.man.skills.ts2
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SteerBase;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.MonsterConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.TS2Entity;
   
   public class TS2Skill1 extends SkillEntity
   {
      
      private var _arrow:SkillEntity;
      
      private var _steer:SteerBase;
      
      private var _seekPos:Vector2D;
      
      private var tar:Entity;
      
      public function TS2Skill1(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         if(_body)
         {
            _body.velocity.setxy(0,0);
         }
         super.advanceTime(param1);
         if(_steer)
         {
            if(tar)
            {
               if(tar.deleted)
               {
                  shootEnd();
                  return;
               }
               _seekPos.x = tar.position.x;
               _seekPos.y = tar.position.y - 50;
               try
               {
                  _seekPos.x += MonsterEntity(tar).direction * MonsterConfigVO(MonsterEntity(tar).manConfigVo).targetCenter.x;
                  _loc2_ = Number(MonsterConfigVO(MonsterEntity(tar).manConfigVo).targetCenter.y);
                  if(_loc2_ > -1)
                  {
                     _seekPos.y -= _loc2_;
                  }
               }
               catch(error:Error)
               {
               }
            }
            _steer.seek(_seekPos);
            _steer.advanceTime(param1);
            if(_body)
            {
               _body.position.setxy(_steer.Position.x,_steer.Position.y);
            }
         }
      }
      
      override public function setScreen(param1:Rectangle) : void
      {
         super.setScreen(param1);
         _seekPos = new Vector2D();
         _seekPos.x = this.position.x + this.direction * 1000;
         _seekPos.y = this.position.y - 50;
         _steer = new SteerBase();
         _steer.mass = 1.2;
         _steer.Position = this.position.clone();
         _steer.MaxSpeed = this.skillConfigVo.shootSpeedX / 30;
         var _loc3_:int = MathUtil.rand1_1();
         _steer.Velocity = new Vector2D(_steer.MaxSpeed * this.direction,_steer.MaxSpeed * _loc3_);
         var _loc2_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[3013,3027]);
         if(_loc2_.length > 0)
         {
            tar = _loc2_[0];
            _seekPos.x = tar.position.x;
            _seekPos.y = tar.position.y;
         }
      }
      
      override protected function onHit(param1:ICollide, param2:ICollide) : void
      {
         var _loc5_:ArrowShenJinStay = null;
         var _loc3_:Boolean = false;
         var _loc8_:BuffVO = null;
         var _loc4_:Vector.<Texture> = undefined;
         var _loc7_:Armature = null;
         var _loc6_:PlayerEntity = null;
         super.onHit(param1,param2);
         if(this.userVo.getHaveTsStayBuff() && param2 is RoleEntity)
         {
            _loc3_ = PlayerEntity(param2).arrowsts.length > 0;
            if(_loc3_)
            {
               _loc5_ = PlayerEntity(param2).arrowsts[0];
               _loc8_ = BuffModelManager.getIns().getManBuffById(PlayerEntity(param2).userVo.entitieId,TS2Entity.dmgRateEff2Buffid[_loc5_.currentFrame]);
               _loc5_.gotoFrame(_loc5_.currentFrame + 1);
               _loc5_.time = 0;
               BuffModelManager.getIns().createBuff([TS2Entity.dmgRateEff2Buffid[_loc5_.currentFrame]],[],1,PlayerEntity(param2).userVo,this.userVo);
               return;
            }
            _loc4_ = this.assetDict["ac"]["effect1_3"];
            _loc5_ = new ArrowShenJinStay(_loc4_);
            _loc7_ = this.getSkillArmatureAlone("effect1_3");
            if(_loc7_)
            {
               _loc7_.animation.stop();
               _loc7_.animation.gotoAndStop("effect1_3",0);
               _loc7_.animation.timeScale = 1;
               _loc5_.addChild(_loc7_.display as DisplayObject);
               _loc5_.addArmature(_loc7_);
            }
            _loc5_.play();
            _loc5_.name = Id.toString();
            _loc5_.x = 0;
            _loc5_.y = -PlayerEntity(param2).nowAnimation.height / 2;
            try
            {
               if(PlayerEntity(param2).assetDict["ac"]["idle"])
               {
                  _loc5_.y = PlayerEntity(param2).assetDict["ac"]["idle"][0].pivot.y / 2;
               }
            }
            catch(error:Error)
            {
               trace(error);
            }
            _loc5_.setArrowStay(PlayerEntity(param2),this.skillConfigVo.x,-PlayerEntity(param2).nowAnimation.height / 2);
            _loc6_ = param2 as PlayerEntity;
            if(_loc6_)
            {
               _loc6_.getDisplayLayer(2).addChild(_loc5_);
               _loc6_.addtsArrow(_loc5_);
            }
            _loc6_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.entitieId) as PlayerEntity;
            if(_loc6_)
            {
               _loc6_.addHitSYEntitys(_loc5_);
            }
         }
      }
   }
}

