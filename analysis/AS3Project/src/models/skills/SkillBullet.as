package models.skills
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.AttackInfoVO;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import utils.Physics;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   import viewers.entitys.man.enemys.skills.SkillArrowGroundStay3;
   import viewers.entitys.man.enemys.skills.SkillCircleBody;
   import viewers.entitys.man.enemys.skills.SkillReverseCollideWall;
   import viewers.entitys.man.skills.szs.SZSkill2;
   import viewers.entitys.man.skills.szs.SZSkillArrowGround;
   import viewers.entitys.man.skills.szs.ZYSkill2;
   
   public class SkillBullet extends SkillControl
   {
      
      private static var _id:int = 0;
      
      private var shooted:Boolean;
      
      public var pos:Vector2D;
      
      public var dir:int;
      
      public var otherData:Object;
      
      protected var _skillEntity:SkillEntity;
      
      public function SkillBullet(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
         buildSkc(param2);
      }
      
      public function get skillEntity() : SkillEntity
      {
         return _skillEntity;
      }
      
      private function buildSkc(param1:SkillParam) : void
      {
         var _loc2_:*;
         if(otherData)
         {
            return;
         }
         for(_loc2_ in param1.cfg)
         {
            try
            {
               if(_loc2_ != "type")
               {
                  skc[_loc2_] = param1.cfg[_loc2_];
               }
            }
            catch(error:Error)
            {
            }
         }
         otherData = this.cfg;
      }
      
      override public function start() : void
      {
         super.start();
         if(this.delay <= 0)
         {
            if(!otherData)
            {
               this.buildSkc(this.cfg);
            }
            this.advanceTime(0);
         }
      }
      
      private function attackedCallBack(param1:AttackInfoVO) : void
      {
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         super.doAdvanceTime(param1);
         if(!shooted)
         {
            shooted = true;
            if(this.cfg.syncAcState == 1 && this.man && this.currManActionState != this.man.currentActionState)
            {
               this.flagDel();
               return;
            }
            onShoot();
         }
         else if(this.cfg.followAcState && this.currManActionState != this.man.currentActionState)
         {
            this.flagDel();
            if(_skillEntity)
            {
               _skillEntity.destory();
               _skillEntity = null;
            }
         }
      }
      
      protected function onShoot() : void
      {
         var _loc6_:int;
         var _loc4_:int;
         var _loc2_:Class;
         var _loc7_:Body = null;
         var _loc5_:Vector2D = null;
         var _loc1_:Number = Number(NaN);
         var _loc3_:int = -1;
         if(cfg.cfg.hasOwnProperty("layerIndex"))
         {
            _loc3_ = cfg.layerIndex;
         }
         this.pos = this.man.position;
         if(this.cfg.cfg.fromPos)
         {
            this.pos = this.cfg.cfg.fromPos;
         }
         this.dir = this.cfg.dir;
         onShootBefore();
         _loc6_ = 2;
         _loc4_ = 2;
         _loc2_ = null;
         if(cfg.stayGround > 0)
         {
            _loc2_ = SkillArrowGroundStay3;
         }
         else if(cfg.circleBody > 0)
         {
            _loc2_ = SkillCircleBody;
            _loc7_ = this.createCircle(new Vector2D(pos.x + skc.x * this.man.direction,pos.y + skc.y),cfg.circleBody,this.skc.shootSpeedX * this.man.direction,this.skc.shootSpeedY);
         }
         else if(cfg.collideGroundBomb > 0)
         {
            _loc2_ = SkillArrowGround;
            if(cfg.isSzSkill)
            {
               _loc2_ = SZSkillArrowGround;
            }
         }
         else if(cfg.reverseCollideWall)
         {
            _loc2_ = SkillReverseCollideWall;
            if(cfg.cfg.reverseCollideWall > 1)
            {
               _loc6_ = _loc4_ = int(cfg.cfg.reverseCollideWall);
            }
         }
         else if(cfg.isSzSkill)
         {
            _loc2_ = SZSkill2;
         }
         else if(cfg.isZySkill)
         {
            _loc2_ = ZYSkill2;
         }
         _skillEntity = man.addSKillEntity(cfg.assetLink[0],this.skc,pos,true,this.man.userVo.campId,1,_loc6_,_loc4_,_loc3_,_loc2_,this.dir,false,otherData);
         if(_skillEntity && _skillEntity.body)
         {
            _skillEntity.body.shapes.at(0).filter.fluidGroup = -1;
            _skillEntity.body.shapes.at(0).filter.fluidMask = 0;
         }
         if(_skillEntity && cfg.dirToTarget && cfg.shootSpeedX == 0 && cfg.shootSpeedY == 0)
         {
            _loc5_ = pos.subtract(_skillEntity.position);
            _loc1_ = _loc5_.angle2;
            if(cfg.assetNoVertical == 1)
            {
               if(_loc1_ > 90 && _loc1_ < 270)
               {
                  _skillEntity.display.scaleY = -1;
               }
            }
            _skillEntity.display.rotation = _loc1_;
            if(cfg.cfg.nextInheritAngle == 1)
            {
               cfg.cfg.inherit = true;
               cfg.cfg.currAngle = _loc5_.angle;
            }
         }
         if(cfg.cfg.nextInheritAngle2 == 1)
         {
            cfg.cfg.inherit2 = true;
            try
            {
               cfg.cfg.currAngle2 = _skillEntity.display.rotation;
            }
            catch(error:Error)
            {
               return;
            }
         }
         if(cfg.stayGround > 0 && _skillEntity && _skillEntity.body)
         {
            _skillEntity.body.shapes.at(0).filter.collisionGroup = 1;
            if(cfg.stayGround == 1)
            {
               _skillEntity.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100 | 0x0400;
            }
            else if(cfg.stayGround == 11)
            {
               _skillEntity.body.shapes.at(0).filter.collisionMask = 2048;
            }
         }
         else if(cfg.collideGroundBomb > 0 && _skillEntity && _skillEntity.body)
         {
            _skillEntity.body.shapes.at(0).filter.collisionGroup = 1;
            if(cfg.collideGroundBomb == 1)
            {
               _skillEntity.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
            }
            else if(cfg.collideGroundBomb == 11)
            {
               _skillEntity.body.shapes.at(0).filter.collisionMask = 2048;
            }
         }
         else if(cfg.reverseCollideWall && _skillEntity && _skillEntity.body)
         {
            _skillEntity.body.shapes.at(0).filter.collisionGroup = 1;
            _skillEntity.body.shapes.at(0).filter.collisionMask = 1024;
         }
         if(cfg.collideWallBomb && _skillEntity && _skillEntity.body)
         {
            if(cfg.collideGroundBomb > 0)
            {
               _skillEntity.body.shapes.at(0).filter.collisionMask = _skillEntity.body.shapes.at(0).filter.collisionMask | 0x0400;
            }
            else
            {
               _skillEntity.body.shapes.at(0).filter.collisionGroup = 1;
               _skillEntity.body.shapes.at(0).filter.collisionMask = 1024;
            }
         }
         if(cfg.cfg.hasOwnProperty("updateByBody_Dir"))
         {
            if(cfg.cfg.updateByBody_Dir == 0)
            {
               _skillEntity.updateByBody(false);
               _skillEntity.updateByDir(false);
            }
         }
         if(_loc7_ && _skillEntity)
         {
            SkillCircleBody(_skillEntity).add(_loc7_);
         }
         try
         {
            man.addSKillEntityOnSkillBulleAfter(_skillEntity,cfg);
         }
         catch(error:Error)
         {
            trace("man.addSKillEntityOnSkillBulleAfter(_skillEntity,cfg)");
         }
         if(_skillEntity && _skillEntity.display && skillParam.scale != 1)
         {
            _skillEntity.display.scaleX = _skillEntity.display.scaleY = skillParam.scale;
         }
      }
      
      protected function createCircle(param1:Vector2D, param2:int, param3:int, param4:int) : Body
      {
         var _loc5_:Body = Physics.Ins.createCircle2(new Rectangle(param1.x,param1.y,param2,param2),new Vec2());
         _loc5_.allowRotation = true;
         var _loc6_:BodyUserData = new BodyUserData();
         _loc6_.entity = null;
         _loc6_.group = "monster";
         _loc5_.userData.data = _loc6_;
         _loc5_.velocity = new Vec2(param3,param4);
         _loc5_.shapes.at(0).filter.collisionGroup = 1;
         _loc5_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         _loc5_.shapes.at(0).filter.fluidGroup = -1;
         _loc5_.shapes.at(0).filter.fluidMask = 0;
         return _loc5_;
      }
      
      public function onShootBefore() : void
      {
      }
      
      override protected function onForwardFrame(param1:Number) : void
      {
         super.onForwardFrame(param1);
         if(_skillEntity)
         {
            _skillEntity.advanceTime(param1);
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this.cfg.delByDead && _skillEntity)
         {
            _skillEntity.destory();
            _skillEntity = null;
         }
      }
   }
}

