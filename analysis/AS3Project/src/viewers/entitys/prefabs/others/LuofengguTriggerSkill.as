package viewers.entitys.prefabs.others
{
   import com.game.engine.character.ActionState;
   import com.game.engine.tile.model.ObjectVO;
   import models.vo.BodyUserData;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.prefabs.WTrigger;
   
   public class LuofengguTriggerSkill extends WTrigger
   {
      
      private var triggerMonsterSkill:Array;
      
      public function LuofengguTriggerSkill(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         rigid.setSensor(true,512,1 | 2 | 0x80);
         triggerMonsterSkill = this.objvo.properties.triggerMonsterSkill.split(",") || [];
      }
      
      override public function OnSensorEnter(param1:BodyUserData) : void
      {
         super.OnSensorEnter(param1);
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:ManEntity = param1.entity as ManEntity;
         _loc4_ = 0;
         while(_loc4_ < triggerMonsterSkill.length)
         {
            if(_loc3_ && _loc3_.userVo && _loc3_.userVo.charID == triggerMonsterSkill[_loc4_])
            {
               _loc3_.toIdle();
               _loc3_.toAttack(ActionState.getStateByName(triggerMonsterSkill[_loc4_ + 1]));
               _loc2_ = true;
            }
            _loc4_++;
         }
         if(!_loc2_)
         {
            return;
         }
         super.onEnter(param1);
      }
      
      override protected function onExitByMan(param1:ManEntity) : void
      {
         super.onExitByMan(param1);
      }
   }
}

