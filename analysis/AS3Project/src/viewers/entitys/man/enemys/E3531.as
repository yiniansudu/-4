package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.vo.ManConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   import viewers.entitys.man.RoleEntity;
   
   public class E3531 extends LZEntity
   {
      
      private var devLocal__time:Number = 0;
      
      private var _waked:Boolean;
      
      private var _birthed:Boolean;
      
      public function E3531()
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
         _appearMc.mc_fire.visible = false;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc5_:Vector.<ICollide> = undefined;
         var _loc6_:int = 0;
         var _loc3_:RoleEntity = null;
         var _loc4_:Number = NaN;
         super.advanceTime(param1);
         if(_waked)
         {
            devLocal__time += param1;
            if(devLocal__time >= 1000)
            {
               devLocal__time -= 1000;
               _loc2_ = -this.userVo.hpMax * 0.025;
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
      }
      
      override protected function onHurt() : void
      {
         super.onHurt();
         if(!_waked)
         {
            _appearMc.mc_fire.visible = true;
         }
         BattleMap.Ins.toNight(null);
         _waked = true;
      }
      
      override public function toDie() : void
      {
         BattleMap.Ins.toNight(null);
         super.toDie();
         if(_birthed == false)
         {
            GameFrame.juggler.delayCall(reBirth,5000);
         }
      }
      
      private function reBirth() : void
      {
         var _loc2_:MonsterConfigVO = null;
         var _loc1_:UserVO = null;
         var _loc3_:Vector2D = null;
         if(_birthed == false)
         {
            _birthed = true;
            _loc2_ = ManModelManager.getIns().getManById(3531,"monster") as MonsterConfigVO;
            _loc2_.classType = 3531;
            _loc2_.clone();
            _loc1_ = UserVO.buildFrom(_loc2_);
            _loc1_.type = _loc2_.getType();
            _loc1_.charID = _loc2_.id;
            _loc1_.configVo = _loc2_;
            _loc1_.campId = this.userVo.campId;
            _loc3_ = this.position.clone();
            _loc3_.y -= 40;
            ApplicationFacade.getInstance().sendNotification("addMonster",{
               "userVo":_loc1_,
               "pos":_loc3_,
               "birthId":-1,
               "parent":null
            });
         }
      }
   }
}

