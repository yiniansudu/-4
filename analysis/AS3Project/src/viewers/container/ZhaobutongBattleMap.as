package viewers.container
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.vo.MonsterBirthVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.layers.UILayer;
   import viewers.container.layers.UILayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class ZhaobutongBattleMap extends BattleMap
   {
      
      private var _bossTrigger:CreateMonsterTrigger;
      
      private var trueMonsterIds:Array = [];
      
      private var hitTrueTotal:int = 0;
      
      private var hitFalseTotal:int;
      
      private var _anserRight:int;
      
      private var _anserWrong:int;
      
      private var monsterTrigger:CreateMonsterTrigger;
      
      private var isNoCal:Boolean;
      
      private var _per1:Number = 1;
      
      private var mcUI:MovieClip;
      
      public function ZhaobutongBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc12_:MonsterBirthVO = null;
         var _loc10_:int = 0;
         var _loc5_:CreateMonsterTrigger = null;
         var _loc9_:int = 0;
         var _loc14_:Array = null;
         var _loc8_:int = 0;
         var _loc16_:int = 0;
         var _loc3_:int = 0;
         var _loc13_:Array = null;
         var _loc2_:int = 0;
         super.onMapComplete(param1);
         var _loc6_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc15_:Class = _ass.getClass(_loc6_,"mcUI");
         mcUI = new _loc15_();
         mcUI.x = 0;
         mcUI.y = 0;
         tipsprite.addChild(mcUI);
         mcUI.mcProgress.mcMask.scaleX = 1;
         mcUI.mcDialog.visible = false;
         mcUI.mcDialog.btnClose.addEventListener("click",onbtnClose);
         mcUI.btnDialog.addEventListener("click",onbtnDialog);
         getUILayer().addChild(mcUI);
         var _loc4_:Dictionary = BattleModelManager.getIns().screenMonsterTrigger;
         var _loc11_:Array = [];
         var _loc17_:Object = {};
         for each(var _loc7_:Array in _loc4_)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc7_.length)
            {
               _loc5_ = _loc7_[_loc10_];
               if(_loc5_.properties && _loc5_.properties.properties.hasOwnProperty("boss"))
               {
                  _anserRight = _loc5_.properties.properties.toTriggerWave;
                  _anserWrong = _loc5_.properties.properties.toGameOverWave;
                  _bossTrigger = _loc5_;
               }
               else
               {
                  this.monsterTrigger = _loc5_;
                  _loc9_ = 0;
                  while(_loc9_ < _loc5_.monsterBirths.length)
                  {
                     _loc12_ = _loc5_.monsterBirths[_loc9_];
                     if(_loc12_.properties.hasOwnProperty("randomMonsterIds"))
                     {
                        if(!_loc17_[_loc12_.properties.group])
                        {
                           _loc17_[_loc12_.properties.group] = [];
                        }
                        _loc17_[_loc12_.properties.group].push(_loc12_);
                     }
                     _loc9_++;
                  }
               }
               _loc10_++;
            }
         }
         for(var _loc18_:String in _loc17_)
         {
            _loc14_ = _loc17_[_loc18_];
            _loc8_ = int(_loc14_.length);
            _loc16_ = BattleModelManager.getIns().getRandom() * _loc8_;
            _loc3_ = 0;
            while(_loc3_ < _loc8_)
            {
               _loc12_ = _loc14_[_loc3_];
               _loc13_ = String(_loc12_.properties.randomMonsterIds).split(",");
               trueMonsterIds.push(int(_loc13_[0]));
               if(_loc3_ == _loc16_)
               {
                  _loc2_ = BattleModelManager.getIns().getRandom() * (_loc13_.length - 1);
                  _loc12_.properties.randomMonsterId_ok = _loc13_[1 + _loc2_];
               }
               else
               {
                  _loc12_.properties.randomMonsterId_ok = _loc13_[0];
               }
               SimpleTextLog.getIns().log2(_loc18_ + "\tmid=",_loc12_.properties.randomMonsterId_ok,"mb.id=" + _loc12_.id);
               _loc3_++;
            }
         }
         this.onbtnDialog();
      }
      
      private function onbtnDialog(param1:* = null) : void
      {
         this.mcUI.mcDialog.visible = true;
         this._levInfo.isCanNotUseShortKey = true;
         GameFrame.getCurrentFrame().pause();
      }
      
      private function onbtnClose(param1:*) : void
      {
         this.mcUI.mcDialog.visible = false;
         this._levInfo.isCanNotUseShortKey = false;
         GameFrame.getCurrentFrame().resume();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:TextField = null;
         var _loc8_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(trueMonsterIds.indexOf(param1.charID) > -1)
         {
            if(false && GameData.uid == 100)
            {
               _loc7_ = new TextField();
               _loc7_.text = "真";
               _loc8_.display.addChild(_loc7_);
            }
         }
         if(param1.configVo.boss == 1)
         {
            this._levInfo.isCanNotUseShortKey = false;
            if(mcUI)
            {
               if(mcUI.parent && mcUI.parent.contains(mcUI))
               {
                  mcUI.parent.removeChild(mcUI);
               }
               mcUI = null;
            }
         }
         return _loc8_;
      }
      
      override public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
         super.onMonsterDead(param1,param2,param3);
         if(this.isNoCal || MonsterEntity(param4) && MonsterEntity(param4).isKillBySelf)
         {
            return;
         }
         if(trueMonsterIds.indexOf(param3.charID) > -1)
         {
            hitTrueTotal = hitTrueTotal + 1;
            mcUI.mcProgress.mcMask.scaleX = (_anserWrong - hitTrueTotal) / _anserWrong;
            if(_anserWrong - hitTrueTotal <= 0)
            {
               ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
            }
            this.clearWaveMonster();
         }
         else
         {
            hitFalseTotal = hitFalseTotal + 1;
            if(hitFalseTotal == this._anserRight)
            {
               this.monsterTrigger.monsterBirths.length = 0;
               ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",this._bossTrigger);
               this.isNoCal = true;
            }
            this.clearWaveMonster();
         }
         SimpleTextLog.getIns().log2("_hitTrueTotal=" + hitTrueTotal,"hitFalseTotal=" + hitFalseTotal);
      }
      
      private function clearWaveMonster() : void
      {
         var _loc1_:Vector.<ICollide> = new Vector.<ICollide>();
         _loc1_ = _loc1_.concat(BattleModelManager.getIns().getCamp2());
         _loc1_ = _loc1_.concat(BattleModelManager.getIns().getCamp3());
         for each(var _loc2_:Entity in _loc1_)
         {
            if(_loc2_.getType() == "monster")
            {
               if(PlayerEntity(_loc2_).userVo)
               {
                  if(PlayerEntity(_loc2_).userVo.boss == 0)
                  {
                     PlayerEntity(_loc2_).display.visible = false;
                     PlayerEntity(_loc2_).goToDie();
                  }
               }
            }
         }
      }
      
      override public function destroy() : void
      {
         if(mcUI)
         {
            if(mcUI.parent && mcUI.parent.contains(mcUI))
            {
               mcUI.parent.removeChild(mcUI);
            }
            mcUI = null;
         }
         super.destroy();
      }
      
      public function getUILayer() : UILayer
      {
         var _loc1_:UILayerMediator = ApplicationFacade.getInstance().retrieveMediator("UILayerMediator") as UILayerMediator;
         return _loc1_.getViewComponent() as UILayer;
      }
      
      override public function ResSendRoleInfo() : void
      {
         getUILayer().addChild(mcUI);
      }
   }
}

