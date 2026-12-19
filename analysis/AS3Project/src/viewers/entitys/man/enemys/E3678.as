package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.skills.szs.FollowSkill;
   
   public class E3678 extends MonsterEntity
   {
      
      private var _skAtk1:FollowSkill;
      
      private var _skAtk2:FollowSkill;
      
      private var atk1Time:Number;
      
      private var atk2Time:Number;
      
      private var isYun:Boolean;
      
      public function E3678()
      {
         super();
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         super.updateBodyVelocity(param1);
      }
      
      override protected function clear_waterScreenRange() : void
      {
         this._waterScreenRange = null;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(!isDie)
         {
            if(isNaN(atk1Time) == false)
            {
               atk1Time -= param1;
               if(atk1Time <= 0)
               {
                  atk1Time = NaN;
                  this._skAtk1.destory();
                  this._skAtk1 = null;
                  this.addatk2();
               }
            }
            if(isNaN(atk2Time) == false)
            {
               atk2Time -= param1;
               if(atk2Time <= 0)
               {
                  atk2Time = NaN;
                  this._skAtk2.destory();
                  this._skAtk2 = null;
                  this.addatk1();
               }
            }
         }
         if(buff_yuan_xian)
         {
            this.isYun = true;
         }
         if(this.isYun && !buff_yuan_xian)
         {
            this.isYun = false;
            this.toWalk();
            this.setVelocity(this.userVo.walkSpeed * this.direction,0);
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            _loc2_ = param1.shapes.at(0).filter.collisionMask;
            _loc2_ |= 8192;
            param1.shapes.at(0).filter.collisionMask = _loc2_;
            param1.shapes.at(1).filter.collisionMask = _loc2_;
         }
         super.setPhysicsBody(param1);
         var _loc3_:int = 1000;
         GameFrame.juggler.delayCall(addatk1,_loc3_);
      }
      
      private function addatk1() : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this.getSkillConfigVo(41);
         if(_loc1_)
         {
            this.display.visible = true;
            this._skAtk1 = addSKillEntity(_loc1_.assetLink[0],_loc1_,this.position.clone(),true,this.userVo.campId,1,2,2,-1,FollowSkill) as FollowSkill;
            this._skAtk1.follow(this);
            this.atk1Time = _loc1_.shootTime;
         }
      }
      
      private function addatk2() : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this.getSkillConfigVo(42);
         if(_loc1_)
         {
            this.display.visible = false;
            this._skAtk2 = addSKillEntity(_loc1_.assetLink[0],_loc1_,this.position.clone(),true,this.userVo.campId,1,2,2,-1,FollowSkill) as FollowSkill;
            this._skAtk2.follow(this);
            this.atk2Time = _loc1_.shootTime;
         }
      }
      
      override public function canCollide() : Boolean
      {
         if(this.atk2Time > 0)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override public function goToDie() : void
      {
         super.goToDie();
         if(this._skAtk2)
         {
            this._skAtk2.destory();
            this._skAtk2 = null;
         }
         if(this._skAtk1)
         {
            this._skAtk1.destory();
            this._skAtk1 = null;
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(this._skAtk2)
         {
            this._skAtk2.destory();
            this._skAtk2 = null;
         }
         if(this._skAtk1)
         {
            this._skAtk1.destory();
            this._skAtk1 = null;
         }
      }
   }
}

