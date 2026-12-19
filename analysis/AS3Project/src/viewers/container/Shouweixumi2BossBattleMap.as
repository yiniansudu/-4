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
   
   public class Shouweixumi2BossBattleMap extends BattleMap
   {
      
      private var _daojishi:MovieClip;
      
      private var _started:Boolean;
      
      private var _nowWave:int = 1;
      
      private var _nextTime:int = -100;
      
      private var _toTalTime:int;
      
      private var _npc:MonsterEntity;
      
      private var e3:Entity;
      
      private var e4:Entity;
      
      private var e5:Entity;
      
      private var _uBoss:UserVO;
      
      private var _deads:Array = [];
      
      private var urls:Array;
      
      private var mans:Array;
      
      public function Shouweixumi2BossBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:* = null;
         super.onMapComplete(param1);
         if(getBgByName("bg12"))
         {
            getBgByName("bg12").visible = true;
         }
         if(getBgByName("bg11"))
         {
            getBgByName("bg11").visible = false;
         }
         addEventListeners();
         var _loc3_:TMXLayer = getBgByName("bg15");
         var _loc4_:TMXLayer = getBgByName("bg16");
         var _loc5_:TMXLayer = getBgByName("bg17");
         var _loc6_:TMXLayer = getBgByName("bg18");
         if(_loc3_)
         {
            _loc3_.visible = false;
         }
         if(_loc4_)
         {
            _loc4_.visible = false;
         }
         if(_loc5_)
         {
            _loc5_.visible = false;
         }
         if(_loc6_)
         {
            _loc6_.visible = false;
         }
         e3 = map.getEntityByTriggerID(3);
         e4 = map.getEntityByTriggerID(4);
         e5 = map.getEntityByTriggerID(5);
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
         ApplicationFacade.getInstance().sendNotification("cmdClearAllMonster");
         var _loc1_:TMXLayer = getBgByName("bg10");
         var _loc3_:TMXLayer = getBgByName("bg14");
         _loc1_.visible = false;
         _loc3_.visible = true;
         if(this.showCartoon)
         {
            new Cartoon(this._levInfo.manhua,null,this.showCartoon_skip,pausep,resumep);
         }
         else
         {
            this.onC2(null);
         }
         var _loc2_:TMXLayer = getBgByName("bg12");
         var _loc4_:TMXLayer = getBgByName("bg15");
         var _loc5_:TMXLayer = getBgByName("bg16");
         var _loc6_:TMXLayer = getBgByName("bg17");
         var _loc7_:TMXLayer = getBgByName("bg18");
         if(_loc4_)
         {
            _loc4_.visible = true;
         }
         if(_loc5_)
         {
            _loc5_.visible = true;
         }
         if(_loc6_)
         {
            _loc6_.visible = true;
         }
         if(_loc7_)
         {
            _loc7_.visible = true;
         }
         if(_loc2_)
         {
            _loc2_.visible = false;
         }
         if(_npc)
         {
            _npc.toAttack(41);
         }
         if(e3)
         {
            e3.display.visible = false;
         }
         if(e4)
         {
            e4.display.visible = false;
         }
         if(e5)
         {
            e5.display.visible = false;
         }
      }
      
      private function bg13OnAlapha() : void
      {
         this.stage.addEventListener("click",onC2);
      }
      
      protected function onC2(param1:MouseEvent) : void
      {
         if(!this.stage)
         {
            return;
         }
         this.stage.removeEventListener("click",onC2);
         var _loc2_:TMXLayer = getBgByName("bg13");
         if(_loc2_)
         {
            _loc2_.visible = false;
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

