package viewers.container
{
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.CreateMonsterTrigger;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class QishiBattleMap extends BattleMap
   {
      
      private var _hpRatio:Array = [1,1.2,1.4,1.6];
      
      private var _atkRatio:Array = [1,1.2,1.4,1.6];
      
      private var _defRatio:Array = [1,1.2,1.4,1.6];
      
      private var _level:int;
      
      public function QishiBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
      }
      
      private function createGame() : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_TENWATER");
      }
      
      override public function CloseSmallGame(param1:Object) : void
      {
         super.CloseSmallGame(param1);
         _level = param1.type - 1;
         var _loc2_:String = param1.name;
         if(_loc2_ == "TenWaterMediator" || _loc2_ == "WhacAMoleMediator")
         {
            removeGame();
         }
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(param1.campId == 2)
         {
            param3 = 1;
            param1.atk *= _atkRatio[_level];
            param1.hp *= _hpRatio[_level];
            param1.hpMax = param1.hp;
            param1.phyDef *= _defRatio[_level];
            param1.protectedData.setValue("atk",param1.atk);
            param1.protectedData.setValue("hp",param1.hp);
            param1.protectedData.setValue("hpMax",param1.hpMax);
            param1.protectedData.setValue("phyDef",param1.phyDef);
         }
         return super.createMonster(param1,param2,param3,param4,param5);
      }
      
      private function removeGame() : void
      {
         var _loc1_:CreateMonsterTrigger = BattleModelManager.getIns().screenMonsterTrigger[1][0];
         ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",_loc1_);
         _loc1_.destory();
      }
   }
}

