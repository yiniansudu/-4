package viewers.entitys.weapons
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.net.AssetItem;
   import flash.utils.Dictionary;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   
   public class LingEntity extends MagicWeaponEntity
   {
      
      private var ef_snowclass:Class;
      
      public function LingEntity()
      {
         super();
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         super.onNormalLoadedAfter(param1);
         ef_snowclass = param1.loaderInfo.applicationDomain.getDefinition("ef_snow") as Class;
      }
      
      override public function skill(param1:int) : void
      {
         super.skill(param1);
      }
      
      override protected function onSkill() : void
      {
         super.onSkill();
         var _loc2_:WeatherTrigger = new WeatherTrigger();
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
         _loc3_.properties.total = 80;
         _loc3_.properties.bdClass = ef_snowclass;
         _loc2_.properties = _loc3_;
         _loc2_.start();
         BattleMap.Ins.addWeather(_loc2_);
         if(_skillEntity)
         {
            _skillEntity.setReleaseBuff(true);
         }
      }
   }
}

