package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import flash.display.Sprite;
   import models.vo.BodyUserData;
   import modules.skywars.RigidBody;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class TriggerMapBarrierAlpha extends WTrigger
   {
      
      private var bgAlphas:Array;
      
      private var activeObjs:Array;
      
      public function TriggerMapBarrierAlpha(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.bgAlphas = [];
         if(this.objvo.properties.bgAlphas)
         {
            this.bgAlphas = this.objvo.properties.bgAlphas.split(",");
         }
         this.activeObjs = [];
         if(this.objvo.properties.activeObjs)
         {
            this.activeObjs = this.objvo.properties.activeObjs.split(",");
         }
      }
      
      private function showAlpha(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Sprite = null;
         var _loc2_:Entity = null;
         _loc4_ = 0;
         while(_loc4_ < bgAlphas.length)
         {
            _loc3_ = this.getBgByName(bgAlphas[_loc4_]) as Sprite;
            if(!_loc3_)
            {
               _loc2_ = BattleMap.Ins.map.getEntityByName(bgAlphas[_loc4_]);
               if(_loc2_)
               {
                  _loc3_ = _loc2_.display;
               }
            }
            if(_loc3_)
            {
               if(param1)
               {
                  _loc3_.alpha = bgAlphas[_loc4_ + 1];
               }
               else
               {
                  _loc3_.alpha = 1;
               }
            }
            _loc4_ += 2;
         }
      }
      
      private function devLocal_activeObj(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RigidBody = null;
         _loc3_ = 0;
         while(_loc3_ < activeObjs.length)
         {
            _loc2_ = Prefab.getObjByName(activeObjs[_loc3_]) as RigidBody;
            if(_loc2_)
            {
               _loc2_.active = param1;
            }
            _loc3_++;
         }
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         showAlpha(true);
         devLocal_activeObj(true);
      }
      
      override protected function onExit() : void
      {
         super.onExit();
         this.showAlpha(false);
         devLocal_activeObj(false);
      }
   }
}

