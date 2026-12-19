package viewers.entitys.man.enemys
{
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3692 extends MonsterEntity
   {
      
      public function E3692()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         BuffModelManager.getIns().createBuff([19003801],null,1,this.userVo);
      }
      
      override protected function onDamage(param1:Number) : void
      {
         super.onDamage(param1);
         var _loc2_:Entity = BattleModelManager.getIns().getPlayerByEntityChar(3691);
         if(_loc2_)
         {
            _loc2_.userVo.updateHP(param1,false);
         }
      }
   }
}

