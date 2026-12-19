package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.events.MyEvent;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.VipModelManager;
   import models.vo.ManConfigVO;
   import models.vo.MonsterConfigVO;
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
   import viewers.entitys.man.RoleEntity;
   
   public class PetTrainBattleMap extends BattleMap
   {
      
      private var _pk_readygo_tip:AnimationMovieclip;
      
      private var _pkPlayer2:Vector.<RoleEntity> = new Vector.<RoleEntity>();
      
      private var _petMc1:MovieClip;
      
      private var _petMc2:MovieClip;
      
      private var _p1Pos:Array = [new Point(300,450),new Point(200,450),new Point(100,450)];
      
      private var _p2Pos:Array = [new Point(880,450),new Point(980,450),new Point(1080,450)];
      
      private var _petUserVos:Vector.<UserVO> = new Vector.<UserVO>();
      
      private var _p1Die:int = 0;
      
      private var _p2Die:int = 0;
      
      private var _petmcs:Array = [];
      
      private var _send:Boolean;
      
      private var _viewPoint:Point = new Point(600,0);
      
      private var _speeduptxt:MovieClip;
      
      public function PetTrainBattleMap()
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
            while(_loc5_ < 3)
            {
               _petMc1 = new _loc1_();
               _petMc1.userVo = _petUserVos[_loc5_];
               tipsprite.addChild(_petMc1);
               _petMc1.y = _loc2_ + _loc5_ * (_petMc1.height + 10);
               reMask(_petMc1.mcHp);
               reMask(_petMc1.mcExp);
               _petmcs.push(_petMc1);
               _loc5_++;
            }
            _loc1_ = _ass.getClass("mission","petInfo2");
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _petMc2 = new _loc1_();
               _petMc2.userVo = _petUserVos[_loc4_ + 3];
               _petMc2.x = 940 - _petMc2.width;
               tipsprite.addChild(_petMc2);
               _petMc2.y = _loc2_ + _loc4_ * (_petMc2.height + 10);
               reMask(_petMc2.mcHp);
               reMask(_petMc2.mcExp);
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
         create1Pet();
         create1Pet();
         create1Pet();
         create2Pet();
         create2Pet();
         create2Pet();
      }
      
      private function create1Pet() : void
      {
         var _loc2_:Point = _p1Pos.shift();
         var _loc1_:PetInfoVo = BattleModelManager.getIns().petTrain1.shift();
         if(_loc1_)
         {
            createPetByPetInfoVO(_loc1_,_loc2_.x,_loc2_.y,1,1,2,null,true);
            _petUserVos.push(_lastPetUservo);
         }
      }
      
      private function create2Pet() : void
      {
         var _loc2_:Point = _p2Pos.shift();
         var _loc3_:int = BattleModelManager.getIns().petTrain2.shift();
         var _loc4_:MonsterConfigVO = ManModelManager.getIns().getManById(_loc3_,"monster") as MonsterConfigVO;
         _loc4_.clone();
         var _loc1_:UserVO = UserVO.buildFrom(_loc4_);
         _loc1_.type = _loc4_.getType();
         _loc1_.charID = _loc4_.id;
         _loc1_.configVo = _loc4_;
         _loc1_.campId = 2;
         _petUserVos.push(_loc1_);
         var _loc5_:Vector2D = new Vector2D(_loc2_.x,_loc2_.y);
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc1_,
            "pos":_loc5_,
            "birthId":1,
            "parent":null,
            "scaleX":-1
         });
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
         if(isDeleted)
         {
            return;
         }
         GameFrame.getCurrentFrame().resume();
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.viewer.removeMask();
      }
      
      override protected function updateUservo(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         if(isDeleted)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _petUserVos.length)
         {
            _petUserVos[_loc4_].advanceTime(param1);
            updatePet(_petmcs[_loc4_]);
            _loc4_++;
         }
         _p1Die = _p2Die = 0;
         _loc3_ = 0;
         while(_loc3_ < _petUserVos.length)
         {
            if(_petUserVos[_loc3_].isDie)
            {
               _loc2_ = _petUserVos[_loc3_];
               if(_loc2_.campId == 1)
               {
                  _p1Die = _p1Die + 1;
               }
               else if(_loc2_.campId == 2)
               {
                  _p2Die = _p2Die + 1;
               }
            }
            _loc3_++;
         }
         if(!_send)
         {
            if(_p1Die >= 3)
            {
               _send = true;
               ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
            }
            else if(_p2Die >= 3)
            {
               _send = true;
               ApplicationFacade.getInstance().sendNotification("cmdStageClear");
            }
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
         var _loc2_:int = 0;
         var _loc4_:ManConfigVO = null;
         var _loc3_:UserVO = param1.userVo;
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
         if(_loc3_ is PetUserVO)
         {
            _loc4_ = _loc3_.configVo;
            _loc2_ = _loc4_.resourcesId;
         }
         else
         {
            _loc2_ = ManModelManager.getIns().getPetConfigById(MonsterConfigVO(_loc3_.configVo).petId).resourcesId;
         }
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
         this._petUserVos.length = 0;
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

