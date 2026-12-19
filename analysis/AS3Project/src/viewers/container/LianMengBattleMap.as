package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.TimeUtil;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.EveryWeekManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.LeagueBossVO;
   import models.vo.RequestVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.layers.TopLayer;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.uis.PKBossOverViewerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class LianMengBattleMap extends BattleMap
   {
      
      private var _remainOpenTime:int = 10;
      
      private var _monsterTrigger:CreateMonsterTrigger;
      
      private var _timeTip:MovieClip;
      
      private var _rankItems:Array = [];
      
      private var _bossStartHp:Number;
      
      private var _bossId:int;
      
      private var _boss:UserVO;
      
      private var _rankMc:MovieClip;
      
      private var _showMan:Boolean = true;
      
      private var secondTime:Number = 0;
      
      private var addOtherPlayerTime:Number = 0;
      
      public function LianMengBattleMap()
      {
         super();
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         this.secondTime += param1;
         this.addOtherPlayerTime += param1;
         var _loc2_:Number = 5000;
         if(_boss)
         {
            if(_boss.hp / _boss.hpMax <= 0.1)
            {
               _loc2_ = 1000;
            }
         }
         if(this.secondTime >= _loc2_)
         {
            this.secondTime -= _loc2_;
            this.checkOpenTime();
            ApplicationFacade.getInstance().sendNotification("CMD_PK_BOSS_DAMAGE");
         }
         if(this.addOtherPlayerTime >= 3000)
         {
            this.addOtherPlayerTime -= 3000;
            this.createOtherAtInit();
         }
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         _monsterTrigger = BattleModelManager.getIns().screenMonsterTrigger[1][0];
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("ui4001"),"swf",onAssok);
         this.bossOpen();
         this.Rank(null);
         if(LeagueBossVO.getIns().onFinishLeagueBossCopy)
         {
            this.End(LeagueBossVO.getIns().onFinishLeagueBossCopy);
         }
         if(_gameFrame)
         {
            _gameFrame.canSpeed = false;
         }
      }
      
      private function onAssok(... rest) : void
      {
         var _loc9_:int = 0;
         var _loc8_:MovieClip = null;
         var _loc3_:TextField = null;
         var _loc7_:TextFormat = null;
         var _loc2_:GlowFilter = null;
         var _loc4_:AssetItem = rest[0];
         var _loc6_:Class = _loc4_.loaderInfo.applicationDomain.getDefinition("ass_time_jf_tip") as Class;
         _timeTip = new _loc6_();
         _timeTip.y = 10;
         _timeTip.x = 940 / 2;
         tipsprite.addChild(_timeTip);
         _timeTip.x = 940 / 2;
         _timeTip.y = 0;
         _timeTip.mc_dis["m1"].gotoAndStop(1);
         _timeTip.mc_dis["m2"].gotoAndStop(7);
         _timeTip.mc_stats.gotoAndStop(1);
         _timeTip.btn_hide.addEventListener("click",onHideMan);
         _timeTip.btn_show.addEventListener("click",onShowMan);
         _timeTip.btn_hide.visible = true;
         _timeTip.btn_show.visible = false;
         this.onHideMan(null);
         _loc6_ = _loc4_.loaderInfo.applicationDomain.getDefinition("rank") as Class;
         _rankMc = new _loc6_();
         tipsprite.addChild(_rankMc);
         _rankMc.mc.mouseEnabled = _rankMc.mc.mouseChildren = false;
         _rankMc.x = 940 - _rankMc.width;
         _rankMc.y = 590 / 2 - _rankMc.height / 2 + 40;
         var _loc5_:Array = [16777113,13395711,3381759,16777215,16777215,16777215,16777215,16777215,16777215,16777215];
         _loc9_ = 0;
         while(_loc9_ < 10)
         {
            _loc6_ = _loc4_.loaderInfo.applicationDomain.getDefinition("rankitem") as Class;
            _loc8_ = new _loc6_();
            _rankMc.mc.addChild(_loc8_);
            _loc8_.x = 0;
            _loc8_.y = 43 + _loc9_ * 20;
            _rankItems.push(_loc8_);
            _loc3_ = new TextField();
            _loc3_.cacheAsBitmap = true;
            _loc3_.selectable = false;
            _loc3_.mouseEnabled = false;
            _loc3_.width = 86;
            _loc3_.embedFonts = true;
            _loc7_ = new TextFormat();
            _loc7_.font = "FZCuYuan-M03S";
            _loc7_.size = 14;
            _loc7_.color = _loc5_[_loc9_];
            _loc3_.defaultTextFormat = _loc7_;
            _loc2_ = new GlowFilter(0,1,3,3,4);
            _loc3_.filters = [_loc2_];
            _loc8_.addChild(_loc3_);
            _loc8_.t = _loc3_;
            _loc3_.x = 8;
            _loc3_ = new TextField();
            _loc3_.cacheAsBitmap = true;
            _loc3_.selectable = false;
            _loc3_.mouseEnabled = false;
            _loc3_.autoSize = "left";
            _loc3_.embedFonts = true;
            _loc3_.defaultTextFormat = _loc7_;
            _loc3_.filters = [_loc2_];
            _loc8_.addChild(_loc3_);
            _loc3_.x = 94;
            _loc8_.t2 = _loc3_;
            _loc9_++;
         }
         _rankMc.btn_in.addEventListener("click",onRankIn);
         _rankMc.btn_out.addEventListener("click",onRankout);
         _rankMc.btn_out.visible = false;
         checkOpenTime();
         if(!_monsterTrigger)
         {
            if(_timeTip)
            {
               _timeTip.mc_stats.gotoAndStop(2);
            }
         }
         this.Rank(null);
      }
      
      private function onRankIn(param1:MouseEvent) : void
      {
         _rankMc.mc.visible = false;
         _rankMc.btn_out.visible = !_rankMc.btn_out.visible;
         _rankMc.btn_in.visible = !_rankMc.btn_in.visible;
      }
      
      private function onRankout(param1:MouseEvent) : void
      {
         _rankMc.mc.visible = true;
         _rankMc.btn_out.visible = !_rankMc.btn_out.visible;
         _rankMc.btn_in.visible = !_rankMc.btn_in.visible;
      }
      
      private function onShowMan(param1:MouseEvent) : void
      {
         _showMan = true;
         _timeTip.btn_hide.visible = !_timeTip.btn_hide.visible;
         _timeTip.btn_show.visible = !_timeTip.btn_show.visible;
         createOtherAtInit();
      }
      
      private function onHideMan(param1:MouseEvent) : void
      {
         _timeTip.btn_hide.visible = !_timeTip.btn_hide.visible;
         _timeTip.btn_show.visible = !_timeTip.btn_show.visible;
         _showMan = false;
         removePlayerInBattle(null);
      }
      
      private function checkOpenTime() : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(BattleModelManager.getIns().pkLegBossVO)
         {
            _remainOpenTime = BattleModelManager.getIns().pkLegBossVO.bossOpenTime;
         }
         if(_remainOpenTime <= 0)
         {
            _remainOpenTime = BattleModelManager.getIns().pkLegBossVO.countdownTime;
         }
         if(isNaN(_remainOpenTime))
         {
            _remainOpenTime = 900000;
         }
         if(_remainOpenTime <= 0)
         {
            _remainOpenTime = 0;
         }
         var _loc1_:String = TimeUtil.FormSecondToTime(_remainOpenTime / 1000,"");
         if(_timeTip)
         {
            _loc2_ = _loc1_.split("");
            _loc3_ = 0;
            while(_loc3_ < 4)
            {
               _timeTip.mc_dis["m" + _loc3_].gotoAndStop(1);
               _loc3_++;
            }
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _timeTip.mc_dis["m" + _loc4_].gotoAndStop(int(_loc2_[_loc4_]) + 1);
               _loc4_++;
            }
         }
      }
      
      override protected function createPlayer() : void
      {
         var _loc7_:int = 0;
         var _loc5_:UserVO = null;
         var _loc1_:UserVO = null;
         var _loc2_:int = 1;
         var _loc6_:Array = [];
         var _loc3_:int = 1;
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().pMode;
         }
         if(_loc3_ == 1)
         {
            _loc6_ = [UserModelManager.getIns().playerUserVo1];
         }
         else if(_loc3_ == 2)
         {
            if(UserModelManager.getIns().playerUserVo1.isPKBoss)
            {
               _loc6_ = [UserModelManager.getIns().playerUserVo1];
            }
            else if(UserModelManager.getIns().playerUserVo2.isPKBoss)
            {
               _loc6_ = [UserModelManager.getIns().playerUserVo2];
            }
         }
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc7_];
            _loc5_.entitieId = UserVO.EID;
            if(_loc5_.children)
            {
               _loc5_.children.entitieId = _loc5_.entitieId;
            }
            _loc1_ = _loc5_.getCurrentUVO();
            _loc1_.magicWeapon = _loc5_.magicWeapon;
            _loc1_.currentPet = _loc5_.currentPet;
            _loc1_.x = _levInfo.birthPoint.x;
            _loc1_.y = _levInfo.birthPoint.y;
            _loc5_.x = _loc1_.x;
            _loc5_.y = _loc1_.y;
            createPlayer1(_loc1_,_loc7_ + 1,false);
            _loc7_++;
         }
         var _loc4_:int = 2001;
         createOtherAtInit();
      }
      
      override public function setPetOnOff(param1:UserVO) : void
      {
      }
      
      override public function addNewPet(param1:UserVO) : void
      {
      }
      
      override public function createMagicWeapon(param1:UserVO, param2:Boolean) : void
      {
      }
      
      override public function createMagicWeapon2(param1:UserVO, param2:Boolean) : void
      {
      }
      
      private function createOtherAtInit() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:Vector.<Object> = new Vector.<Object>();
         if(BattleModelManager.getIns().pkLegBossVO)
         {
            _loc2_ = BattleModelManager.getIns().pkLegBossVO.userList.slice(0,9);
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(_loc1_.uid != UserModelManager.getIns().playerUserVo1.userId)
            {
               addPlayerInBattle(_loc1_);
            }
            _loc3_++;
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:String = UserModelManager.getIns().playerUserVo1.userId + "_" + UserModelManager.getIns().playerUserVo1.charID;
         ManResourceManager.getIns().destroy();
         super.destroy();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc8_:* = undefined;
         if(param1.configVo.id == BattleModelManager.getIns().pkLegBossVO.id)
         {
            param1.isPKBoss = true;
            _boss = param1;
            _loc8_ = LeagueBossVO.getIns();
            _boss.hpMax = LeagueBossVO.getIns().bossHpMax;
            _boss.protectedData.build(_boss.cloneToObject());
            _boss.setHP(LeagueBossVO.getIns().bossHp);
            LeagueBossVO.getIns().setBoss(_boss);
            ApplicationFacade.getInstance().sendNotification("NF_PLAYER_HP_CHANGE",{
               "userVo":_boss,
               "value":1
            });
         }
         return super.createMonster(param1,param2,param3,param4,param5);
      }
      
      override public function Start() : void
      {
         super.Start();
      }
      
      private function bossOpen() : void
      {
         if(_monsterTrigger && BattleModelManager.getIns().pkLegBossVO.bossOpenTime <= 0)
         {
            _monsterTrigger.monsterBirths[0].tile.monsterId = BattleModelManager.getIns().pkLegBossVO.id;
            ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",_monsterTrigger);
            _monsterTrigger.destory();
            _monsterTrigger = null;
            if(_timeTip)
            {
               _timeTip.mc_stats.gotoAndStop(2);
            }
         }
      }
      
      override public function End(param1:Object) : void
      {
         var _loc7_:MovieClip = null;
         var _loc3_:Class = null;
         var _loc6_:Boolean = false;
         var _loc8_:String = null;
         super.End(param1);
         pause();
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().pause();
         }
         BattleModelManager.getIns().pkLegBossVO.bossOpenTime = -1;
         BattleModelManager.getIns().pkLegBossVO.countdownTime = 0;
         checkOpenTime();
         if(param1.success)
         {
            _loc6_ = true;
            _loc3_ = AssetManager.getIns().getClass("ui4001","mc_tzcg");
         }
         else
         {
            _loc3_ = AssetManager.getIns().getClass("ui4001","mc_tzsb");
         }
         _loc7_ = new _loc3_();
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         var _loc5_:TopLayer = _loc2_.getViewComponent() as TopLayer;
         _loc5_.addChild(_loc7_);
         ApplicationFacade.getInstance().removeMediator("PKBossOverViewerMediator");
         ApplicationFacade.getInstance().registerMediator(new PKBossOverViewerMediator(_loc7_,_loc6_,param1));
         var _loc4_:String = param1.finallyKillName || "";
         if(_loc4_ != "")
         {
            _loc8_ = getBossName();
            _loc4_ = "战神再世，" + _loc4_ + " 成功给予 " + _loc8_ + " 最后一击";
            CreateComponent.createAutoWarnBar(_loc4_);
         }
      }
      
      private function getBossName() : String
      {
         var _loc1_:RoleConfigVO = null;
         if(_boss)
         {
            return _boss.configVo.name;
         }
         if(!_boss && BattleModelManager.getIns().pkLegBossVO.id > 0)
         {
            _loc1_ = ManModelManager.getIns().getManById(BattleModelManager.getIns().pkLegBossVO.id,"monster");
            if(_loc1_)
            {
               return _loc1_.name;
            }
         }
         return null;
      }
      
      override public function Rank(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:LeagueBossVO = null;
         super.Rank(param1);
         if(_timeTip)
         {
            _timeTip.txt_total.text = BattleModelManager.getIns().pkLegBossVO.userNum + "人参战";
         }
         if(_rankMc)
         {
            _loc4_ = 0;
            _loc2_ = BattleModelManager.getIns().pkLegBossVO.rank || [];
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               if(_boss)
               {
                  _loc4_ = _loc2_[_loc5_].hit / _boss.hpMax * 100;
               }
               _rankItems[_loc5_].t.text = _loc5_ + 1 + "." + _loc2_[_loc5_].username;
               _rankItems[_loc5_].t2.text = "伤害" + _loc2_[_loc5_].hit + "(" + _loc4_ + "%)";
               _loc5_++;
            }
            _loc3_ = LeagueBossVO.getIns();
            _loc4_ = _loc3_.playerCurrentDamage / _loc3_.bossHpMax * 100;
            _rankMc.mc.t_me.text = "你对BOSS造成" + _loc3_.playerCurrentDamage + "(" + _loc4_ + "%)的伤害";
         }
      }
      
      override protected function updateUservo(param1:Number) : void
      {
         for each(var _loc2_:RoleEntity in _playerVec)
         {
            if(_loc2_ && _loc2_.userVo)
            {
               _loc2_.userVo.getRootUservo().advanceTime(param1);
            }
         }
      }
      
      override public function addPlayerInBattle(param1:Object) : void
      {
         var _loc3_:RoleEntity = null;
         var _loc5_:int = 0;
         super.addPlayerInBattle(param1);
         if(_playerVec.length >= 10 || _showMan == false)
         {
            return;
         }
         param1.p1;
         var _loc2_:Number = Number(param1.uid);
         _loc5_ = _playerVec.length - 1;
         while(_loc5_ >= 0)
         {
            _loc3_ = _playerVec[_loc5_];
            if(_loc3_.userVo.userId == _loc2_)
            {
               return;
            }
            _loc5_--;
         }
         var _loc4_:UserVO = LeagueBossVO.buildUvo(param1);
         addPlayer(_loc4_);
      }
      
      override public function removePlayerInBattle(param1:Object) : void
      {
         var _loc3_:RoleEntity = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super.removePlayerInBattle(param1);
         if(param1 == null)
         {
            _loc4_ = _playerVec.length - 1;
            while(_loc4_ >= 0)
            {
               _loc3_ = _playerVec[_loc4_];
               if(_loc3_.userVo.userId != _player1.userVo.userId)
               {
                  if(_loc3_.magicWeaponEntity)
                  {
                     BattleModelManager.getIns().removeEntityByUid(_loc3_.magicWeaponEntity.Id,true);
                  }
                  if(_loc3_.magicWeaponEntity2)
                  {
                     BattleModelManager.getIns().removeEntityByUid(_loc3_.magicWeaponEntity2.Id,true);
                  }
                  BattleModelManager.getIns().removeEntityByUid(_loc3_.Id,true);
                  _playerVec.splice(_loc4_,1);
               }
               _loc4_--;
            }
            return;
         }
         var _loc2_:Number = Number(param1);
         _loc5_ = _playerVec.length - 1;
         while(_loc5_ >= 0)
         {
            _loc3_ = _playerVec[_loc5_];
            if(_loc3_.userVo.userId == _loc2_)
            {
               if(_loc3_.magicWeaponEntity)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc3_.magicWeaponEntity.Id,true);
               }
               if(_loc3_.magicWeaponEntity2)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc3_.magicWeaponEntity2.Id,true);
               }
               BattleModelManager.getIns().removeEntityByUid(_loc3_.Id,true);
               _playerVec.splice(_loc5_,1);
            }
            _loc5_--;
         }
      }
      
      override protected function OnChangeProfessionAfter(param1:PlayerEntity) : void
      {
         super.OnChangeProfessionAfter(param1);
         var _loc2_:UserVO = param1.userVo;
      }
      
      override public function ChangeProfession(param1:PlayerEntity) : void
      {
         var _loc2_:RoleEntity = null;
         var _loc3_:int = 0;
         super.ChangeProfession(param1);
         _loc3_ = _playerVec.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _playerVec[_loc3_];
            if(_loc2_ == param1)
            {
               BattleModelManager.getIns().removeEntityByUid(_loc2_.Id,true);
               _playerVec.splice(_loc3_,1);
            }
            _loc3_--;
         }
      }
      
      override public function createPlayer1(param1:UserVO, param2:int, param3:Boolean) : void
      {
         var _loc4_:RoleEntity = null;
         var _loc5_:int = 0;
         if(param2 > 1)
         {
            param2 = 1;
         }
         if(this._playerVec && this._playerVec.length > 0)
         {
            _loc5_ = _playerVec.length - 1;
            while(_loc5_ >= 0)
            {
               _loc4_ = _playerVec[_loc5_];
               if(_loc4_ && _loc4_.isDie)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc4_.Id,true);
                  _playerVec.splice(_loc5_,1);
               }
               _loc5_--;
            }
         }
         super.createPlayer1(param1,param2,param3);
         _playerVec.push(_player1);
         if(EveryWeekManager.getIns().applyForBossIndex == LeagueBossVO.getIns().bossIndex)
         {
            BuffModelManager.getIns().createBuff(LeagueBossVO.getIns().buffIds,[],1,_player1.userVo);
         }
      }
      
      override public function onIKickUnion() : void
      {
         var _loc2_:String = null;
         super.onIKickUnion();
         var _loc1_:ApplicationFacade = ApplicationFacade.getInstance();
         _loc1_.removeMediator("ResurrectionInLegBossMediator");
         _loc2_ = "scene.leagueBossNewHandler.exitLeagueBoss";
         var _loc3_:RequestVO = new RequestVO(_loc2_,null);
         _loc1_.sendNotification("cmdRequestServer",_loc3_);
         _loc1_.sendNotification("cmdGoToTown");
      }
   }
}

