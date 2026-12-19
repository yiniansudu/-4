package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import models.managers.ManResourceManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import viewers.component.Cartoon;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class Shouweixumi4BossBattleMap extends BattleMap
   {
      
      private var _daojishi:MovieClip;
      
      private var _started:Boolean;
      
      private var _nowWave:int = 1;
      
      private var _npc:MonsterEntity;
      
      private var e3:Entity;
      
      private var e4:Entity;
      
      private var e5:Entity;
      
      private var _uBoss:UserVO;
      
      private var _deads:Array = [];
      
      private var urls:Array;
      
      private var mans:Array;
      
      public function Shouweixumi4BossBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
         ApplicationFacade.getInstance().sendNotification("cmdClearAllMonster");
         if(this.showCartoon)
         {
            new Cartoon(this._levInfo.manhua,null,this.showCartoon_skip,pausep,resumep);
         }
         else
         {
            this.onC2(null);
         }
      }
      
      protected function onC2(param1:MouseEvent) : void
      {
         if(!this.stage)
         {
            return;
         }
         addEventListeners();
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
      
      override public function OnNpcDead() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().pause();
         }
         if(_npc.userVo.charID == 3269)
         {
            CreateComponent.createAutoWarnBar("很遗憾！观音重伤昏迷，任务失败。");
         }
         else if(_npc.userVo.charID == 3472)
         {
            CreateComponent.createAutoWarnBar("很遗憾！地藏重伤昏迷，任务失败。");
         }
         setTimeout(super.OnNpcDead,3000);
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         super.destroy();
         var _loc1_:Array = _levInfo.monsterID;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            ManResourceManager.getIns().disposeMonster(_loc1_[_loc2_]);
            _loc2_++;
         }
         if(!_deads)
         {
         }
      }
      
      private function pausep() : void
      {
         pause();
         GameFrame.getCurrentFrame().pause();
      }
      
      private function resumep() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
      }
   }
}

