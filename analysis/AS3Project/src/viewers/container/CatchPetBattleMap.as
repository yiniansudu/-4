package viewers.container
{
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.events.KeyboardEvent;
   import models.managers.UserModelManager;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class CatchPetBattleMap extends CatchBattleMap
   {
      
      public function CatchPetBattleMap()
      {
         super();
      }
      
      public function get pet() : MonsterEntity
      {
         return _boss;
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 69 && UserModelManager.getIns().playerUserVo1.currentHorser == null)
         {
            if(UserModelManager.getIns().playerUserVo1.getCurrentUVO().mode == 1)
            {
               ApplicationFacade.getInstance().sendNotification("nfCatchPetMode",{"user":UserModelManager.getIns().playerUserVo1.getCurrentUVO()});
               if(_catchTip1)
               {
                  _catchTip1.gotoAndStop(2);
               }
            }
            else
            {
               ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":UserModelManager.getIns().playerUserVo1.getCurrentUVO()});
               if(_catchTip1)
               {
                  _catchTip1.gotoAndStop(1);
               }
            }
         }
         else if(param1.keyCode == 81)
         {
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2 && UserModelManager.getIns().playerUserVo2.currentHorser == null)
         {
            if(param1.keyCode == 109)
            {
               if(UserModelManager.getIns().playerUserVo2.getCurrentUVO().mode == 1)
               {
                  ApplicationFacade.getInstance().sendNotification("nfCatchPetMode",{"user":UserModelManager.getIns().playerUserVo2.getCurrentUVO()});
                  if(_catchTip2)
                  {
                     _catchTip2.gotoAndStop(2);
                  }
               }
               else
               {
                  ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":UserModelManager.getIns().playerUserVo2.getCurrentUVO()});
                  if(_catchTip2)
                  {
                     _catchTip2.gotoAndStop(1);
                  }
               }
            }
            else if(param1.keyCode == 107)
            {
            }
         }
         super.onKeyDown(param1);
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
      }
      
      override protected function checkBoss() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc1_:int = 2147483647;
         _loc4_ = 0;
         while(_loc4_ < _bossArr.length)
         {
            if(_player1 && _player1.isDie == false)
            {
               _loc3_ = _player1.position;
            }
            else if(_player2 && _player2.isDie == false)
            {
               _loc3_ = _player2.position;
            }
            if(_loc3_)
            {
               _loc2_ = _loc3_.subtract(_bossArr[_loc4_].position);
               if(_loc2_.length < _loc1_)
               {
                  _boss = _bossArr[_loc4_];
                  _loc1_ = _loc2_.length;
               }
            }
            _loc4_++;
         }
         super.checkBoss();
      }
      
      override protected function showCatchPet(param1:int, param2:int) : void
      {
         super.showCatchPet(param1,param2);
         showCatch(param1,param2,300);
         if(_catchTip1)
         {
            if(_player1.userVo && _player1.userVo.isDie == false && _player1.userVo.mode == 1 && _player1.userVo.type == "role")
            {
               _catchTip1.gotoAndStop(1);
            }
            else if(_player1.userVo && _player1.userVo.isDie == false && _player1.userVo.mode == 2)
            {
               _catchTip1.gotoAndStop(2);
            }
         }
         if(_catchTip2)
         {
            if(_player2.userVo && _player2.userVo.isDie == false && _player2.userVo.mode == 1 && _player1.userVo.type == "role")
            {
               _catchTip2.gotoAndStop(1);
            }
            else if(_player2.userVo && _player2.userVo.isDie == false && _player2.userVo.mode == 2)
            {
               _catchTip2.gotoAndStop(2);
            }
            _catchTip2.gotoAndStop(1);
         }
      }
      
      override protected function showCatch(param1:int, param2:int, param3:int = 100) : void
      {
         if(!_boss || _boss.isDie)
         {
            removeCatchTIp();
            return;
         }
         super.showCatch(param1,param2,param3);
      }
      
      override protected function check(param1:KeyboardEvent) : void
      {
      }
      
      override protected function getCathtip1Class() : Class
      {
         return AssetManager.getIns().getClass("mission","catch_pet_tip1");
      }
      
      override protected function getCathtip2Class() : Class
      {
         return AssetManager.getIns().getClass("mission","catch_pet_tip2");
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function completeCatch(param1:int, param2:int) : void
      {
         if(param2 == 1)
         {
            _hasCatch1 = _hasCatch2 = true;
         }
         if(_hasCatch1 && _hasCatch2)
         {
            if(_boss)
            {
               _boss.goToDieNoKillBySelf();
            }
            _boss = null;
            removeCatchTIp();
            _hasCatch1 = _hasCatch2 = false;
         }
      }
      
      override protected function removeCatchTIp() : void
      {
         if(_catchTip1 && _catchTip1.parent && _catchTip1.parent.contains(_catchTip1))
         {
            _catchTip1.parent.removeChild(_catchTip1);
            _catchTip1 = null;
         }
         if(_catchTip2 && _catchTip2.parent && _catchTip2.parent.contains(_catchTip2))
         {
            _catchTip2.parent.removeChild(_catchTip2);
            _catchTip2 = null;
         }
      }
      
      public function getDisByEntity(param1:Number) : Boolean
      {
         var _loc3_:Entity = null;
         if(!_boss || _boss.isDie)
         {
            return false;
         }
         if(_player1 && _player1.userVo.entitieId == param1)
         {
            _loc3_ = _player1;
         }
         else if(_player2 && _player2.userVo.entitieId == param1)
         {
            _loc3_ = _player2;
         }
         var _loc2_:Number = _loc3_.position.subtract(_boss.position).length;
         if(_loc2_ < 300)
         {
            return true;
         }
         return false;
      }
   }
}

