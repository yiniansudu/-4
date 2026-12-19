package viewers.container
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.events.MyEvent;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.ai.AITree;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.ResourceManager;
   import models.managers.VipModelManager;
   import models.vo.ManConfigVO;
   import models.vo.PetUserVO;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import models.vo.module.VIPVo;
   import models.vo.pet.PetInfoVo;
   import modules.ApplicationFacade;
   import modules.pet.model.PetModelManager;
   import modules.systemset.model.SystemVo;
   import nape.phys.Body;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.uis.PetTowerSpeed;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class PetPKBattleMap extends BattleMap
   {
      
      private var _pk_readygo_tip:AnimationMovieclip;
      
      private var _pkPlayer2:Vector.<RoleEntity> = new Vector.<RoleEntity>();
      
      private var _petMc1:MovieClip;
      
      private var _petMc2:MovieClip;
      
      private var _p1Pos:Array = [new Point(300,450),new Point(200,450),new Point(100,450)];
      
      private var _p2Pos:Array = [new Point(1080,450),new Point(980,450),new Point(880,450)];
      
      private var _pet1UserVos:Vector.<UserVO> = new Vector.<UserVO>();
      
      private var _pet2UserVos:Vector.<UserVO> = new Vector.<UserVO>();
      
      private var _p1Die:int = 0;
      
      private var _p2Die:int = 0;
      
      private var _petmcs:Array = [];
      
      private var _send:Boolean;
      
      private var _viewPoint:Point = new Point(600,0);
      
      private var _p1:Vector.<PetInfoVo>;
      
      private var _p2:Vector.<PetInfoVo>;
      
      private var _ready:Boolean;
      
      private var _speeduptxt:MovieClip;
      
      private var win1:int;
      
      private var win2:int;
      
      public function PetPKBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         createUI();
         GameFrame.getCurrentFrame().pause();
         GameFrame.getCurrentFrame().nextFrameByManual();
         updateUservo(0);
      }
      
      protected function createUI() : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc3_.viewer.createMask();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","pk_readygo");
         _pk_readygo_tip = new AnimationMovieclip(_loc1_,false,this.getSpeed());
         _pk_readygo_tip.addEventListener("complete",onTip1C);
         tipsprite.addChild(_pk_readygo_tip);
         _pk_readygo_tip.x = 940 / 2;
         _pk_readygo_tip.y = 590 / 2;
         var _loc2_:int = 40;
         if(!_petMc1)
         {
            _loc1_ = _ass.getClass("mission","petInfo1");
            _loc5_ = 0;
            while(_loc5_ < _pet1UserVos.length)
            {
               _petMc1 = new _loc1_();
               _petMc1.userVo = _pet1UserVos[_loc5_];
               tipsprite.addChild(_petMc1);
               _petMc1.y = _loc2_ + _loc5_ * (_petMc1.height + 10);
               reMask(_petMc1.mcHp);
               reMask(_petMc1.mcExp);
               updatePet(_petMc1);
               _petmcs.push(_petMc1);
               _loc5_++;
            }
            _loc1_ = _ass.getClass("mission","petInfo2");
            _loc4_ = 0;
            while(_loc4_ < _pet2UserVos.length)
            {
               _petMc2 = new _loc1_();
               _petMc2.userVo = _pet2UserVos[_loc4_];
               _petMc2.x = 940 - _petMc2.width;
               tipsprite.addChild(_petMc2);
               _petMc2.y = _loc2_ + _loc4_ * (_petMc2.height + 10);
               reMask(_petMc2.mcHp);
               reMask(_petMc2.mcExp);
               updatePet(_petMc2);
               _petmcs.push(_petMc2);
               _loc4_++;
            }
         }
         this.createPetTowerSpeedUp();
      }
      
      private function reMask(param1:MovieClip) : void
      {
         param1.mcBar.mask = param1.mcMask;
      }
      
      protected function onTip1C(param1:Event) : void
      {
         startRun();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(param1.campId == 2)
         {
            param5 = -1;
         }
         return super.createMonster(param1,param2,param3,param4,param5);
      }
      
      override protected function createPlayer() : void
      {
         _p1 = new Vector.<PetInfoVo>();
         _p1 = BattleModelManager.getIns().pkPetInfo1.concat();
         _p2 = new Vector.<PetInfoVo>();
         _p2 = BattleModelManager.getIns().pkPetInfo2.concat();
         create1Pet();
         create1Pet();
         create1Pet();
         create2Pet();
         create2Pet();
         create2Pet();
      }
      
      private function create1Pet() : void
      {
         if(_p1.length <= 0)
         {
            return;
         }
         var _loc2_:Point = _p1Pos.shift();
         var _loc1_:PetInfoVo = _p1.shift();
         if(_loc1_)
         {
            _loc1_.isDie = false;
            createPetByPetInfoVO(_loc1_,_loc2_.x,_loc2_.y,1,1,2,null,true);
            _lastPetUservo.onStart();
            _lastPetUservo.skillCD = {};
            _pet1UserVos.push(_lastPetUservo);
            _lastPetUservo.petPk_suckBlood_backLash_damageRatio = CommonConfig.petPk_suckBlood_backLash_damageRatio;
         }
      }
      
      private function create2Pet() : void
      {
         if(_p2.length <= 0)
         {
            return;
         }
         var _loc2_:Point = _p2Pos.shift();
         var _loc1_:PetInfoVo = _p2.shift();
         if(_loc1_)
         {
            _loc1_.isDie = false;
            createPetByPetInfoVO(_loc1_,_loc2_.x,_loc2_.y,2,1,2,null);
            _lastPetUservo.onStart();
            _lastPetUservo.skillCD = {};
            _pet2UserVos.push(_lastPetUservo);
            _lastPetUservo.petPk_suckBlood_backLash_damageRatio = CommonConfig.petPk_suckBlood_backLash_damageRatio;
         }
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 37 || param1.keyCode == 65)
         {
            _viewPoint.x -= 10;
            if(_viewPoint.x < 470)
            {
               _viewPoint.x = 470;
            }
            _camera.update(_viewPoint);
         }
         else if(param1.keyCode == 39 || param1.keyCode == 68)
         {
            _viewPoint.x += 10;
            if(_viewPoint.x > 730)
            {
               _viewPoint.x = 730;
            }
            _camera.update(_viewPoint);
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != 37)
         {
            if(param1.keyCode == 39)
            {
            }
         }
      }
      
      private function startRun() : void
      {
         var _loc3_:int = 0;
         var _loc1_:AITree = null;
         if(isDeleted)
         {
            return;
         }
         GameFrame.getCurrentFrame().resume();
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.removeMask();
         _loc3_ = 0;
         while(_loc3_ < _pkPlayer2.length)
         {
            _loc1_ = BehaviorManager.getIns().createAIByAIid(_pkPlayer2[_loc3_].userVo.configVo.aiId,_pkPlayer2[_loc3_]);
            _loc3_++;
         }
         _ready = true;
      }
      
      override protected function updateUservo(param1:Number) : void
      {
         var _loc2_:UserVO = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Vector.<ICollide> = undefined;
         var _loc4_:Vector.<ICollide> = undefined;
         _loc8_ = 0;
         var _loc5_:int = 0;
         if(isDeleted)
         {
            return;
         }
         if(!_ready)
         {
            return;
         }
         _p1Die = _p2Die = 0;
         _loc8_ = 0;
         while(_loc8_ < _pet1UserVos.length)
         {
            _pet1UserVos[_loc8_].advanceTime(param1);
            _loc2_ = _pet1UserVos[_loc8_];
            if(_loc2_.isDie)
            {
               _p1Die = _p1Die + 1;
            }
            _loc8_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _pet2UserVos.length)
         {
            _pet2UserVos[_loc6_].advanceTime(param1);
            _loc2_ = _pet2UserVos[_loc6_];
            if(_loc2_.isDie)
            {
               _p2Die = _p2Die + 1;
            }
            _loc6_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _petmcs.length)
         {
            updatePet(_petmcs[_loc7_]);
            _loc7_++;
         }
         if(!_send)
         {
            if(_p1Die >= _pet1UserVos.length)
            {
               if(!this._test1000)
               {
                  _send = true;
                  ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
               }
               else
               {
                  win1 = win1 + 1;
                  this.replay();
               }
            }
            else if(_p2Die >= _pet2UserVos.length)
            {
               if(!this._test1000)
               {
                  _send = true;
                  ApplicationFacade.getInstance().sendNotification("cmdStageClear");
               }
               else
               {
                  win2 = win2 + 1;
                  this.replay();
               }
            }
         }
         else if(_test1000)
         {
            _loc3_ = BattleModelManager.getIns().getCamp1();
            _loc4_ = BattleModelManager.getIns().getCamp2();
            _loc8_ = 0;
            while(_loc8_ < _loc3_.length)
            {
               PlayerEntity(_loc3_[_loc8_]).goToDie();
               _loc8_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               PlayerEntity(_loc4_[_loc5_]).goToDie();
               _loc5_++;
            }
         }
      }
      
      private function replay() : void
      {
         _send = true;
         _debugWin.title = win1 + ":" + win2;
         setTimeout(this.createPlayer2,3000);
      }
      
      private function createPlayer2() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         BattleModelManager.getIns().removeFromCamp(1);
         BattleModelManager.getIns().removeFromCamp(2);
         _send = false;
         _p1Pos = [new Point(300,450),new Point(200,450),new Point(100,450)];
         _p2Pos = [new Point(1080,450),new Point(980,450),new Point(880,450)];
         this._pet1UserVos.length = 0;
         this._pet2UserVos.length = 0;
         this.createPlayer();
         _loc2_ = 0;
         while(_loc2_ < _pet1UserVos.length)
         {
            _petMc1 = _petmcs[_loc2_];
            _petMc1.userVo = _pet1UserVos[_loc2_];
            _loc2_++;
         }
         _loc1_ = 0;
         while(_loc1_ < _pet2UserVos.length)
         {
            _petMc2 = _petmcs[_loc1_ + 3];
            _petMc2.userVo = _pet2UserVos[_loc1_];
            _loc1_++;
         }
      }
      
      override protected function createEdgeWall2() : Body
      {
         return null;
      }
      
      override protected function createEdgeWall1() : Body
      {
         return null;
      }
      
      public function updatePet(param1:MovieClip) : void
      {
         var _loc3_:PetUserVO = param1.userVo;
         param1.visible = true;
         param1.txt_lev.text = _loc3_.level.toString();
         if(_loc3_.isDie)
         {
            _loc3_.hp = 0;
         }
         param1.txt_hp.text = Math.round(_loc3_.hp) + "/" + Math.round(_loc3_.hpMax);
         updatePer(param1.mcHp,_loc3_.hp / _loc3_.hpMax);
         param1.txt_exp.text = _loc3_.experience + "/" + PetModelManager.getIns().getPetExpById(_loc3_.level).upgradeEXP;
         updatePer(param1.mcExp,_loc3_.experience / PetModelManager.getIns().getPetExpById(_loc3_.level).upgradeEXP);
         var _loc4_:ManConfigVO = _loc3_.configVo;
         var _loc2_:int = _loc4_.resourcesId;
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         if(_loc5_)
         {
            param1.head.gotoAndStop(_loc5_.frame);
         }
      }
      
      private function updatePer(param1:MovieClip, param2:Number) : void
      {
         param1.mcMask.scaleX = param2;
      }
      
      override public function destroy() : void
      {
         this._pet1UserVos.length = 0;
         this._pet2UserVos.length = 0;
         super.destroy();
      }
      
      override public function clearSlowEff() : void
      {
         super.clearSlowEff();
         ApplicationFacade.getInstance().sendNotification("enterGateway",{
            "battleId":0,
            "down":0,
            "objvo":{}
         });
      }
      
      private function createPetTowerSpeedUp() : void
      {
         var _loc9_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc5_:int = VipModelManager.getIns().vipVo.id;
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
   }
}

