package viewers.container
{
   import com.game.engine.events.MyEvent;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.GameData;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.SkillDebugModelManager;
   import models.managers.VipModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import models.vo.module.VIPVo;
   import modules.ApplicationFacade;
   import modules.systemset.model.SystemVo;
   import viewers.container.uis.DebugWindowMediator;
   import viewers.container.uis.PetTowerSpeed;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class Test2BattleMap extends BattleMap
   {
      
      private var _bosss:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _ready:Boolean;
      
      private var _diyu_readygo:MovieClip;
      
      private var mtotal:int = -1;
      
      private var _bgs:Array = [];
      
      private var time1:int;
      
      private var time:int;
      
      private var currBossId:int;
      
      private var _speeduptxt:MovieClip;
      
      public function Test2BattleMap()
      {
         super();
         SkillDebugModelManager.getIns().clear();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(currBossId < 1)
         {
            currBossId = param1.configVo.id;
            time = 120000;
         }
         _bosss.push(_loc7_);
         return _loc7_;
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         EventManager.on("onManaualInputMonsterId",this.onManaualInputMonsterId);
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("petPkUI"),"swf",onPetPkUILoadComplete);
      }
      
      private function onPetPkUILoadComplete(... rest) : void
      {
         this.createPetTowerSpeedUp();
      }
      
      private function onManaualInputMonsterId(param1:*) : void
      {
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:MonsterConfigVO = null;
         var _loc3_:UserVO = null;
         var _loc6_:Vector2D = null;
         var _loc2_:RoleConfigVO = ManModelManager.getIns().getManById(param1,"monster");
         if(_loc2_)
         {
            _loc4_ = [_loc2_.id];
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc5_ = ManModelManager.getIns().getManById(_loc4_[_loc7_],"monster") as MonsterConfigVO;
               _loc5_.clone();
               _loc3_ = UserVO.buildFrom(_loc5_);
               _loc3_.type = _loc5_.getType();
               _loc3_.charID = _loc5_.id;
               _loc3_.configVo = _loc5_;
               _loc3_.campId = 2;
               _loc6_ = Vector2D.weak(500,200);
               _loc6_.y = _loc6_.y - 30;
               ApplicationFacade.getInstance().sendNotification("addMonster",{
                  "userVo":_loc3_,
                  "pos":_loc6_,
                  "birthId":-1,
                  "parent":null,
                  "scaleX":1
               });
               _loc7_++;
            }
         }
         time = 120000;
         time1 = 0;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc3_:int = 0;
         _loc4_ = 0;
         var _loc2_:DebugWindowMediator = null;
         super.onEnter(param1);
         if(time > 0 && _bosss)
         {
            time1 += param1;
            if(time1 >= 1000)
            {
               time1 -= 1000;
               _loc4_ = 0;
               while(_loc4_ < _bosss.length)
               {
                  _bosss[_loc4_].userVo.updateHP(-_bosss[_loc4_].userVo.allhpMax * 0.012,false);
                  ApplicationFacade.getInstance().sendNotification("NF_PLAYER_HP_CHANGE",{
                     "userVo":_bosss[_loc4_].userVo,
                     "value":1
                  });
                  _loc4_++;
               }
            }
            time -= param1;
            if(time <= 0)
            {
               _loc4_ = 0;
               while(_loc4_ < _bosss.length)
               {
                  if(!_bosss[_loc4_].isDie)
                  {
                     _bosss[_loc4_].goToDieNoKillBySelf();
                  }
                  _loc4_++;
               }
            }
         }
         if(_bosss)
         {
            _loc3_ = 0;
            _loc4_ = 0;
            while(_loc4_ < _bosss.length)
            {
               if(_bosss[_loc4_].deleted)
               {
                  if(_bosss[_loc4_].userVo.entitieId)
                  {
                     _loc2_ = ApplicationFacade.getInstance().retrieveMediator("DebugWindowMediator") as DebugWindowMediator;
                     if(_loc2_)
                     {
                        _loc2_.removeAtt(_bosss[_loc4_].userVo.entitieId);
                     }
                  }
                  _loc3_++;
               }
               _loc4_++;
            }
            if(_loc3_ >= _bosss.length)
            {
               gotoNextBoss();
            }
         }
      }
      
      private function gotoNextBoss() : void
      {
         this.currBossId;
         var _loc1_:RoleConfigVO = ManModelManager.getIns().getNextMons(this.currBossId);
         if(_loc1_)
         {
            this.currBossId = _loc1_.id;
            onManaualInputMonsterId(_loc1_.id);
         }
      }
      
      private function createPetTowerSpeedUp() : void
      {
         var _loc9_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc5_:int = 5;
         if(_loc5_ < 1)
         {
            return;
         }
         if(!_speeduptxt)
         {
            _speeduptxt = getPetPkMc("speeduptxt");
            _speeduptxt.mouseEnabled = _speeduptxt.mouseChildren = false;
            _speeduptxt.x = 470;
            _speeduptxt.y = 80;
            this.tipsprite.addChild(_speeduptxt);
            _speeduptxt.visible = false;
         }
         var _loc3_:VIPVo = VipModelManager.getIns().getVIPVoById(_loc5_);
         var _loc2_:int = _loc3_.petChallengeRate;
         var _loc8_:int = 0;
         var _loc1_:Array = [];
         while(_loc8_ < _loc5_ + 1)
         {
            _loc3_ = VipModelManager.getIns().getVIPVoById(_loc8_);
            if(_loc3_.petChallengeRate > 0 && _loc1_.indexOf(_loc3_.petChallengeRate) == -1)
            {
               _loc1_.push(_loc3_.petChallengeRate);
            }
            _loc8_++;
         }
         var _loc7_:String = "btn_ptjs" + _loc2_ + "_1";
         var _loc6_:String = "btn_ptjs" + _loc2_ + "_2";
         _loc9_ = getPetPkMc(_loc7_);
         _loc4_ = getPetPkMc(_loc6_);
         new PetTowerSpeed(this.tipsprite,240,50,_loc1_);
         _speeduptxt.txt.text = _loc2_ + "倍加速中...";
         this.tipsprite.addEventListener("speedup_open",onspeedup_open);
         this.tipsprite.addEventListener("speedup_close",speedup_close);
      }
      
      private function getPetPkMc(param1:String) : MovieClip
      {
         var _loc2_:Class = AssetManager.getIns().getClass("petPkUI",param1);
         return new _loc2_();
      }
      
      protected function onspeedup_open(param1:MyEvent) : void
      {
         if(_speeduptxt)
         {
            if(param1.data)
            {
               _speeduptxt.txt.text = param1.data.speed + 1 + "倍加速中...";
            }
            _speeduptxt.visible = true;
         }
      }
      
      protected function speedup_close(param1:Event) : void
      {
         if(_speeduptxt)
         {
            _speeduptxt.visible = false;
         }
      }
      
      private function getSpeed() : int
      {
         var _loc1_:SystemVo = GameData.systemData.readSo();
         if(!_loc1_)
         {
            return 0;
         }
         return _loc1_.saveData["PetTowerSpeed"] || 0;
      }
      
      override public function destroy() : void
      {
         EventManager.off("onManaualInputMonsterId",this.onManaualInputMonsterId);
         super.destroy();
      }
   }
}

