package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   import models.vo.BodyUserData;
   import modules.skywars.RigidBody;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.others.BattleExitGateway;
   
   public class WActive extends WTrigger
   {
      
      private var activeObjs:Array;
      
      private var inactiveObjs:Array;
      
      private var bgAlphas:Array;
      
      public function WActive(param1:ObjectVO)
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
         this.inactiveObjs = [];
         if(this.objvo.properties.inactiveObjs)
         {
            this.inactiveObjs = this.objvo.properties.inactiveObjs.split(",");
         }
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         var _loc3_:BattleExitGateway = null;
         var _loc2_:Array = null;
         if(this.objvo.properties.hideBgs)
         {
            hideBgs(this.objvo.properties.hideBgs.split(","));
         }
         if(this.objvo.properties.showBgs)
         {
            showBgs(this.objvo.properties.showBgs.split(","));
         }
         super.onEnter(param1);
         showAlpha(true);
         devLocal_activeObj(this.activeObjs,true);
         devLocal_activeObj(this.inactiveObjs,false);
         if(this.objvo.properties.hasOwnProperty("exitGatewayPos"))
         {
            _loc3_ = BattleMap.Ins.map.getExitBattleGateway1();
            if(_loc3_ && _loc3_.body)
            {
               _loc2_ = this.objvo.properties.exitGatewayPos.split(",");
               _loc3_.position = new Vector2D(_loc2_[0],_loc2_[1]);
               _loc3_.body.position.setxy(_loc2_[0],_loc2_[1]);
            }
         }
      }
      
      private function devLocal_activeObj(param1:*, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:* = undefined;
         _loc4_ = 0;
         for(; _loc4_ < param1.length; _loc4_++)
         {
            _loc3_ = Prefab.getObjByName(param1[_loc4_]);
            if(_loc3_ is WTrigger)
            {
               WTrigger(_loc3_).active = param2;
            }
            else if(_loc3_ is RigidBody)
            {
               _loc3_.active = param2;
            }
            else if(!_loc3_)
            {
               _loc3_ = BattleMap.Ins.map.getEntityByName(param1[_loc4_]);
               if(_loc3_)
               {
                  try
                  {
                     _loc3_.active = param2;
                  }
                  catch(error:Error)
                  {
                  }
                  continue;
               }
            }
         }
      }
      
      private function showBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = this.getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
      }
      
      private function hideBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = this.getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.visible = false;
            }
            _loc3_++;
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
   }
}

