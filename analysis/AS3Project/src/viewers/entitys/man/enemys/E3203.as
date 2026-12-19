package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.ManModelManager;
   import models.vo.ManConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3203 extends MonsterEntity
   {
      
      protected var _sons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _eff2:Boolean;
      
      private var _eff3Pos:Array = [100,200,400,600,800,1000];
      
      private var _dropHp:Array = [0.9,0.8,0.7,0.6,0.5,0.4];
      
      private var _son2PosX:Array = [171,1029,857,343,514,686];
      
      private var _ready3:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _laindex:int = 4;
      
      public function E3203()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff2 = false;
         super.toAttack(param1);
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
         if(currentActionState == 1)
         {
            if(userVo.hp / userVo.hpMax <= _dropHp[0])
            {
               _buff_ba_ti = true;
               isReadyCanAI = false;
               toAttack(73);
            }
         }
         if(currentActionState == 72 && _nowAnimation && _nowAnimation.currentFrame >= 30)
         {
            addeff2();
         }
         super.advanceTime(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState >= 73)
         {
            _buff_ba_ti = false;
            isReadyCanAI = true;
         }
         super.onAnimationPlayComplete();
      }
      
      private function addeff2() : void
      {
         var _loc2_:int = 0;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc1_:int = 0;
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
                  GameFrame.juggler.delayCall(addeff2_1,_loc1_ * 25 * 33,_sons[_loc2_]);
                  _loc1_++;
               }
            }
            _loc2_++;
         }
      }
      
      private function addeff2_1(param1:E3204) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         param1.toContinueEffect2();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         var _loc2_:int = 0;
         super.updateAnimation(param1);
         if(currentActionState != 73)
         {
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
      }
      
      override protected function skill3() : void
      {
         var _loc1_:int = 0;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
         if(userVo.hp / userVo.hpMax <= _dropHp[0])
         {
            _dropHp.shift();
            _loc1_ = 0;
            while(_loc1_ < _sons.length)
            {
               if(_sons[_loc1_] && _sons[_loc1_].isDie == false)
               {
                  _sons[_loc1_].updateDirection(_direction);
                  _sons[_loc1_].changeTOAnimationByAc(_actionState);
                  break;
               }
               _loc1_++;
            }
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
         while(_loc6_ < 6)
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
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(currentActionState == 73 && _ready3 == false)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         if(param2.id == _skillConfigVo3.id)
         {
            param1.x = _son2PosX.shift();
         }
      }
      
      protected function getSons() : Array
      {
         return [3204,3205,3206,3207,3209,3208];
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 is E3204)
         {
            param1.setLayerIndex(_laindex);
            _sons.push(param1);
            _laindex = _laindex + 1;
         }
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
      
      public function addSonByEff3() : void
      {
         _ready3 = true;
         checkZhaoHuan(_skillConfigVo3);
         _ready3 = false;
      }
      
      override public function toDie() : void
      {
         var _loc1_:int = 0;
         if(_sons)
         {
            _loc1_ = 0;
            while(_loc1_ < _sons.length)
            {
               if(_sons[_loc1_] && _sons[_loc1_].isDie == false)
               {
                  _sons[_loc1_].goToDie();
               }
               _loc1_++;
            }
            _sons.length = 0;
         }
         super.toDie();
      }
   }
}

