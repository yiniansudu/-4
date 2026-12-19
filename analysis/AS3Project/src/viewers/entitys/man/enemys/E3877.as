package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3877 extends MonsterEntity
   {
      
      private var effect1_2_pos:Vector2D;
      
      public function E3877()
      {
         super();
         EventManager.on("OnSensorEnter_SkillRange",OnSensorEnterSkillRange);
      }
      
      private function OnSensorEnterSkillRange(param1:BodyUserData) : void
      {
         var _loc2_:SkillEntity = param1.entity as SkillEntity;
         if(_loc2_ && (_loc2_.effName == "attack1_1" || _loc2_.effName == "attack1_2"))
         {
            SimpleTextLog.getIns().log2("bullet.skillConfigVo.skillDefault",_loc2_.skillConfigVo.skillDefault);
            SimpleTextLog.getIns().log2("getSkillConfigVo(ActionState.EFFECT1).skillDefault",getSkillConfigVo(71).skillDefault);
            _loc2_.skillConfigVo.skillDefault += getSkillConfigVo(71).skillDefault;
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
      
      override public function destory() : void
      {
         super.destory();
         EventManager.off("OnSensorEnter_SkillRange",OnSensorEnterSkillRange);
      }
   }
}

