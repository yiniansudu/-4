package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3563 extends MonsterEntity
   {
      
      private var _zaoHuan2:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _sons2:Vector.<Entity> = new Vector.<Entity>();
      
      private var _skill3:Boolean;
      
      private var _skill1Rotation:Number;
      
      private var mc:MovieClip;
      
      public function E3563()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         super.advanceTime(param1);
         _loc2_ = 0;
         while(_loc2_ < _sons2.length)
         {
            if(_sons2[_loc2_].isDie || _sons2[_loc2_].deleted)
            {
               _sons2.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         if(currentActionState == 72 && nowAnimation)
         {
            if(nowAnimation.currentFrame >= 16 && _zaoHuan2 == false)
            {
               _zaoHuan2 = true;
               checkZhaoHuan2(_skillConfigVo2);
               checkZhaoHuan2(_skillConfigVo2);
            }
         }
         else if(currentActionState == 73 && nowAnimation)
         {
            if(nowAnimation.currentFrame >= 15 && _skill3 == false)
            {
               _skill3 = true;
               _loc3_ = 0;
               while(_loc3_ < _sons2.length)
               {
                  MonsterEntity(_sons2[_loc3_]).skill(71);
                  _loc3_++;
               }
            }
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         GameFrame.juggler.delayCall(addeff1_1,660);
         GameFrame.juggler.delayCall(addeff1_2,1683);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         _zaoHuan2 = false;
      }
      
      private function addeff1_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 71)
         {
            return;
         }
         var _loc1_:String = "effect1_1";
         if(this.direction == -1)
         {
            _loc1_ = "effect1_1_2";
         }
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x += this.direction * 73;
         _loc2_.y += -81;
         addSKillEntity(_loc1_,skillConfigVo,_loc2_,false,this.userVo.campId);
      }
      
      private function addeff1_2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 71)
         {
            return;
         }
         var _loc1_:String = "effect1_2";
         if(this.direction == -1)
         {
            _loc1_ = "effect1_2_2";
         }
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x += 14;
         _loc2_.y += -120;
         addSKillEntity(_loc1_,skillConfigVo,_loc2_,false,this.userVo.campId,1,2,2,this.layerIndex - 1);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _skill3 = false;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override protected function onAttacking() : void
      {
         var _loc1_:Vector2D = null;
         var _loc8_:Vector2D = null;
         var _loc7_:PlayerEntity = null;
         var _loc5_:Vector2D = null;
         var _loc2_:Number = NaN;
         var _loc6_:String = null;
         var _loc4_:int = 0;
         var _loc10_:ResourceVO = null;
         var _loc9_:String = null;
         var _loc3_:Class = null;
         super.onAttacking();
         if(currentActionState == 71)
         {
            _loc1_ = this.position.clone();
            _loc1_.x += skillConfigVo.x;
            _loc1_.y += skillConfigVo.y;
            _loc8_ = _loc1_.clone();
            _loc8_.y = _loc8_.y + 20;
            _loc7_ = this.userVo.getHatredEntity();
            if(_loc7_)
            {
               _loc8_ = _loc7_.position.clone();
            }
            _loc5_ = _loc8_.subtract(_loc1_);
            _loc2_ = _loc5_.angle;
            _loc2_ = _loc2_ * 180 / 3.141592653589793;
            _skill1Rotation = _loc2_;
            _loc6_ = "effect1_1";
            if(this.direction == 1)
            {
               if(_skill1Rotation > 0)
               {
                  _skill1Rotation = 0;
               }
               else if(_skill1Rotation < -90)
               {
                  _skill1Rotation = -90;
               }
            }
            else if(this.direction == -1)
            {
               _skill1Rotation -= 180;
               _loc6_ = "effect1_1_2";
               if(_skill1Rotation < 0)
               {
                  _skill1Rotation = 0;
               }
               else if(_skill1Rotation > 90)
               {
                  _skill1Rotation = 90;
               }
            }
            if(!mc)
            {
               _loc4_ = _manConfigVo.resourcesId;
               _loc10_ = ResourceManager.getIns().getResourcesByID(_loc4_);
               _loc9_ = _loc10_.getManNormalURL();
               _loc3_ = AssetManager.getIns().getClass(_loc9_,"ab_" + _loc6_);
               mc = new _loc3_();
            }
            mc.gotoAndStop(1);
            mc.rotation = _skill1Rotation;
            reDrawAB(_loc6_,mc);
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      protected function checkZhaoHuan2(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 is E3564)
         {
            _sons2.push(param1);
         }
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         if(param2.id == _skillConfigVo2.id)
         {
            param1.x = this.screenRange.x + Math.random() * (this.screenRange.width - 200);
            param1.y = this.position.y - 100;
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect1_1" || param1 == "effect1_1_2" || param1 == "effect1_2" || param1 == "effect1_2_2")
         {
            param11 = 1;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect1_1" || param1 == "effect1_1_2" || param1 == "effect1_2" || param1 == "effect1_2_2")
         {
            _loc14_.display.rotation = _skill1Rotation;
            BattleMap.Ins.swapManLayerChild();
         }
         return _loc14_;
      }
   }
}

