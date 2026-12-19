package viewers.entitys.man.enemys
{
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3549 extends MonsterEntity
   {
      
      private var _nowTime:int = 0;
      
      public function E3549()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 71)
         {
            _nowTime += param1;
            if(_nowTime >= 1000)
            {
               _nowTime -= 1000;
               devLocal_addBuff();
            }
         }
      }
      
      override protected function skill1() : void
      {
         _nowTime = 0;
         super.skill1();
      }
      
      private function devLocal_addBuff() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Entity = null;
         var _loc1_:Rectangle = new Rectangle(this.position.x - 56,this.position.y - 140,121,290);
         var _loc3_:Array = BattleModelManager.getIns().getManInRecViewBy(this,this.userVo.campId,[],_loc1_);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_ && _loc2_ == this._parent)
            {
               BuffModelManager.getIns().createBuff([8010801],null,1,_loc2_.userVo);
            }
            _loc4_++;
         }
      }
   }
}

