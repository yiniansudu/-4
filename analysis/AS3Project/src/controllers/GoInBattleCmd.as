package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.net.BundleLoader;
   import flash.system.System;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.DragonResourceManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ModuleManager;
   import models.managers.MusicManager;
   import models.managers.NewGuidManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.managers.SoulStoneManager;
   import models.managers.UserModelManager;
   import models.vo.DungeonItemVO;
   import models.vo.HorseConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.NpcConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseInfoVo;
   import modules.task.model.TaskModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.PreloadMediator;
   import viewers.container.BattleMap;
   
   public class GoInBattleCmd extends SimpleCommand
   {
      
      public static var OLD_MAN_RESOURCE:Array = [];
      
      private var _mans:Array;
      
      private var _lastTime:Number;
      
      private var levo:LevelConfigVO;
      
      private var szurl:Array;
      
      private var _mans2:Array;
      
      private var _newarr:Array;
      
      private var url12s:Array;
      
      private var _dungeonItemRvos:Array = [];
      
      private var notification:INotification;
      
      private var aniPath:Array;
      
      private var _fashions:Array = [];
      
      private var _battleDragonUrls:Array = [];
      
      private var _lastDragonWait:String;
      
      public function GoInBattleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = ".tmx";
         _loc2_ = ".dat";
         levo = BattleModelManager.getIns().levelInfo;
         var _loc3_:String = AssetsURL.getMapURL(levo.mapURL + _loc2_);
         this.notification = param1;
         if(levo.id == 1047)
         {
            this.aniPath = [];
            SimpleTextLog.getIns().log("GoInBattleCmd 1047 skip redundant map DAT preread");
            setTimeout(execute2,1,this.notification);
            return;
         }
         var _loc4_:BundleLoader = new BundleLoader();
         _loc4_.add(_loc3_,"bytes");
         AssetManager.getIns().loadAsset(_loc3_,"bytes",onmapComplete);
      }
      
      private function onmapComplete(... rest) : void
      {
         var _loc5_:Object = null;
         var _loc4_:String = null;
         var _loc3_:AssetItem = rest[0];
         var _loc2_:String = _loc3_.data;
         var _loc6_:RegExp = /name=\"aniPath\" value=\"(.*)\"/g;
         this.aniPath = [];
         if(_loc6_.test(_loc2_))
         {
            _loc5_ = _loc6_.exec(_loc2_);
            while(_loc5_)
            {
               _loc4_ = AssetsURL.getMapURL(_loc5_[1]).split(",")[0];
               if(this.aniPath.indexOf(_loc4_) == -1)
               {
                  this.aniPath.push(_loc4_);
               }
               _loc5_ = _loc6_.exec(_loc2_);
            }
         }
         execute2(this.notification);
      }
      
      public function execute2(param1:INotification) : void
      {
         var _loc17_:Array = null;
         var _loc42_:int = 0;
         var _loc40_:int = 0;
         _loc17_ = null;
         _loc42_ = 0;
         _loc40_ = 0;
         var _loc6_:Date = null;
         var _loc16_:int = 0;
         var _loc37_:int = 0;
         var _loc12_:Boolean = false;
         var _loc29_:* = false;
         var _loc39_:int = 0;
         var _loc18_:String = null;
         _loc37_ = 0;
         var _loc2_:HorseInfoVo = null;
         var _loc13_:* = undefined;
         var _loc26_:int = 0;
         var _loc46_:int = 0;
         var _loc30_:UserVO = null;
         var _loc44_:int = 0;
         _loc44_ = 0;
         _loc44_ = 0;
         _loc44_ = 0;
         _loc44_ = 0;
         var _loc4_:* = false;
         var _loc3_:Array = null;
         var _loc15_:int = 0;
         var _loc24_:int = 0;
         var _loc10_:int = 0;
         var _loc20_:ResourceVO = null;
         var _loc8_:Object = null;
         var _loc23_:int = 0;
         var _loc11_:DungeonItemVO = null;
         var _loc28_:ResourceVO = null;
         var _loc41_:String = null;
         var _loc38_:int = 0;
         var _loc19_:DungeonItemVO = null;
         var _loc7_:ResourceVO = null;
         var _loc45_:String = null;
         _loc45_ = null;
         _loc8_ = null;
         NewGuidManager.getIns().remove(1);
         GameData.isShowPlayer = 1;
         GoToTownCmd.gotoMenu = false;
         if(OLD_MAN_RESOURCE.length > 1)
         {
            _loc17_ = OLD_MAN_RESOURCE[0].mids;
            _loc42_ = 0;
            while(_loc42_ < _loc17_.length)
            {
               ManResourceManager.getIns().disposeMonster(_loc17_[_loc42_]);
               _loc42_++;
            }
            OLD_MAN_RESOURCE.shift();
         }
         _lastTime = getTimer();
         SimpleTextLog.getIns().log2("GoInBattleCmd",getTimer());
         PreloadMediator(facade.retrieveMediator("PreloadMediator")).show();
         BuffModelManager.getIns().clearAllBuff();
         SoulStoneManager.getIns().clear();
         levo = BattleModelManager.getIns().levelInfo;
         ++levo.dailyCount;
         if(levo.isPantao() || levo.isPantao2())
         {
            --levo.dailyCount;
         }
         levo.fu = 0;
         levo.fu2 = 0;
         levo.fu3 = 0;
         levo.reset();
         if(levo.isQC() || BattleModelManager.getIns().isTeam)
         {
            BattleModelManager.getIns().isOnLine = true;
         }
         else
         {
            BattleModelManager.getIns().isOnLine = false;
         }
         if(levo.isdiYu() || levo.isShouWeiXumi() || BattleModelManager.getIns().isOnLine)
         {
            _loc40_ = 0;
            while(_loc40_ < OLD_MAN_RESOURCE.length)
            {
               _loc17_ = OLD_MAN_RESOURCE[_loc40_].mids;
               _loc42_ = 0;
               while(_loc42_ < _loc17_.length)
               {
                  ManResourceManager.getIns().disposeMonster(_loc17_[_loc42_]);
                  _loc42_++;
               }
               _loc40_++;
            }
            OLD_MAN_RESOURCE = [];
         }
         var _loc25_:Boolean = false;
         _loc40_ = 0;
         while(_loc40_ < OLD_MAN_RESOURCE.length)
         {
            if(OLD_MAN_RESOURCE[_loc40_].id == levo.id)
            {
               _loc25_ = true;
               break;
            }
            _loc40_++;
         }
         if(_loc25_ == false)
         {
            _newarr = [];
            OLD_MAN_RESOURCE.push({
               "id":levo.id,
               "mids":_newarr
            });
         }
         BattleModelManager.CurrentFrame = 0;
         var _loc33_:String = ".tmx";
         _loc33_ = ".dat";
         var _loc22_:String = AssetsURL.getMapURL(levo.mapURL + _loc33_);
         var _loc21_:String = AssetsURL.getMapURL(levo.mapURL + ".swf");
         SimpleTextLog.getIns().log2("mapUrltmx=",_loc22_);
         if(levo.id == 1004)
         {
            _loc6_ = new Date();
            _loc6_.time = UserModelManager.getIns().serverTime;
            _loc16_ = _loc6_.hours % 2;
            if(_loc16_ == 1)
            {
               _loc21_ = AssetsURL.getMapURL(levo.mapURL + "_night.swf");
               levo.night = true;
            }
            else
            {
               levo.night = false;
            }
         }
         var _loc9_:BundleLoader = new BundleLoader();
         _loc9_.add(_loc22_,"bytes");
         _loc9_.add(_loc21_,"swf");
         _loc37_ = 0;
         while(_loc37_ < this.aniPath.length)
         {
            _loc9_.add(this.aniPath[_loc37_] + "_skeleton.json","bytes");
            _loc9_.add(this.aniPath[_loc37_] + "_texture.json","bytes");
            _loc9_.add(this.aniPath[_loc37_] + "_texture.png","pic");
            _loc37_++;
         }
         _loc21_ = ResourceManager.getIns().getAssetURLByName("mission");
         _loc9_.add(_loc21_,"swf");
         LocalHold.showMsg("加载test1");
         var _loc43_:Array = levo.manhua;
         if(_loc43_ && _loc43_.length > 0)
         {
            LocalHold.showMsg("加载test2");
            _loc12_ = TaskModelManager.getIns().getTaskHasPass1(_loc43_[0]);
            LocalHold.showMsg("加载test3");
            _loc29_ = BattleModelManager.getCartoonShow(levo.id);
            LocalHold.showMsg("加载test4");
            if(levo.id == 2034 || levo.id == 2054 || levo.id == 2067 || levo.id == 2080)
            {
               _loc29_ = !_loc12_;
            }
            if(_loc29_)
            {
               _loc39_ = 1;
               while(_loc39_ < _loc43_.length)
               {
                  _loc18_ = AssetsURL.getMapCartoonURL(_loc43_[_loc39_]);
                  _loc9_.add(_loc18_,"pic");
                  _loc39_++;
               }
            }
         }
         LocalHold.showMsg("加载test12");
         if(levo.isFU())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("fu");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isLU())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("lu");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isShou())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("shou");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isQianShou())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("qianshou");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isYaoYuan())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("yaoyuanui");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isSeaWar())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("seaWarUI");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isLegBoss())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("ui4001");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isPetPk() || levo.isPetTrain())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("petPkUI");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isCatchSprite())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("lu");
            _loc9_.add(_loc21_,"swf");
         }
         else if(levo.isSummonCL())
         {
            _loc21_ = ResourceManager.getIns().getAssetURLByName("lu");
            _loc9_.add(_loc21_,"swf");
         }
         if(levo.pmode > UserModelManager.getIns().getCurretPlayerInfo().pMode)
         {
            levo.pmode = UserModelManager.getIns().getCurretPlayerInfo().pMode;
         }
         BuffSceneManager.getIns().End();
         var _loc32_:Array = [];
         szurl = [];
         if(levo.isSkyWar())
         {
            _mans = [UserModelManager.getProfessionChaId(UserModelManager.getIns().playerUserVo1.charID,3)];
            _loc32_.push(_mans[_mans.length - 1]);
            if(UserModelManager.getIns().getCurretPlayerInfo() && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _mans.push(UserModelManager.getIns().playerUserVo2.charID + 10);
               _loc32_.push(_mans[_mans.length - 1]);
            }
         }
         else if(levo.isCatchSprite())
         {
            _mans = [UserModelManager.getIns().playerUserVo1.charID + 200];
            if(UserModelManager.getIns().getCurretPlayerInfo() && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _mans.push(UserModelManager.getIns().playerUserVo2.charID + 200);
            }
         }
         else if(levo.isSummonCL())
         {
            _mans = [UserModelManager.getIns().playerUserVo1.charID + 210];
            if(UserModelManager.getIns().getCurretPlayerInfo() && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _mans.push(UserModelManager.getIns().playerUserVo2.charID + 210);
            }
         }
         else if(levo.isPantao())
         {
            _mans = [UserModelManager.getIns().playerUserVo1.charID + 220];
            if(UserModelManager.getIns().getCurretPlayerInfo() && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _mans.push(UserModelManager.getIns().playerUserVo2.charID + 220);
            }
         }
         else
         {
            _mans = [UserModelManager.getIns().playerUserVo1.charID];
            _loc32_.push(_mans[_mans.length - 1]);
            _fashions = _fashions.concat(ManResourceManager.getIns().getEquipURLs(UserModelManager.getIns().playerUserVo1));
            if(UserModelManager.hasOpenProfession(UserModelManager.getIns().playerUserVo1.charID))
            {
               _mans.push(UserModelManager.getIns().playerUserVo1.charID + 5);
               _loc32_.push(_mans[_mans.length - 1]);
            }
            if(UserModelManager.getIns().playerUserVo1.suitSkillId > 0)
            {
               szurl.push(UserModelManager.getIns().playerUserVo1.suitSkillId);
            }
            if(UserModelManager.getIns().getCurretPlayerInfo() && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _mans.push(UserModelManager.getIns().playerUserVo2.charID);
               _loc32_.push(_mans[_mans.length - 1]);
               _fashions = _fashions.concat(ManResourceManager.getIns().getEquipURLs(UserModelManager.getIns().playerUserVo2));
               if(UserModelManager.hasOpenProfession(UserModelManager.getIns().playerUserVo2.charID))
               {
                  _mans.push(UserModelManager.getIns().playerUserVo2.charID + 5);
                  _loc32_.push(_mans[_mans.length - 1]);
               }
               if(UserModelManager.getIns().playerUserVo2.suitSkillId > 0)
               {
                  szurl.push(UserModelManager.getIns().playerUserVo2.suitSkillId);
               }
            }
            _loc37_ = 0;
            while(_loc37_ < this._fashions.length)
            {
               _loc9_.add(this._fashions[_loc37_] + "_skeleton.json","bytes");
               _loc9_.add(this._fashions[_loc37_] + "_texture.json","bytes");
               _loc9_.add(this._fashions[_loc37_] + "_texture.png","pic");
               _loc37_++;
            }
            if(levo.isPK() == false && levo.isLegBoss() == false)
            {
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(1);
               if(_loc2_)
               {
                  _mans.push(_loc2_.horseConfigVo.id);
                  if(_loc2_.horseConfigVo.id == 1004700)
                  {
                     _mans.push(1004800);
                  }
               }
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(2);
               if(_loc2_)
               {
                  _mans.push(_loc2_.horseConfigVo.id);
                  if(_loc2_.horseConfigVo.id == 1004700)
                  {
                     _mans.push(1004800);
                  }
               }
            }
         }
         LocalHold.showMsg("加载test13");
         if(levo.NeedSeeAllPlayer())
         {
            _mans.push(2001,2002,2003,2004,2005);
            if(UserModelManager.isOpenYutu())
            {
               _mans.push(20001,20002);
            }
         }
         LocalHold.showMsg("加载test14");
         if(levo.isPK())
         {
            LocalHold.showMsg("加载test146");
            _loc13_ = BattleModelManager.getIns().pkUser1;
            _loc26_ = 0;
            while(_loc26_ < _loc13_.length)
            {
               _mans.push(_loc13_[_loc26_].charID);
               _loc26_++;
            }
            LocalHold.showMsg("加载test147");
            _loc13_ = BattleModelManager.getIns().pkUser2;
            LocalHold.showMsg("加载test148");
            _loc46_ = 0;
            while(_loc46_ < _loc13_.length)
            {
               _mans.push(_loc13_[_loc46_].charID);
               _loc30_ = _loc13_[_loc46_];
               _loc30_ = _loc30_.getCurrentUVO();
               if(_loc30_)
               {
                  _mans.push(_loc30_.charID);
               }
               _loc46_++;
            }
         }
         else if(levo.isQC())
         {
            _loc44_ = 0;
            while(_loc44_ < BattleModelManager.getIns().pkUser1.length)
            {
               _mans.push(BattleModelManager.getIns().pkUser1[_loc44_].charID);
               if(UserModelManager.hasOpenProfession(BattleModelManager.getIns().pkUser1[_loc44_].charID))
               {
                  _mans.push(BattleModelManager.getIns().pkUser1[_loc44_].charID + 5);
               }
               _loc44_++;
            }
         }
         else if(levo.isPetTrain())
         {
            _loc44_ = 0;
            while(_loc44_ < BattleModelManager.getIns().petTrain1.length)
            {
               _loc44_++;
            }
            _loc44_ = 0;
            while(_loc44_ < BattleModelManager.getIns().petTrain2.length)
            {
               _mans.push(BattleModelManager.getIns().petTrain2[_loc44_]);
               _loc44_++;
            }
         }
         else if(levo.isKongsang())
         {
            _loc44_ = 0;
            while(_loc44_ < BattleModelManager.getIns().takeMorePets.length)
            {
               _mans.push(BattleModelManager.getIns().takeMorePets[_loc44_]);
               _loc44_++;
            }
         }
         else if(BattleModelManager.getIns().isTeam)
         {
            _loc44_ = 0;
            while(_loc44_ < BattleModelManager.getIns().pkUser1.length)
            {
               _mans.push(BattleModelManager.getIns().pkUser1[_loc44_].charID);
               if(UserModelManager.hasOpenProfession(BattleModelManager.getIns().pkUser1[_loc44_].charID))
               {
                  _mans.push(BattleModelManager.getIns().pkUser1[_loc44_].charID + 5);
               }
               if(BattleModelManager.getIns().pkUser1[_loc44_].suitSkillId > 0)
               {
                  szurl.push(BattleModelManager.getIns().pkUser1[_loc44_].suitSkillId);
               }
               _loc44_++;
            }
            _mans = _mans.concat(levo.monsterID);
            if(LocalServerMethod.gameConfig.isChangeRole.number == 1)
            {
               _mans.push(2001,2002,2003,2004,2005,2006,2007,2008,2009,2010,20001,20002,20006);
            }
         }
         else
         {
            _mans = _mans.concat(levo.monsterID);
            _loc4_ = true;
            if(levo.id == 1004 || levo.classType == "Catch" || levo.classType == "RunCatch" || levo.classType == "RunCatch2" || levo.classType == "Run1" || levo.classType == "Run2" || levo.classType == "Run3" || levo.classType == "Run4" || levo.isCatchSprite() || levo.isSummonCL() || levo.isPantao())
            {
               _loc4_ = false;
            }
            if(param1.getBody() && param1.getBody().dungeonActivityMonsterIDs)
            {
               _loc4_ = param1.getBody().dungeonActivityMonsterIDs.length > 0;
            }
            if(CommonConfig.dungeonActivityMonsterIDs && _loc4_)
            {
               _loc3_ = CommonConfig.dungeonActivityMonsterIDs.split(";");
               _loc15_ = 0;
               while(_loc15_ < 1)
               {
                  _mans.push(Number(_loc3_[_loc15_]));
                  _loc15_++;
               }
            }
            if(LocalServerMethod.gameConfig.isChangeRole.number == 1)
            {
               _mans.push(2001,2002,2003,2004,2005,2006,2007,2008,2009,2010,20001,20002,20006);
            }
            if(_mans.length > 20)
            {
               _mans2 = _mans.splice(20,_mans.length);
            }
         }
         if(LocalServerMethod.gameConfig.isChangeRole.number == 1 && (levo.isPK() || levo.isQC() || levo.isPetTrain() || levo.isKongsang()))
         {
            _mans.push(2001,2002,2003,2004,2005,2006,2007,2008,2009,2010,20001,20002,20006);
         }
         LocalHold.showMsg("加载test16");
         var _loc35_:Boolean = levo.NeedSeePlayerSummon();
         if(_mans.indexOf(2002) != -1 && (_loc35_ || _loc32_.indexOf(2002) > -1))
         {
            _mans.push(3013);
         }
         if(_mans.indexOf(2007) != -1)
         {
            _mans.push(3407);
            _mans.push(3413);
         }
         if(_mans.indexOf(2006) != -1)
         {
            _mans.push(3506);
         }
         if(levo.isSeaWar())
         {
            szurl.length = 0;
         }
         else
         {
            _loc24_ = 0;
            while(_loc24_ < szurl.length)
            {
               _loc10_ = SkillModelManager.getIns().getSkillConfigVOByID(szurl[_loc24_]).resourceId;
               if(_loc10_ > 0)
               {
                  _loc20_ = ResourceManager.getIns().getResourcesByID(_loc10_);
                  if(_loc20_ && _loc20_.battle)
                  {
                     _loc9_.add(AssetsURL.getAssetsUrl("skill/" + _loc20_.battle),"swf");
                  }
                  if(_loc20_ && _loc20_.resourceType == 13 && _loc20_.battle2)
                  {
                     _loc8_ = _loc20_.getSkillBattle2URL();
                     if(_loc8_)
                     {
                        for each(var _loc14_ in _loc8_)
                        {
                           _loc9_.add(_loc14_ + ".swf","bytes");
                        }
                     }
                  }
               }
               _loc24_++;
            }
         }
         LocalHold.showMsg("加载test18");
         if(levo.isSeaWar())
         {
            _mans = [10000001];
         }
         if(levo.isLegBoss())
         {
            if(BattleModelManager.getIns().pkLegBossVO)
            {
               _mans.push(BattleModelManager.getIns().pkLegBossVO.id);
            }
            _mans.push(2001,2002,2003,2004,2005);
            if(UserModelManager.isOpenYutu())
            {
               _mans.push(20001,20002);
            }
         }
         var _loc5_:Array = getMansURls(_mans);
         var _loc31_:int = 0;
         _loc31_ = 0;
         while(_loc31_ < _loc5_.length)
         {
            _loc9_.add(_loc5_[_loc31_],"swf");
            _loc31_++;
         }
         var _loc34_:Object = getMans12URls(_mans);
         this.url12s = [];
         this.url12s = this.url12s.concat(_loc34_["bytes"]);
         this.url12s = this.url12s.concat(_loc34_["pic"]);
         _loc31_ = 0;
         while(_loc31_ < _loc34_["bytes"].length)
         {
            _loc9_.add(_loc34_["bytes"][_loc31_],"bytes");
            _loc31_++;
         }
         _loc31_ = 0;
         while(_loc31_ < _loc34_["pic"].length)
         {
            _loc9_.add(_loc34_["pic"][_loc31_],"pic");
            _loc31_++;
         }
         LocalHold.showMsg("加载test19");
         if(levo.id == 24)
         {
            _loc23_ = 1086;
            _loc11_ = ManModelManager.getIns().getItemById(_loc23_);
            if(!_loc11_)
            {
               return;
            }
            _loc28_ = ResourceManager.getIns().getResourcesByID(_loc11_.resourcesId);
            _loc41_ = _loc28_.getItemURL();
            _loc9_.add(_loc41_,"swf");
            _loc23_ = 1085;
            _loc11_ = ManModelManager.getIns().getItemById(_loc23_);
            if(!_loc11_)
            {
               return;
            }
            _loc28_ = ResourceManager.getIns().getResourcesByID(_loc11_.resourcesId);
            _loc41_ = _loc28_.getItemURL();
            _loc9_.add(_loc41_,"swf");
         }
         var _loc36_:Array = levo.dungeonItem || [];
         _loc38_ = 0;
         while(_loc38_ < _loc36_.length)
         {
            _loc19_ = ManModelManager.getIns().getItemById(_loc36_[_loc38_]);
            if(_loc19_)
            {
               _loc7_ = ResourceManager.getIns().getResourcesByID(_loc19_.resourcesId);
               _loc9_.add(_loc7_.getItemURL(),"swf");
               this._dungeonItemRvos.push(_loc7_);
               if(_loc7_ && _loc7_.resourceType == 12)
               {
                  _loc45_ = _loc7_.getSeedURL();
                  _loc9_.add(_loc45_ + ".swf","bytes");
               }
               else if(_loc7_ && _loc7_.resourceType == 13)
               {
                  _loc45_ = _loc7_.getSeedURL();
                  _loc9_.add(_loc45_ + ".swf","bytes");
                  _loc8_ = _loc7_.getItemBattle2URL();
                  if(_loc8_)
                  {
                     for each(var _loc27_ in _loc8_)
                     {
                        _loc9_.add(_loc27_ + ".swf","bytes");
                     }
                  }
               }
            }
            _loc38_++;
         }
         _loc9_.addEventListener("loadcomplete",onLoadC);
         if(levo.id == 1047)
         {
            SimpleTextLog.getIns().log("GoInBattleCmd 1047 bundle start");
         }
         _loc9_.start();
         if(levo.id == 1047)
         {
            SimpleTextLog.getIns().log("GoInBattleCmd 1047 bundle start returned");
         }
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            UserModelManager.getIns().getCurretPlayerInfo().reinitHp();
         }
         BattleModelManager.getIns().resurrectionTime = levo.resurrectionTime;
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
            if(param1[_loc5_] != 0)
            {
               _loc3_ = ManModelManager.getIns().getManById(param1[_loc5_],null).resourcesId;
               _loc4_ = ResourceManager.getIns().getResourcesByID(_loc3_);
               if(!_loc4_)
               {
                  throw new Error("找不到 ResourceId=" + _loc3_);
               }
               _loc2_ = _loc2_.concat(_loc4_.getManBattleURLS());
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function getMans12URls(param1:Array) : Object
      {
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:ResourceVO = null;
         var _loc8_:Object = null;
         _loc8_ = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Object = {};
         _loc2_["bytes"] = [];
         _loc2_["pic"] = [];
         _loc10_ = 0;
         while(_loc10_ < param1.length)
         {
            if(param1[_loc10_] != 0)
            {
               _loc4_ = ManModelManager.getIns().getManById(param1[_loc10_],null).resourcesId;
               _loc6_ = ResourceManager.getIns().getResourcesByID(_loc4_);
               if(_loc6_.resourceType == 12)
               {
                  _loc2_["bytes"] = _loc2_["bytes"].concat(_loc6_.getManBattleURL());
                  _loc8_ = _loc6_.getManBattle2URL();
                  if(_loc8_)
                  {
                     for each(var _loc5_ in _loc8_)
                     {
                        _loc2_["bytes"].push(_loc5_[0]);
                        _loc2_["bytes"].push(_loc5_[1]);
                        _loc2_["pic"].push(_loc5_[2]);
                     }
                  }
                  SimpleTextLog.getIns().log2("getMans12URls",_loc2_);
               }
               else if(_loc6_.resourceType == 13)
               {
                  _loc2_["bytes"].push(_loc6_.getManBattleURL() + ".swf");
                  _loc8_ = _loc6_.getManBattle2URL();
                  if(_loc8_)
                  {
                     for each(var _loc9_ in _loc8_)
                     {
                        _loc2_["bytes"].push(_loc9_ + ".swf");
                     }
                  }
                  SimpleTextLog.getIns().log2("getMans13URls",_loc2_);
               }
               if(_loc6_.jsonCfgs)
               {
                  _loc3_ = _loc6_.jsonCfgs.split(";");
                  _loc7_ = 0;
                  while(_loc7_ < _loc3_.length)
                  {
                     _loc2_["bytes"].push(AssetsURL.getAssetsUrl("man/" + _loc3_[_loc7_] + ".json"));
                     _loc7_++;
                  }
               }
               if(_loc6_.icon1 && _loc6_.icon2)
               {
                  if(_loc6_.icon1.indexOf("horseHead") != -1)
                  {
                     _loc2_["pic"].push(AssetsURL.getAssetsUrl(_loc6_.icon1));
                     _loc2_["pic"].push(AssetsURL.getAssetsUrl(_loc6_.icon2));
                  }
               }
            }
            _loc10_++;
         }
         return _loc2_;
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc11_:String = null;
         var _loc2_:AssetItem = null;
         _loc11_ = null;
         var _loc6_:Array = null;
         var _loc9_:Object = null;
         var _loc7_:int = 0;
         _loc5_ = null;
         _loc11_ = null;
         _loc2_ = null;
         _loc11_ = null;
         _loc9_ = null;
         var _loc8_:Boolean = false;
         this._battleDragonUrls = [];
         this._lastDragonWait = null;
         facade.sendNotification("nfLoadingAssets","游戏正在初始化中,请稍等片刻...");
         if(this.url12s.length > 0)
         {
            _loc12_ = 0;
            while(_loc12_ < _mans.length)
            {
               _loc10_ = int(_mans[_loc12_]);
               if(_loc10_ != 0)
               {
                  _loc4_ = ManModelManager.getIns().getManById(_loc10_,null).resourcesId;
                  _loc5_ = ResourceManager.getIns().getResourcesByID(_loc4_);
                  if(_loc5_.resourceType == 12 || _loc5_.resourceType == 13)
                  {
                     if(_loc5_.resourceType == 12)
                     {
                        _loc11_ = _loc5_.getManBattleURL();
                        _loc2_ = AssetManager.getIns().getAsset(_loc11_);
                        rememberBattleDragon(_loc11_);
                        DragonResourceManager.getIns().buildRes(_loc11_,_loc2_.data);
                     }
                     else if(_loc5_.resourceType == 13)
                     {
                        _loc11_ = _loc5_.getManBattleURL();
                        _loc6_ = [_loc11_ + "_skeleton.json",_loc11_ + "_texture.json",_loc11_ + "_texture.png"];
                        rememberBattleDragon(_loc11_);
                        DragonResourceManager.getIns().build13(_loc11_);
                     }
                     _loc9_ = _loc5_.getManBattle2URL();
                     if(_loc9_)
                     {
                        for each(var _loc3_ in _loc9_)
                        {
                           rememberBattleDragon(_loc3_);
                           DragonResourceManager.getIns().build13(_loc3_);
                        }
                     }
                  }
               }
               _loc12_++;
            }
            _loc7_ = 0;
            while(_loc7_ < _dungeonItemRvos.length)
            {
               _loc5_ = _dungeonItemRvos[_loc7_];
               if(_loc5_.resourceType == 12 || _loc5_.resourceType == 13)
               {
                  if(_loc5_.resourceType == 12)
                  {
                     _loc11_ = _loc5_.getManBattleURL();
                     _loc2_ = AssetManager.getIns().getAsset(_loc11_);
                     rememberBattleDragon(_loc11_);
                     DragonResourceManager.getIns().buildRes(_loc11_,_loc2_.data);
                  }
                  else if(_loc5_.resourceType == 13)
                  {
                     _loc11_ = _loc5_.getSeedURL();
                     rememberBattleDragon(_loc11_);
                     DragonResourceManager.getIns().build13(_loc11_);
                  }
                  _loc9_ = _loc5_.getManBattle2URL();
                  if(_loc9_)
                  {
                     for each(_loc3_ in _loc9_)
                     {
                        rememberBattleDragon(_loc3_);
                        DragonResourceManager.getIns().build13(_loc3_);
                     }
                  }
               }
               _loc7_++;
            }
            _loc8_ = levo.id == 1049 ? getCurrentBattleDragonReady() : DragonResourceManager.getIns().getAllReady();
            SimpleTextLog.getIns().log2("getAllReady===",_loc8_);
            if(_loc8_)
            {
               setTimeout(onLoadC1,100);
            }
            else
            {
               this.checkDragon();
            }
         }
         else
         {
            setTimeout(onLoadC1,100);
         }
      }
      
      private function checkDragon() : void
      {
         var _loc1_:Boolean = levo.id == 1049 ? getCurrentBattleDragonReady() : DragonResourceManager.getIns().getAllReady();
         SimpleTextLog.getIns().log2("getAllReady===",_loc1_);
         if(_loc1_)
         {
            setTimeout(onLoadC1,100);
         }
         else
         {
            setTimeout(checkDragon,100);
         }
      }
      
      private function rememberBattleDragon(param1:String) : void
      {
         if(param1 && this._battleDragonUrls.indexOf(param1) == -1)
         {
            this._battleDragonUrls.push(param1);
         }
      }
      
      private function getCurrentBattleDragonReady() : Boolean
      {
         for each(var _loc1_ in this._battleDragonUrls)
         {
            if(!DragonResourceManager.getIns().getFactoryReady(_loc1_))
            {
               if(this._lastDragonWait != _loc1_)
               {
                  this._lastDragonWait = _loc1_;
                  SimpleTextLog.getIns().log("BATTLE_DRAGON_WAIT " + _loc1_);
               }
               return false;
            }
         }
         if(this._lastDragonWait != "READY")
         {
            this._lastDragonWait = "READY";
            SimpleTextLog.getIns().log("BATTLE_DRAGON_READY count=" + this._battleDragonUrls.length);
         }
         return true;
      }
      
      private function onLoadC1() : void
      {
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc14_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc5_:String = null;
         var _loc9_:AssetItem = null;
         var _loc12_:Boolean = false;
         var _loc11_:Array = null;
         var _loc8_:Number = Number(NaN);
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc7_:Boolean = facade.hasProxy("LoginSocketProxy");
         if(levo.isPK() || levo.isLegBoss())
         {
            _loc3_ = _mans;
         }
         else if(levo.id == 2067)
         {
            _loc3_ = _mans.splice(0,14);
         }
         else
         {
            _loc3_ = _mans.splice(0,20);
         }
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc14_ = int(_loc3_[_loc6_]);
            if(_loc14_ != 0)
            {
               if(isRole(_loc14_) == false)
               {
                  if(levo)
                  {
                     if(_newarr)
                     {
                        _newarr.push(_loc14_);
                     }
                  }
               }
               _loc10_ = ManModelManager.getIns().getManById(_loc14_,null).resourcesId;
               _loc2_ = ResourceManager.getIns().getResourcesByID(_loc10_);
               _loc5_ = _loc2_.getManBattleURLS()[0];
               _loc9_ = AssetManager.getIns().getAsset(_loc5_);
               _loc12_ = false;
               if(_loc14_ > 2005)
               {
                  _loc12_ = false;
               }
               if(levo.isPK() || levo.isLegBoss())
               {
                  _loc12_ = false;
               }
               _loc11_ = ["idle","walk","attack1","attack2","attack3","attack4","attack5","runNormal","hurtStand","dead"];
               _loc11_ = null;
               _loc12_ = false;
               if(UserModelManager.getIns().checkIsMeChar(_loc14_) == false && levo.isMutilPlayerMap())
               {
                  if(UserModelManager.getIns().isRole(_loc14_))
                  {
                     _loc12_ = true;
                  }
               }
               _loc8_ = System.totalMemory / 1024 / 1024;
               ManResourceManager.getIns().buildResourceByMan(_loc14_,_loc9_,!_loc12_ ? true : false,1,_loc12_,false,false,_loc11_);
               SimpleTextLog.getIns().log2("-------------------",int(System.totalMemory / 1024 / 1024 - _loc8_),"manid=" + _loc14_);
            }
            _loc6_++;
         }
         _loc4_ = 0;
         while(_loc4_ < szurl.length)
         {
            _loc1_ = SkillModelManager.getIns().getSkillConfigVOByID(szurl[_loc4_]).resourceId;
            if(_loc1_ > 0)
            {
               _loc2_ = ResourceManager.getIns().getResourcesByID(_loc1_);
               if(_loc2_ && _loc2_.battle)
               {
                  _loc5_ = AssetsURL.getAssetsUrl("skill/" + _loc2_.battle);
                  _loc9_ = AssetManager.getIns().getAsset(_loc5_);
                  ManResourceManager.getIns().buildResourceByMan(szurl[_loc4_],_loc9_,false,1,_loc12_);
               }
            }
            _loc4_++;
         }
         SimpleTextLog.getIns().log("NF_START_BATTLE",getTimer() - _lastTime);
         facade.sendNotification("NF_START_BATTLE");
         ModuleManager.getIns().removeAll();
         if(!(levo && levo.isFixed()))
         {
            facade.sendNotification("nfPlayerInfoChange",UserModelManager.getIns().playerUserVo1);
            facade.sendNotification("nfPlayerInfoChange",UserModelManager.getIns().playerUserVo2);
         }
         if(BattleMap.Ins)
         {
            BattleMap.Ins.ResSendRoleInfo();
         }
         MusicManager.getIns().loadBgByStageName(BattleModelManager.getIns().levelInfo.bgMusic);
         SimpleTextLog.getIns().log2("GoInBattleCmd onLoadC1",getTimer());
      }
      
      private function isRole(param1:int) : Boolean
      {
         var _loc2_:RoleConfigVO = ManModelManager.getIns().getManById(param1,null);
         if(_loc2_ is MonsterConfigVO || _loc2_ is PetConfigVO || _loc2_ is NpcConfigVO || _loc2_ is HorseConfigVO)
         {
            return false;
         }
         return true;
      }
   }
}

