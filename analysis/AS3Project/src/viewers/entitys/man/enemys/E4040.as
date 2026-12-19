package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Rectangle;
   import models.skills.SkillControl;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.S4040skill3;
   import viewers.entitys.man.enemys.skills.Skill4040_2;
   
   public class E4040 extends MonsterEntity
   {
      
      private var _circle:Body;
      
      private var hitNum:int;
      
      private var skill3_speed:Array = [500,-500];
      
      private var skill3_collide_num:int = 5;
      
      private var effect2_1:SkillEntity;
      
      public function E4040()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            if(this.userVo.configVo.param2.skill3)
            {
               this.skill3_speed = this.userVo.configVo.param2.skill3.speed;
               this.skill3_collide_num = this.userVo.configVo.param2.skill3.collide_num;
            }
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this._circle && this.body)
         {
            this.body.position = this._circle.position;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toEffect31")
         {
            _buff_ba_ti2 = true;
            this.toEffect31();
         }
         if(param1.frameLabel == "toIdle")
         {
            this.toIdle();
            _buff_ba_ti2 = false;
         }
      }
      
      private function toEffect31() : void
      {
         this.hitNum = 0;
         this._armature.animation.gotoAndPlay("effect31");
         _nowAnimation.loop = true;
         this._circle = this.createCircle(this.position,200,this.skill3_speed[0] * this.direction,this.skill3_speed[1]);
      }
      
      public function toEffect32() : void
      {
         this.hitNum = 0;
         if(this._circle)
         {
            this._circle.space = null;
         }
         this._circle = null;
         this._armature.animation.gotoAndPlay("effect32");
      }
      
      public function toEffect3_2() : void
      {
         if(!this._circle)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this.getSkillConfigVo(73);
         _loc1_ = _loc1_.clone();
         _loc1_.assetLink = ["effect3_2"];
         var _loc2_:Vector2D = new Vector2D(this._circle.position.x,this._circle.position.y + 100);
         addSKillEntity(_loc1_.assetLink[0],_loc1_,_loc2_,false,this.userVo.campId);
      }
      
      protected function createCircle(param1:Vector2D, param2:int, param3:int, param4:int) : Body
      {
         var _loc5_:Body = Physics.Ins.createCircle2(new Rectangle(param1.x,param1.y,param2,param2),new Vec2());
         _loc5_.allowRotation = true;
         var _loc7_:BodyUserData = new BodyUserData();
         _loc7_.entity = new S4040skill3(this,this.skill3_collide_num);
         _loc7_.data = {"isCircle":true};
         _loc7_.group = "monster";
         _loc5_.userData.data = _loc7_;
         _loc5_.velocity = new Vec2(param3,param4);
         _loc5_.shapes.at(0).filter.collisionGroup = 1;
         _loc5_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         _loc5_.shapes.at(0).filter.fluidGroup = -1;
         _loc5_.shapes.at(0).filter.fluidMask = 0;
         var _loc6_:Material = new Material(2,0,0,1,0);
         _loc5_.shapes.at(0).material = _loc6_;
         return _loc5_;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect2_1")
         {
            param10 = Skill4040_2;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect2_1" && !this.effect2_1)
         {
            this.effect2_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override public function destory() : void
      {
         var _loc3_:int = 0;
         var _loc2_:SkillControl = null;
         super.destory();
         if(this.effect2_1)
         {
            this.effect2_1.destory();
         }
         this.effect2_1 = null;
         if(this._circle)
         {
            this._circle.space = null;
         }
         this._circle = null;
         var _loc1_:Array = this.skillControls.concat();
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_)
            {
               _loc2_.destroy();
            }
            _loc3_++;
         }
      }
   }
}

