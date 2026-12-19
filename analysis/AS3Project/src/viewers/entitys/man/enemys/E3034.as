package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.ManModelManager;
   import models.vo.ManConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3034 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      protected var _sons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      public function E3034()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         super.setUserVo(param1,param2);
         createSon();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _sons.length)
         {
            if(_sons[_loc2_])
            {
               if(_sons[_loc2_].isDie)
               {
                  _sons[_loc2_] = null;
               }
               else
               {
                  _sons[_loc2_].floow(this);
               }
            }
            _loc2_++;
         }
         super.advanceTime(param1);
      }
      
      override public function setToDie() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _sons.length)
         {
            if(_sons[_loc1_])
            {
               this.userVo.updateHP(this.userVo.hpMax,false);
               this.userVo.isDie = false;
               ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                  "userVo":this.userVo,
                  "hp":this.userVo.hpMax
               });
               _sons[_loc1_].goToDie();
               _sons[_loc1_] = null;
               _isAttack = false;
               toSkill(74);
               ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
               return;
            }
            _loc1_++;
         }
         this.userVo.updateHP(-this.userVo.hpMax,false);
         ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
            "userVo":this.userVo,
            "hp":this.userVo.hp
         });
         toddd();
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(param1 == 74)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
      
      protected function toddd() : void
      {
         super.setToDie();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         var _loc2_:int = 0;
         super.updateAnimation(param1);
         _loc2_ = 0;
         while(_loc2_ < _sons.length)
         {
            if(_sons[_loc2_])
            {
               _sons[_loc2_].updateDirection(_direction);
               _sons[_loc2_].changeTOAnimationByAc(_actionState);
            }
            _loc2_++;
         }
      }
      
      private function createSon() : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:MonsterConfigVO = null;
         var _loc1_:UserVO = null;
         var _loc5_:Vector2D = null;
         var _loc2_:Array = getSons();
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            _loc3_ = int(_loc2_[_loc6_]);
            _loc4_ = ManModelManager.getIns().getManById(_loc3_,"monster") as MonsterConfigVO;
            _loc4_.clone();
            _loc1_ = UserVO.buildFrom(_loc4_);
            _loc1_.type = _loc4_.getType();
            _loc1_.charID = _loc4_.id;
            _loc1_.configVo = _loc4_;
            _loc1_.campId = this.userVo.campId;
            _loc5_ = new Vector2D();
            ApplicationFacade.getInstance().sendNotification("addMonster",{
               "userVo":_loc1_,
               "pos":_loc5_,
               "birthId":-1,
               "parent":this
            });
            _loc6_++;
         }
      }
      
      protected function getSons() : Array
      {
         return [3048,3050,3051];
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         param1.setLayerIndex(this.layerIndex - 1);
         _sons.push(param1);
         BattleMap.Ins.swapManLayerChild();
      }
      
      public function getSonIndex() : Entity
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _sons.length)
         {
            if(_sons[_loc1_] && _sons[_loc1_].isDie == false)
            {
               return _sons[_loc1_];
            }
            _loc1_++;
         }
         return null;
      }
   }
}

