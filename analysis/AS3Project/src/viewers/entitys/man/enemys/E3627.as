package viewers.entitys.man.enemys
{
   import com.game.engine.tile.utils.TMXLayer;
   import models.managers.BuffModelManager;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3627 extends MonsterEntity
   {
      
      private var _hasTrans:Boolean;
      
      private var _effect3:Boolean;
      
      private var fog:TMXLayer;
      
      private var k:int = 0;
      
      private var _fogFrame:int = 0;
      
      public function E3627()
      {
         super();
         fog = this.getBgByName("fog");
         if(fog)
         {
            fog.visible = false;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < BattleMap.Ins.map.layers.length)
         {
            _loc2_ = BattleMap.Ins.map.layers[_loc3_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         _effect3 = false;
         if(param1 == 73)
         {
            if(this.body)
            {
               this.body.position.setxy(this.body.position.x,370);
            }
         }
         else if(currentActionState == 71)
         {
            if(fog)
            {
               _fogFrame = 1;
               fog.visible = true;
               this.display.visible = false;
            }
         }
      }
      
      override protected function getBaiTiAction() : Object
      {
         if(currentActionState == 73)
         {
            return false;
         }
         return super.getBaiTiAction();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 73 && nowAnimation && Enabled)
         {
            if(nowAnimation.currentFrame >= 8 && !_effect3)
            {
               _effect3 = true;
               BuffModelManager.getIns().createBuff([8013001],null,1,userVo,null);
            }
         }
         else
         {
            BuffModelManager.getIns().delByconfigId2(8013001);
         }
         if(_fogFrame != 0)
         {
            _fogFrame += param1;
         }
         if(_fogFrame >= 10000)
         {
            if(fog)
            {
               fog.visible = false;
            }
            this.display.visible = true;
            _fogFrame = 0;
         }
      }
   }
}

