package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.vo.MonsterBirthVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import viewers.component.Cartoon;
   import viewers.component.CreateMonsterTrigger;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   
   public class Shouweixumi4BattleMap extends BattleMap
   {
      
      private static var BossWave1:Array = [4082,4084];
      
      private static var BossWave2:Array = [4089,4093];
      
      private var _daojishi:MovieClip;
      
      private var _started:Boolean;
      
      private var _nowWave:int = 1;
      
      private var _nextTime:int = -100;
      
      private var _toTalTime:int;
      
      private var _npc:MonsterEntity;
      
      private var e3:Entity;
      
      private var e4:Entity;
      
      private var e5:Entity;
      
      private var _uBoss:Vector.<UserVO> = new Vector.<UserVO>();
      
      private var _deads:Array = [];
      
      private var _totalWave:int;
      
      private var urls:Array;
      
      private var mans:Array;
      
      private var _isAllBossDead:Boolean;
      
      public function Shouweixumi4BattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc3_:* = null;
         var _loc5_:MonsterBirthVO = null;
         var _loc10_:int = 0;
         var _loc4_:CreateMonsterTrigger = null;
         var _loc9_:int = 0;
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         super.onMapComplete(param1);
         _totalWave = 50;
         if(_levInfo.id == 2054)
         {
            _totalWave = 40;
         }
         if(this.showCartoon)
         {
            new Cartoon(this._levInfo.manhua,null,this.showCartoon_skip,pausep,resumep);
         }
         else
         {
            this.onC(null);
         }
         e3 = map.getEntityByTriggerID(3);
         e4 = map.getEntityByTriggerID(4);
         e5 = map.getEntityByTriggerID(5);
         var _loc2_:Dictionary = BattleModelManager.getIns().screenMonsterTrigger;
         mans = [];
         for each(var _loc8_:Array in _loc2_)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc8_.length)
            {
               _loc4_ = _loc8_[_loc10_];
               _loc9_ = 0;
               while(_loc9_ < _loc4_.monsterBirths.length)
               {
                  _loc5_ = _loc4_.monsterBirths[_loc9_];
                  if(_loc5_.properties.hasOwnProperty("randomMonsterIds"))
                  {
                     _loc7_ = String(_loc5_.properties.randomMonsterIds).split(",");
                     _loc6_ = BattleModelManager.getIns().getRandom() * _loc7_.length;
                     _loc5_.properties.randomMonsterId_ok = _loc7_[_loc6_];
                     mans.push(_loc7_[_loc6_]);
                  }
                  else if(_loc5_.properties && _loc5_.properties.hasOwnProperty("includeSummonRandommMonsterIds"))
                  {
                     if(_loc5_.properties.randomMonsterId_ok)
                     {
                        mans.push(_loc5_.properties.randomMonsterId_ok);
                     }
                  }
                  _loc9_++;
               }
               _loc10_++;
            }
         }
         urls = getMansURls(mans);
         AssetManager.getIns().loadAsset(urls[0],"swf",onmanc);
      }
      
      private function onmanc(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().buildResourceByMan(mans[0],_loc2_,true);
         mans.shift();
         urls.shift();
         if(urls.length > 0)
         {
            AssetManager.getIns().loadAsset(urls[0],"swf",onmanc);
         }
      }
      
      private function getMansURls(param1:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = ManModelManager.getIns().getManById(param1[_loc5_],null).resourcesId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc3_);
            _loc2_ = _loc2_.concat(_loc4_.getManBattleURLS());
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function bg11OnAlapha() : void
      {
         this.stage.addEventListener("click",onC);
      }
      
      protected function onC(param1:MouseEvent) : void
      {
         this.stage.removeEventListener("click",onC);
         addEventListeners();
         var _loc3_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc2_:Class = _ass.getClass(_loc3_,"daojishi");
         _daojishi = new _loc2_();
         _daojishi.x = 940 / 2;
         _daojishi.y = 20;
         tipsprite.addChild(_daojishi);
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(_started == false && param1.type == "monster" && param1.campId == 2)
         {
            startCountDown();
            _started = true;
         }
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(param1.charID == 4097)
         {
            _npc = _loc7_;
         }
         if(param1.charID == 4093 || [4090,4091,4092].indexOf(param1.charID) > -1)
         {
            _uBoss.push(param1);
         }
         return _loc7_;
      }
      
      private function startCountDown() : void
      {
         _nextTime = BattleModelManager.getIns().getNextWaveTime(_nowWave + 1);
         if(_nextTime == 0 || _nowWave >= _totalWave)
         {
            _nextTime = -100;
            _daojishi.visible = false;
            return;
         }
         _toTalTime = BattleModelManager.getIns().getNextWaveTime(_nowWave + 1);
         if(!_daojishi)
         {
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         if(_nextTime != -100)
         {
            _nextTime -= param1;
            if(_daojishi)
            {
               _daojishi.mcmask.scaleX = 1 - _nextTime / _toTalTime;
               _daojishi.mcbar.x = -127 + 300 * _daojishi.mcmask.scaleX;
            }
            if(_nextTime <= 0)
            {
               ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",{"wave":_nowWave + 1},"createWave");
               startCountDown();
            }
         }
         if(_daojishi)
         {
            if(_daojishi.txt_wave.text != "第" + _nowWave + "波")
            {
               _daojishi.txt_wave.text = "第" + _nowWave + "波";
            }
         }
         super.onEnter(param1);
      }
      
      override public function updateWave(param1:int) : void
      {
         if(param1 > _nowWave)
         {
            _nowWave = param1;
            startCountDown();
         }
      }
      
      override public function goInNextScreen() : void
      {
         if(_isComplete || !this._isAllBossDead)
         {
            return;
         }
         super.goInNextScreen();
         ApplicationFacade.getInstance().sendNotification("cmdClearAllMonster");
         _nextTime = -100;
         _daojishi.visible = false;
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
      
      override public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         if(param3 && param3.iszhaohuan && param3.campId == 1)
         {
            return;
         }
         if(param1.boss == 1)
         {
            _loc8_ = 1;
            _loc5_ = -1;
            _loc5_ = BossWave1.indexOf(param1.id);
            if(_loc5_ == -1)
            {
               _loc5_ = BossWave2.indexOf(param1.id);
               _loc8_ = 2;
            }
            if(_loc5_ > -1)
            {
               if(_loc8_ == 1)
               {
                  _loc6_ = int(BossWave1[_loc5_]);
                  setTimeout(ManResourceManager.getIns().clearMonster,1000,_loc6_);
                  _deads.push(_loc6_);
               }
               else if(_loc8_ == 2)
               {
                  _loc7_ = int(BossWave2[_loc5_]);
                  setTimeout(ManResourceManager.getIns().clearMonster,1000,_loc7_);
                  _deads.push(_loc7_);
               }
            }
            else if(this._levInfo.id == 2067)
            {
               setTimeout(ManResourceManager.getIns().clearMonster,1000,param1.id);
            }
         }
         _loc9_ = 0;
         while(_loc9_ < this._uBoss.length)
         {
            if(this._uBoss[_loc9_].entitieId == param3.entitieId)
            {
               this._uBoss.splice(_loc9_,1);
               if(this._uBoss.length == 0)
               {
                  this._isAllBossDead = true;
                  this.goInNextScreen();
               }
               break;
            }
            _loc9_++;
         }
      }
      
      override public function OnNpcDead() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().pause();
         }
         if(_npc.userVo.charID == 4096)
         {
            CreateComponent.createAutoWarnBar("很遗憾！文殊菩萨重伤昏迷，任务失败。");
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
         var _loc2_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc1_:Class = _ass.getClass(_loc2_,"daojishi");
         _daojishi = new _loc1_();
         _daojishi.x = 940 / 2;
         _daojishi.y = 20;
         tipsprite.addChild(_daojishi);
      }
      
      private function resumep2() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
      }
   }
}

