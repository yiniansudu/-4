package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.GameEvent;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.component.CreateMonsterTrigger;
   import viewers.component.Trigger;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class ZhanlingxuanshangBattleMap extends BattleMap
   {
      
      private var progress1:MovieClip;
      
      private var progress2:MovieClip;
      
      private var _per1:Number = 0;
      
      private var _per2:Number = 0;
      
      private var hasBoss:Boolean;
      
      private var _trigger1:Trigger;
      
      private var _trigger2:Trigger;
      
      private var _allMonsterDead:Boolean;
      
      private var _run_tip1:AnimationMovieclip;
      
      private var _isWin:Boolean;
      
      public function ZhanlingxuanshangBattleMap()
      {
         super();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(this._isWin)
         {
            return null;
         }
         return super.createMonster(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         var _loc4_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc3_:Class = _ass.getClass(_loc4_,"progress1");
         progress1 = new _loc3_();
         progress1.x = 343;
         progress1.y = 48;
         tipsprite.addChild(progress1);
         progress1.mcMask.scaleX = _per1;
         progress1.mcGrow.visible = false;
         var _loc2_:String = progress1.txtName.text;
         var _loc5_:Array = _loc2_.split("-");
         progress1.txtName.text = _loc5_[0] + _loc5_[1];
         _loc3_ = _ass.getClass(_loc4_,"progress1");
         progress2 = new _loc3_();
         progress2.x = 633;
         progress2.y = progress1.y;
         tipsprite.addChild(progress2);
         progress2.mcMask.scaleX = _per2;
         progress2.mcGrow.visible = false;
         progress2.txtName.text = _loc5_[0] + _loc5_[2];
         this.stage.addEventListener("progress1",this.onProgress1);
         this.stage.addEventListener("progress2",this.onProgress2);
         this.stage.addEventListener("onMonsterBirthAllDead",this.onMonsterBirthAllDead);
         GameFrame.getCurrentFrame().pause();
         createUI();
      }
      
      protected function createUI() : void
      {
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         var _loc3_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc1_:Class = AssetManager.getIns().getClass(_loc3_,"run_tip1");
         _run_tip1 = new AnimationMovieclip(_loc1_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         tipsprite.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 130;
      }
      
      protected function onTip1C(param1:Event) : void
      {
         param1.currentTarget.removeEventListener("complete",onTip1C);
         GameFrame.getCurrentFrame().resume();
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.removeMask();
      }
      
      protected function onMonsterBirthAllDead(param1:GameEvent) : void
      {
         this._allMonsterDead = true;
      }
      
      protected function onProgress2(param1:GameEvent) : void
      {
         this._per2 = param1.data[2];
         this._trigger2 = param1.data[4];
         this.showProgress(this.progress2,param1.data);
         this.checkOver();
      }
      
      private function onProgress1(param1:GameEvent) : void
      {
         this._per1 = param1.data[2];
         this._trigger1 = param1.data[4];
         this.showProgress(this.progress1,param1.data);
         this.checkOver();
      }
      
      private function showProgress(param1:MovieClip, param2:*) : void
      {
         param1.mcMask.scaleX = Math.abs(param2[2]);
         param1.mcMy.visible = param2[2] > 0;
         param1.mcEnemy.visible = param2[2] < 0;
         param1.mcGrow.visible = param2[3];
      }
      
      private function checkOver() : void
      {
         var _loc1_:TMXLayer = null;
         var _loc2_:TMXLayer = null;
         if(this._per1 == -1 || this._per2 == -1)
         {
            ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
         }
         else if(this._per1 == 1 && this._per2 == 1)
         {
            this.stage.removeEventListener("progress1",this.onProgress1);
            this.stage.removeEventListener("progress2",this.onProgress2);
            this.stage.removeEventListener("onMonsterBirthAllDead",this.onMonsterBirthAllDead);
            this.progress1.parent.removeChild(this.progress1);
            this.progress2.parent.removeChild(this.progress2);
            _loc1_ = this.getBgByName("front11");
            if(_loc1_)
            {
               _loc1_.destroy();
            }
            _loc2_ = this.getBgByName("front12");
            if(_loc2_)
            {
               _loc2_.destroy();
            }
            if(this._trigger1)
            {
               this._trigger1.destory();
            }
            if(this._trigger2)
            {
               this._trigger2.destory();
            }
            this._isWin = true;
            creteExitGateway();
            BattleModelManager.getIns().clearCreateMonsterTrigger();
            ApplicationFacade.getInstance().sendNotification("cmdClearAllMonster",{"boss":1});
         }
         else if(this._per1 == 1 || this._per2 == 1)
         {
            if(!this.hasBoss)
            {
               this.hasBoss = true;
               sendBoss();
            }
         }
      }
      
      private function sendBoss() : void
      {
         for each(var _loc1_:CreateMonsterTrigger in _createMonsterTriggers)
         {
            if(_loc1_.properties.properties.point == "50")
            {
               ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",_loc1_);
            }
         }
      }
      
      override protected function removeEventListeners() : void
      {
         super.removeEventListeners();
         this.stage.removeEventListener("progress1",this.onProgress1);
         this.stage.removeEventListener("progress2",this.onProgress2);
         this.stage.removeEventListener("onMonsterBirthAllDead",this.onMonsterBirthAllDead);
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

