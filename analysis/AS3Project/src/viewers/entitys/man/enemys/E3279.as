package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3279 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _speed2:int = -1000;
      
      public function E3279()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_effect2_1 && _effect2_1.deleted)
         {
            if(this.body)
            {
               this.bodyPosition.setxy(_effect2_1.position.x,_effect2_1.position.y - 70);
               this.display.visible = true;
            }
            _effect2_1 = null;
            toIdle();
         }
         super.advanceTime(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Body = null;
         var _loc17_:BodyUserData = null;
         var _loc16_:Material = null;
         if(param1 == "effect2_1")
         {
            param7 = 100;
            param8 = 110;
            param3.y -= 30;
            this.display.visible = false;
            param10 = Skill3277_4;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect2_1")
         {
            _effect2_1 = _loc14_;
            _loc15_ = Physics.Ins.createCircle(new Rectangle(_loc14_.position.x,_loc14_.position.y,50,50));
            _loc15_.gravMass = 0;
            _loc17_ = new BodyUserData();
            _loc17_.entity = null;
            _loc17_.group = "monster";
            _loc15_.userData.data = _loc17_;
            _loc15_.velocity = new Vec2(param2.shootSpeedX,param2.shootSpeedY);
            _loc16_ = new Material(1,0,0,1,0);
            _loc15_.shapes.at(0).material = _loc16_;
            _loc15_.shapes.at(0).filter.collisionGroup = 1;
            _loc15_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            Skill3277_4(_loc14_).add(_loc15_);
         }
         return _loc14_;
      }
      
      override protected function onDie() : void
      {
         if(dieSkillConfigVo)
         {
            addSKillEntity("effect3",dieSkillConfigVo,this.position,false,0);
            this.display.visible = false;
         }
         super.onDie();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
         if(param1 == dieSkillConfigVo)
         {
            super.checkZhaoHuan(param1);
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         var _loc5_:SkillConfigVO = _skillConfigVo;
         if(_speed2 == -1000)
         {
            _speed2 = _loc5_.shootSpeedX;
         }
         var _loc4_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc1_:Vector2D = this.position.clone();
         if(_loc4_)
         {
            _loc1_ = _loc4_.position.clone();
         }
         var _loc3_:Vector2D = _loc1_.subtract(new Vector2D(this.position.x + _skillConfigVo.x * this.direction,this.position.y + _skillConfigVo.y));
         var _loc2_:Number = _speed2;
         _loc5_.shootSpeedX = Math.cos(_loc3_.angle) * _loc2_;
         _loc5_.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
   }
}

