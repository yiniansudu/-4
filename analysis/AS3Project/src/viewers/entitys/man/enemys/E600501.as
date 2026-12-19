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
   
   public class E600501 extends MonsterEntity
   {
      
      public function E600501()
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
            _loc3_.name = "yu";
            _loc3_.properties = new Dictionary();
            _loc1_ = 3;
            if(_loc1_ == 3)
            {
               _loc3_.properties.name = "rain";
            }
            _loc3_.properties.speedX = 30;
            _loc3_.properties.time = 10000;
            _loc3_.properties.total = 100;
            _loc2_.properties = _loc3_;
            _loc2_.start();
            BattleMap.Ins.addWeather(_loc2_);
            BuffModelManager.getIns().createOtherBuf(this.userVo,UserModelManager.getIns().playerUserVo1,dieSkillConfigVo);
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               BuffModelManager.getIns().createOtherBuf(this.userVo,UserModelManager.getIns().playerUserVo2,dieSkillConfigVo);
            }
            createMyBuffBySkillConfigVo(dieSkillConfigVo);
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

