package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ManModelManager;
   import models.vo.ManConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.RoleEntity;
   
   public class E3612 extends LZEntity
   {
      
      private var devLocal__time:Number = 0;
      
      private var _birthed:Boolean;
      
      public function E3612()
      {
         super();
      }
      
      override public function buildFromVO(param1:UserVO, param2:ManConfigVO) : void
      {
         super.buildFromVO(param1,param2);
         this.userVo.canNotAddBuff = true;
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         BuffModelManager.getIns().createBuff([5006201],[],1,this.userVo);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc5_:Vector.<ICollide> = undefined;
         var _loc6_:int = 0;
         var _loc3_:RoleEntity = null;
         var _loc4_:Number = NaN;
         super.advanceTime(param1);
         devLocal__time += param1;
         if(devLocal__time >= 1000)
         {
            devLocal__time -= 1000;
            _loc2_ = -this.userVo.hpMax * 0.05;
            this.userVo.updateHP(_loc2_,true);
            _loc5_ = BattleModelManager.getIns().getCamp1();
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc3_ = RoleEntity(_loc5_[_loc6_]);
               if(_loc3_)
               {
                  _loc4_ = -_loc3_.userVo.hpMax * 0.01;
                  _loc3_.userVo.updateHP(_loc4_,true);
               }
               _loc6_++;
            }
         }
      }
      
      override public function toDie() : void
      {
         super.toDie();
      }
      
      private function reBirth() : void
      {
         var _loc4_:MonsterConfigVO = null;
         var _loc2_:UserVO = null;
         var _loc6_:Vector2D = null;
         var _loc3_:Vector.<ICollide> = undefined;
         var _loc5_:int = 0;
         var _loc1_:RoleEntity = null;
         if(_birthed == false)
         {
            _birthed = true;
            _loc4_ = ManModelManager.getIns().getManById(3612,"monster") as MonsterConfigVO;
            _loc4_.classType = 3612;
            _loc4_.clone();
            _loc2_ = UserVO.buildFrom(_loc4_);
            _loc2_.type = _loc4_.getType();
            _loc2_.charID = _loc4_.id;
            _loc2_.configVo = _loc4_;
            _loc2_.campId = this.userVo.campId;
            _loc6_ = this.position.clone();
            _loc6_.y = _loc6_.y - 40;
            _loc3_ = BattleModelManager.getIns().getCamp1();
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc1_ = RoleEntity(_loc3_[_loc5_]);
               if(_loc1_ && _loc1_.isDie == false)
               {
                  if(_loc1_.position.x > this.screenRange.width / 2)
                  {
                     _loc6_.x = this.screenRange.x + 200;
                  }
                  else
                  {
                     _loc6_.x = this.screenRange.x + this.screenRange.width - 200;
                  }
                  break;
               }
               _loc5_++;
            }
            ApplicationFacade.getInstance().sendNotification("addMonster",{
               "userVo":_loc2_,
               "pos":_loc6_,
               "birthId":-1,
               "parent":null
            });
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_parent)
         {
            BuffModelManager.getIns().delByconfigId(_parent.userVo.entitieId,5006101);
            BuffModelManager.getIns().delByconfigId(_parent.userVo.entitieId,5006201);
         }
      }
   }
}

