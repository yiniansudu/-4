package viewers.container
{
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class EMBuZhouShanBossBattleMap extends BattleMap
   {
      
      private static const Hp1:Number = 0.66;
      
      private static const Hp2:Number = 0.33;
      
      private static const SwordPos:Array = [new Point(192,320),new Point(448,320),new Point(672,320),new Point(896,320),new Point(556,440)];
      
      private var _monsters:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _phaseInd:int = 0;
      
      private var _currentMonsters:Vector.<MonsterEntity>;
      
      private var _backUpMonsters:Vector.<MonsterEntity>;
      
      private var _boss:MonsterEntity;
      
      public function EMBuZhouShanBossBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         var _loc2_:TMXLayer = getBgByName("fog");
         if(_loc2_)
         {
            _loc2_.visible = false;
         }
         if(getBgByName("bg12"))
         {
            getBgByName("bg12").visible = false;
         }
         if(getBgByName("bg13"))
         {
            getBgByName("bg13").visible = false;
         }
         var _loc3_:TMXLayer = getBgByName("bg14");
         if(_loc3_)
         {
            _loc3_.visible = false;
         }
      }
      
      private function bg11OnAlapha() : void
      {
         this.stage.addEventListener("click",onC);
      }
      
      protected function onC(param1:MouseEvent) : void
      {
         var _loc4_:TMXLayer = null;
         this.stage.removeEventListener("click",onC);
         var _loc3_:TMXLayer = getBgByName("bg12");
         var _loc5_:TMXLayer = getBgByName("bg13");
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         if(_loc3_.visible == true)
         {
            _loc3_.visible = false;
            _loc3_.parent.removeChild(_loc3_);
            if(_loc5_)
            {
               _loc5_.visible = true;
               _loc5_.alpha = 0;
               _loc2_.viewer.addChild(_loc5_);
               TweenMax.to(_loc5_,1,{
                  "alpha":1,
                  "onComplete":bg11OnAlapha
               });
            }
         }
         else if(_loc5_ && _loc5_.visible == true)
         {
            _loc5_.visible = false;
            _loc5_.parent.removeChild(_loc5_);
            this.stage.removeEventListener("click",onC);
            addEventListeners();
            _loc4_ = this.getBgByName("bg31");
            if(_loc4_)
            {
               _loc4_.visible = false;
            }
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         if(!_map)
         {
            return null;
         }
         if(!map.layers)
         {
            return null;
         }
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         return _boss = super.createMonster(param1,param2,param3,param4,param5,param6);
      }
   }
}

