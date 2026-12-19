package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillFoz_3;
   
   public class E3409 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _eff3ed:Boolean;
      
      private var _eff2ed:Boolean;
      
      private var sonPos:Array = [0,1200];
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      public function E3409()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function getSkillConfigVo(param1:int) : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = super.getSkillConfigVo(param1);
         if(param1 == 71)
         {
            if(currentActionState == 71 && nowAnimation && nowAnimation.currentFrame >= 30)
            {
               _loc2_ = _loc2_.subs[0];
            }
         }
         return _loc2_;
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 20)
            {
               addef2();
            }
         }
         else if(currentActionState == 73)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 27)
            {
               addef3();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function skill1() : void
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         _eff2ed = false;
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      private function addef2() : void
      {
         var _loc4_:Vector2D = null;
         var _loc3_:int = 0;
         if(_eff2ed)
         {
            return;
         }
         _eff2ed = true;
         var _loc1_:Array = [new Vector2D(86,-18),new Vector2D(45,-73),new Vector2D(124,-94),new Vector2D(86,-145)];
         var _loc2_:Number = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc1_[_loc3_].x *= this.direction;
            _loc4_ = this.position.clone();
            _loc4_ = _loc4_.add(_loc1_[_loc3_]);
            GameFrame.juggler.delayCall(addef21,_loc2_,_loc4_);
            _loc2_ += 495;
            _loc3_++;
         }
      }
      
      private function addef21(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillEntity = addSKillEntity(_skillConfigVo2.assetLink[0],_skillConfigVo2,param1,true,this.userVo.campId,1,2,2,-1,SkillFoz_3);
         var _loc3_:Body = Physics.Ins.createCircle2(new Rectangle(param1.x,param1.y,10,10),new Vec2());
         _loc3_.gravMass = 0;
         var _loc5_:BodyUserData = new BodyUserData();
         _loc5_.entity = null;
         _loc5_.group = "monster";
         _loc3_.userData.data = _loc5_;
         _loc3_.velocity = new Vec2(_skillConfigVo2.shootSpeedX * this.direction,_skillConfigVo2.shootSpeedY);
         var _loc4_:Material = new Material(1,0,0,1,0);
         _loc3_.shapes.at(0).material = _loc4_;
         _loc3_.shapes.at(0).filter.collisionGroup = 131072;
         _loc3_.shapes.at(0).filter.collisionMask = 131072;
         _loc3_.shapes.at(0).filter.fluidGroup = -1;
         _loc3_.shapes.at(0).filter.fluidMask = 0;
         SkillFoz_3(_loc2_).add(_loc3_);
      }
      
      override protected function skill3() : void
      {
         _eff3ed = false;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      private function addef3() : void
      {
         var _loc5_:Vector2D = null;
         var _loc2_:SkillConfigVO = null;
         var _loc4_:int = 0;
         if(_eff3ed)
         {
            return;
         }
         _eff3ed = true;
         var _loc6_:Array = [new Vector2D(-121,-18),new Vector2D(121,-18),new Vector2D(-128,-65),new Vector2D(128,-65),new Vector2D(-128,-145),new Vector2D(128,-145)];
         var _loc3_:Array = [-180,0,-170,-7,-170,-7];
         var _loc1_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc6_.length)
         {
            _loc5_ = this.position.clone();
            _loc5_ = _loc5_.add(_loc6_[_loc4_]);
            _loc2_ = _skillConfigVo3.clone();
            _loc2_.shootSpeedY = _loc2_.shootSpeedX * Math.sin(_loc3_[_loc4_] / 180 * 3.141592653589793);
            _loc2_.shootSpeedX *= Math.cos(_loc3_[_loc4_] / 180 * 3.141592653589793);
            GameFrame.juggler.delayCall(addef31,_loc1_,_loc2_,_loc5_);
            if(_loc4_ == 1)
            {
               _loc1_ = 495;
            }
            else if(_loc4_ == 3)
            {
               _loc1_ = 1023;
            }
            _loc4_++;
         }
      }
      
      private function addef31(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:SkillEntity = addSKillEntity(_skillConfigVo3.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,SkillFoz_3,1);
         var _loc4_:Body = Physics.Ins.createCircle2(new Rectangle(param2.x,param2.y,10,10),new Vec2());
         _loc4_.gravMass = 0;
         var _loc6_:BodyUserData = new BodyUserData();
         _loc6_.entity = null;
         _loc6_.group = "monster";
         _loc4_.userData.data = _loc6_;
         _loc4_.velocity = new Vec2(param1.shootSpeedX * this.direction,param1.shootSpeedY);
         var _loc5_:Material = new Material(1,0,0,1,0);
         _loc4_.shapes.at(0).material = _loc5_;
         _loc4_.shapes.at(0).filter.collisionGroup = 131072;
         _loc4_.shapes.at(0).filter.collisionMask = 131072;
         _loc4_.shapes.at(0).filter.fluidGroup = -1;
         _loc4_.shapes.at(0).filter.fluidMask = 0;
         SkillFoz_3(_loc3_).add(_loc4_);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(param1.summonMonster > 0)
         {
            clearOld();
            super.checkZhaoHuan(param1);
         }
         super.checkZhaoHuan(param1);
      }
      
      override public function addSon(param1:Entity) : void
      {
         _sons.push(param1);
         super.addSon(param1);
         param1.setLayerIndex(this.layerIndex - 1);
         BattleMap.Ins.swapManLayerChild();
      }
      
      private function clearOld() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _sons.length)
         {
            PlayerEntity(_sons[_loc1_]).goToDie();
            _loc1_++;
         }
         _sons.length = 0;
         sonPos = [0,1200];
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         var _loc4_:Number = sonPos.shift();
         param1.x = _loc4_;
         if(sonPos.length == 1)
         {
            param3.scaleX = 2;
         }
         else
         {
            param3.scaleX = -1;
         }
         param3.parent = null;
         param3.parent2 = this;
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
   }
}

