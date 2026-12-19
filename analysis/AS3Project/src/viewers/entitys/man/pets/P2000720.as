package viewers.entitys.man.pets
{
   import com.game.engine.character.ActionState;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.vo.ManConfigVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class P2000720 extends PetEntity
   {
      
      private var mid:int = 3546;
      
      private var _hided:Boolean;
      
      private var _son:Entity;
      
      public function P2000720()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(hided)
         {
            return;
         }
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_hided)
         {
            this.isReadyCanAI = false;
            this.display.visible = false;
            if(_son)
            {
               if(_son.isDie == false && _son.userVo.isDie == false)
               {
                  if(this.body)
                  {
                     this.bodyPosition.setxy(_son.bodyPosition.x,_son.bodyPosition.y);
                  }
               }
               else
               {
                  this.display.visible = true;
                  this.isReadyCanAI = true;
                  _son = null;
                  _hided = false;
                  this.isReadyCanAI = true;
               }
            }
         }
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         var _loc4_:String = null;
         super.setAssets(param1);
         var _loc3_:ManConfigVO = ManModelManager.getIns().getManById(mid,"monster");
         var _loc2_:int = _loc3_.resourcesId;
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         if(_loc5_)
         {
            _loc4_ = _loc5_.getManNormalURL();
            AssetManager.getIns().loadAsset(_loc4_,"swf",onc1);
         }
      }
      
      private function onc1(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().buildResourceByMan(mid,_loc2_,true);
      }
      
      override protected function onAttacking() : void
      {
         if(currentActionState == 73)
         {
            skillConfigVo.summonMonster = mid;
            skillConfigVo.summonCoord = new Point();
         }
         super.onAttacking();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         this.isReadyCanAI = false;
         tohide();
      }
      
      private function tohide() : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         this.display.visible = false;
         _hided = true;
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _son = param1;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_son)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         super.onCreateUVOAtZhaoHuan(param1);
         param1.critical = this.userVo.critical;
         param1.level = this.userVo.level;
         param1.hpMax = this.userVo.hpMax;
         param1.atk = this.userVo.atk;
         param1.walkSpeed = this.userVo.walkSpeed;
         param1.magRes = this.userVo.magRes;
         param1.critical = this.userVo.critical;
         param1.dodge = this.userVo.dodge;
         param1.guardian = this.userVo.guardian;
         param1.lucky = this.userVo.lucky;
         param1.reduceMagDef = this.userVo.reduceMagDef;
         param1.toughness = this.userVo.toughness;
         param1.hit = this.userVo.hit;
         param1.protectedData.build(this.userVo.cloneToObject());
         updateConfig(param1,ActionState.getName(71));
         updateConfig(param1,ActionState.getName(72));
      }
      
      private function updateConfig(param1:UserVO, param2:String) : void
      {
         var _loc4_:SkillConfigVO = param1.configVo.skills[param2];
         var _loc3_:SkillConfigVO = this.userVo.configVo.skills[param2];
         _loc4_.level = _loc3_.level;
         _loc4_.level2 = _loc3_.level2;
         _loc4_.updateBuff();
      }
      
      override public function toDie() : void
      {
         super.toDie();
         this._hided = false;
         this.display.visible = true;
         if(_son)
         {
            RoleEntity(_son).goToDie();
            _son = null;
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_son)
         {
            RoleEntity(_son).goToDie();
            _son = null;
         }
      }
   }
}

