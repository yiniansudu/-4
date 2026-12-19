package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.net.AssetManager;
   import flash.utils.Dictionary;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3384 extends MonsterEntity
   {
      
      private var _weather:WeatherTrigger;
      
      public function E3384()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         this.userVo.canNotAddBuff = true;
         super.onCreateAfter();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(skillConfigVo)
         {
            skillConfigVo.level = -2;
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(addeff2,10000);
      }
      
      private function addeff2() : void
      {
         toAttack(72);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(_weather)
         {
            _weather.destory();
         }
         getRes();
         if(!_normalUrl)
         {
            return;
         }
         if(!AssetManager.getIns().getAsset(this._normalUrl))
         {
            return;
         }
         var _loc2_:Class = AssetManager.getIns().getAsset(this._normalUrl).loaderInfo.applicationDomain.getDefinition("ef_snow") as Class;
         _weather = new WeatherTrigger();
         var _loc3_:ObjectVO = new ObjectVO();
         _loc3_.name = "xue";
         _loc3_.properties = new Dictionary();
         var _loc1_:int = 3;
         if(_loc1_ == 3)
         {
            _loc3_.properties.name = "snow";
         }
         _loc3_.properties.speedX = skillConfigVo.shootSpeedX;
         _loc3_.properties.speedY = skillConfigVo.shootSpeedY;
         _loc3_.properties.time = skillConfigVo.shootTime;
         _loc3_.properties.total = 10;
         _loc3_.properties.bdClass = _loc2_;
         _weather.properties = _loc3_;
         _weather.start();
         BattleMap.Ins.addWeather(_weather);
      }
      
      override public function destory() : void
      {
         if(_weather)
         {
            _weather.destory();
            _weather = null;
         }
         super.destory();
      }
   }
}

