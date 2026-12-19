package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4042 extends MonsterEntity
   {
      
      private var weather:WeatherTrigger;
      
      private var skill5Obj:Object;
      
      public function E4042()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill5Obj = this.userVo.configVo.param2.skill5;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!this.skill5Obj)
         {
            this.skill5Obj = {
               "total":2,
               "cd":5000
            };
         }
         this.skill5Obj;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(skill5Obj.currCd > 0)
         {
            skill5Obj.currCd -= param1;
            if(skill5Obj.currCd <= 0)
            {
               if(weather && skill5Obj)
               {
                  weather.triggerBackByParam();
               }
            }
         }
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         weather = BattleMap.Ins.map.getWeather();
         if(weather && skill5Obj)
         {
            weather.triggerByParam(this.skill5Obj.total,this.skill5Obj.toRoleBuffs,this.skill5Obj.toMonsterBuffs,this.skill5Obj.toPetBuffs);
            skill5Obj.currCd = skill5Obj.cd;
         }
      }
   }
}

