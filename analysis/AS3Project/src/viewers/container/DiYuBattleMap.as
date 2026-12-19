package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import models.managers.ManResourceManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class DiYuBattleMap extends BattleMap
   {
      
      private var _boss:MonsterEntity;
      
      private var _ready:Boolean;
      
      private var _diyu_readygo:MovieClip;
      
      private var mtotal:int = -1;
      
      private var _bgs:Array = [];
      
      public function DiYuBattleMap()
      {
         super();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(!_boss && param1.type == "monster" && param1.boss == 1)
         {
            _boss = _loc7_;
         }
         return _loc7_;
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         super.onMapComplete(param1);
         mtotal = BattleModelManager.getIns().monsterTotal - 1;
         if(_levInfo.id == 2015 || _levInfo.id == 2008 || (_levInfo.id == 2016 || _levInfo.id == 2009) || (_levInfo.id == 2012 || _levInfo.id == 2019) || (_levInfo.id == 2010 || _levInfo.id == 2017) || (_levInfo.id == 2011 || _levInfo.id == 2018))
         {
            _loc3_ = 0;
            while(_loc3_ < _map.layers.length)
            {
               _loc2_ = _map.layers[_loc3_];
               if(_loc2_ && _loc2_.name.indexOf("bg1") != -1 && _loc2_.name.length == 4)
               {
                  _bgs.unshift(_loc2_);
                  _loc2_.visible = false;
               }
               _loc3_++;
            }
            _bgs.sort(sss);
            _bgs[0].visible = true;
         }
      }
      
      private function sss(param1:TMXLayer, param2:TMXLayer) : int
      {
         var _loc3_:int = int(param1.name.slice(2,param1.name.length));
         var _loc4_:int = int(param2.name.slice(2,param2.name.length));
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(_loc3_ < _loc4_)
         {
            return -1;
         }
         return 0;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(_boss && _boss.isDie && _ready == false)
         {
            addReady();
         }
      }
      
      private function addReady() : void
      {
         if(_boss)
         {
            GameFrame.juggler.delayCall(clearbb,1000,_boss.manConfigVo.id);
         }
         _ready = true;
         if(mtotal == 0)
         {
            return;
         }
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","diyu_readygo");
         _diyu_readygo = new _loc1_();
         _diyu_readygo.mouseChildren = _diyu_readygo.mouseEnabled = false;
         _diyu_readygo.mc_d.gotoAndStop(4);
         tipsprite.addChild(_diyu_readygo);
         _diyu_readygo.x = 940 / 2;
         _diyu_readygo.y = 590 / 2;
         var _loc3_:Timer = new Timer(onTimer,1000,3);
         _loc3_.start();
         _boss = null;
         _ready = false;
         mtotal = mtotal - 1;
      }
      
      private function clearbb(param1:int) : void
      {
         ManResourceManager.getIns().disposeMonster(param1);
      }
      
      override public function pause() : void
      {
         var _loc1_:TopLayerMediator = null;
         super.pause();
         if(_diyu_readygo)
         {
            _loc1_ = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
            _loc1_.viewer.removeMask();
         }
      }
      
      private function onTimer() : void
      {
         var _loc1_:TopLayerMediator = null;
         if(_diyu_readygo)
         {
            _diyu_readygo.mc_d.gotoAndStop(_diyu_readygo.mc_d.currentFrame - 1);
            if(_diyu_readygo.mc_d.currentFrame == 1)
            {
               _loc1_ = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
               _loc1_.viewer.removeMask();
               _diyu_readygo.parent.removeChild(_diyu_readygo);
               _diyu_readygo = null;
               changeBg();
            }
         }
      }
      
      private function changeBg() : void
      {
         var _loc1_:TMXLayer = null;
         if(_bgs.length > 1)
         {
            _loc1_ = _bgs.shift();
            _loc1_.visible = false;
            _loc1_ = _bgs[0];
            _loc1_.visible = true;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

