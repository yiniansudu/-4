package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3048 extends MonsterEntity
   {
      
      public function E3048()
      {
         super();
      }
      
      override public function getCollidedWidth(param1:ICollide) : Boolean
      {
         return false;
      }
      
      override public function collided(param1:ICollide, param2:ICollide) : void
      {
         super.collided(param1,param2);
      }
      
      override protected function onHurt() : void
      {
         var _loc2_:E3034 = _parent as E3034;
         var _loc1_:Entity = _loc2_.getSonIndex();
         if(_loc1_.userVo.charID == this.userVo.charID)
         {
            if(this._attackPosition.x > this.position.x && this._direction == -1)
            {
               super.onHurt();
            }
            else if(this._attackPosition.x < this.position.x && this._direction == 1)
            {
               super.onHurt();
            }
         }
      }
      
      override public function setToDie() : void
      {
         if(this.userVo.hp <= 0)
         {
         }
         super.setToDie();
      }
   }
}

