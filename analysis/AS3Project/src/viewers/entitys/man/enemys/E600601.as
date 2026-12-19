package viewers.entitys.man.enemys
{
   import com.game.engine.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import models.managers.BuffModelManager;
   import models.managers.UserModelManager;
   import nape.callbacks.InteractionCallback;
   import nape.phys.Body;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E600601 extends MonsterEntity
   {
      
      public function E600601()
      {
         super();
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         super.handOnFloor(param1);
         goToDie();
      }
      
      override public function toDie() : void
      {
         var _loc2_:WeatherTrigger = null;
         var _loc3_:ObjectVO = null;
         var _loc1_:int = 0;
         if(isKillBySelf == false)
         {
            _loc2_ = new WeatherTrigger();
            _loc3_ = new ObjectVO();
            _loc3_.name = "xue";
            _loc3_.properties = new Dictionary();
            _loc1_ = 3;
            if(_loc1_ == 3)
            {
               _loc3_.properties.name = "snow";
            }
            _loc3_.properties.speedX = 6;
            _loc3_.properties.time = 10000;
            _loc3_.properties.total = 100;
            _loc2_.properties = _loc3_;
            _loc2_.start();
            BattleMap.Ins.addWeather(_loc2_);
            createMyBuffBySkillConfigVo(dieSkillConfigVo);
         }
         else
         {
            BuffModelManager.getIns().createOtherBuf(this.userVo,UserModelManager.getIns().playerUserVo1,this.manConfigVo.skills["attack1"]);
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
            }
         }
         super.toDie();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         this.body.gravMass /= 10;
      }
   }
}

