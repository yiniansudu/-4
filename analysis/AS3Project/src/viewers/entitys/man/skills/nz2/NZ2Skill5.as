package viewers.entitys.man.skills.nz2
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.constants.GroupType;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import modules.skywars.RigidBody;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.NeZha2Entity;
   import viewers.entitys.man.SkillEntity;
   
   public class NZ2Skill5 extends SkillEntity
   {
      
      private var shootNum:int;
      
      private var stime:int;
      
      private var rigid:RigidBody;
      
      private var man:NeZha2Entity;
      
      private var index:int;
      
      public function NZ2Skill5(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
         this.updateByDir(false);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(stime > 0)
         {
            stime -= param1;
            if(stime <= 0)
            {
               back();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         super.updateBodyVelocity(param1);
         if(rigid && this.body)
         {
            rigid.body.velocity = this.body.velocity.copy(true);
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override protected function shootEnd() : void
      {
         if(shootNum >= 1)
         {
            super.shootEnd();
            return;
         }
         _body.velocity.setxy(0,0);
         if(stime == 0)
         {
            stime = 100;
         }
      }
      
      private function back() : void
      {
         var _loc1_:Vec2 = null;
         shootNum = shootNum + 1;
         _isShoot = true;
         _shootNowTime = 0;
         _shootTotalTime = skillConfigVo.shootTime;
         if(this.man)
         {
            _loc1_ = Vec2.weak(this.man.position.x + this.skp.x,this.man.position.y + this.skp.y).sub(this.body.position);
            SimpleTextLog.getIns().log2("回来目标点=",Vec2.weak(this.man.position.x + this.skp.x,this.man.position.y + this.skp.y));
            _loc1_ = _loc1_.normalise();
            _shootVel.setxy(Math.abs(_shootVel.x) * _loc1_.x,Math.abs(_shootVel.x) * _loc1_.y);
         }
         else
         {
            _shootVel.setxy(_shootVel.x * -1,_shootVel.y * -1);
         }
         onShootByVel(_shootVel);
         maxVelocity.x = Math.abs(_shootVel.x);
         maxVelocity.y = Math.abs(_shootVel.y);
         updateBodyVelocity(_shootVel);
         if(rigid)
         {
            rigid.active = true;
         }
         if(rigid && this.body)
         {
            rigid.setPosition(this.body.position.x,this.body.position.y);
         }
      }
      
      override public function updateDisplay() : void
      {
         super.updateDisplay();
         display.rotation = 0;
         if(this._shootVel)
         {
            if(this._shootVel.x < 0)
            {
               this._direction = -1;
               _nowAnimation.scaleX = -1;
            }
            else if(this._shootVel.x > 0)
            {
               this._direction = 1;
               _nowAnimation.scaleX = 1;
            }
         }
      }
      
      public function setMan(param1:NeZha2Entity) : void
      {
         this.man = param1;
      }
      
      public function createRigid(param1:int, param2:*, param3:*, param4:*, param5:*) : void
      {
         var _loc6_:Vector2D = this.position.clone();
         if(rigid)
         {
            rigid.Destroy();
            rigid = null;
         }
         rigid = new RigidBody("kc",_loc6_);
         rigid.addBoxCollider(param2,param3,param4,param5);
         rigid.gravMass = 0;
         rigid.allowRotation = false;
         rigid.setSensor(true,1,1 | 2);
         rigid.Awake();
         rigid.active = false;
         var _loc7_:BodyUserData = rigid.body.userData.data;
         _loc7_.group = GroupType.DROP_ITEM;
         _loc7_.gameObject = this;
         this.index = param1;
      }
      
      public function OnSensorEnter2(param1:BodyUserData, param2:Object) : void
      {
      }
      
      public function OnSensorEnter(param1:BodyUserData) : void
      {
         if(param1 && param1.entity == this.man)
         {
            SimpleTextLog.getIns().log2("碰到人",GameFrame.time);
            this.man.OnCatchSkill5(this.index,true);
         }
      }
      
      public function OnSensorExit(param1:Object) : void
      {
         if(param1 && param1.entity == this.man)
         {
            SimpleTextLog.getIns().log2("离开人",GameFrame.time);
            this.man.OnCatchSkill5(this.index,false);
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(rigid)
         {
            rigid.Destroy();
            rigid = null;
         }
      }
   }
}

