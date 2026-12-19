package controllers.team2
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.net.BundleLoader;
   import flash.system.System;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.DragonResourceManager;
   import models.managers.LevelModelManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ModuleManager;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.managers.SoulStoneManager;
   import models.managers.UserModelManager;
   import models.vo.HorseConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.NpcConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import org.puremvc.as3.patterns.facade.Facade;
   import viewers.PreloadMediator;
   import viewers.container.BattleMap;
   
   public class TeamHorseLoading
   {
      
      public static var oldMonsterIds:Array = [];
      
      private var levo:LevelConfigVO;
      
      private var dungeonId:Number;
      
      private var facade:Facade;
      
      private var _newarr:Array;
      
      private var szurl:Array;
      
      private var _manIds:Array;
      
      private var uvos:Vector.<UserVO>;
      
      private var url12s:Array;
      
      public function TeamHorseLoading(param1:Number, param2:Vector.<UserVO>)
      {
         super();
         this.uvos = param2;
         this.dungeonId = param1;
         levo = LevelModelManager.getIns().getLevelByID(param1);
         if(!levo)
         {
            throw new Error("找不到副本=" + param1);
         }
         log("levo.mapURL=",levo.mapURL);
         if(!facade)
         {
            facade = ApplicationFacade.getInstance();
         }
         facade.removeMediator("BattleMapMediator");
         PreloadMediator(facade.retrieveMediator("PreloadMediator")).show();
         BattleModelManager.getIns().screenTotal = levo.sceneStart.length;
         BattleModelManager.getIns().levelInfo = levo;
         BattleModelManager.getIns().init();
         BattleModelManager.getIns().buildDrops({});
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
         BuffModelManager.getIns().clearAllBuff();
         SoulStoneManager.getIns().clear();
         BuffSceneManager.getIns().End();
         BattleModelManager.getIns().resurrectionTime = levo.resurrectionTime;
         this.load();
      }
      
      private function load() : void
      {
         var _loc12_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:ResourceVO = null;
         _loc8_ = 0;
         _loc12_ = 0;
         while(_loc12_ < oldMonsterIds.length)
         {
            ManResourceManager.getIns().disposeMonster(oldMonsterIds[_loc12_]);
            _loc12_++;
         }
         oldMonsterIds.length = 0;
         var _loc10_:String = ".tmx";
         _loc10_ = ".dat";
         var _loc2_:String = AssetsURL.getMapURL(levo.mapURL + _loc10_);
         var _loc3_:String = AssetsURL.getMapURL(levo.mapURL + ".swf");
         log("mapUrltmx=",_loc2_);
         var _loc13_:BundleLoader = new BundleLoader();
         _loc13_.add(_loc2_,"bytes");
         _loc13_.add(_loc3_,"swf");
         _loc3_ = ResourceManager.getIns().getAssetURLByName("mission");
         _loc13_.add(_loc3_,"swf");
         _loc3_ = ResourceManager.getIns().getAssetURLByName("teamhorseMission");
         _loc13_.add(_loc3_,"swf");
         BuffSceneManager.getIns().End();
         var _loc9_:Array = [];
         szurl = [];
         _manIds = [];
         _loc8_ = 0;
         while(_loc8_ < uvos.length)
         {
            _loc7_ = uvos[_loc8_].getRootUservo().charID;
            _manIds.push(_loc7_);
            _manIds.push(_loc7_ + 5);
            if(uvos[_loc8_].suitSkillId > 0)
            {
               szurl.push(uvos[_loc8_].suitSkillId);
            }
            _loc8_++;
         }
         _manIds = _manIds.concat(levo.monsterID);
         if(levo.paramObjc && levo.paramObjc.preloadMids)
         {
            _manIds = _manIds.concat(levo.paramObjc.preloadMids);
            oldMonsterIds = oldMonsterIds.concat(levo.paramObjc.preloadMids);
         }
         if(_manIds.indexOf(2002) != -1)
         {
            _manIds.push(3013);
         }
         if(_manIds.indexOf(2007) != -1)
         {
            _manIds.push(3407);
            _manIds.push(3413);
         }
         if(_manIds.indexOf(2006) != -1)
         {
            _manIds.push(3506);
         }
         _loc6_ = 0;
         while(_loc6_ < szurl.length)
         {
            _loc1_ = SkillModelManager.getIns().getSkillConfigVOByID(szurl[_loc6_]).resourceId;
            if(_loc1_ > 0)
            {
               _loc4_ = ResourceManager.getIns().getResourcesByID(_loc1_);
               if(_loc4_ && _loc4_.battle)
               {
                  _loc13_.add(AssetsURL.getAssetsUrl("skill/" + _loc4_.battle),"swf");
               }
            }
            _loc6_++;
         }
         var _loc5_:Array = getMansURls(_manIds);
         this.log("vs=",_loc5_);
         _loc8_ = 0;
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc13_.add(_loc5_[_loc8_],"swf");
            _loc8_++;
         }
         var _loc11_:Object = getMans12URls(_manIds);
         this.url12s = [];
         this.url12s = this.url12s.concat(_loc11_["bytes"]);
         this.url12s = this.url12s.concat(_loc11_["pic"]);
         _loc8_ = 0;
         while(_loc8_ < _loc11_["bytes"].length)
         {
            _loc13_.add(_loc11_["bytes"][_loc8_],"bytes");
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc11_["pic"].length)
         {
            _loc13_.add(_loc11_["pic"][_loc8_],"pic");
            _loc8_++;
         }
         _loc13_.addEventListener("loadcomplete",onLoadC);
         _loc13_.start();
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
            _loc4_ = ManModelManager.getIns().getManById(param1[_loc10_],null).resourcesId;
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc4_);
            if(_loc6_.resourceType == 12)
            {
               _loc2_["bytes"] = _loc2_["bytes"].concat(_loc6_.getManBattleURL());
               _loc8_ = _loc6_.getManBattle2URL();
               if(_loc8_)
               {
                  for each(var _loc5_:Array in _loc8_)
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
                  for each(var _loc9_:String in _loc8_)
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
            _loc10_++;
         }
         return _loc2_;
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc10_:String = null;
         var _loc2_:AssetItem = null;
         _loc10_ = null;
         var _loc6_:Array = null;
         var _loc8_:Object = null;
         var _loc7_:Boolean = false;
         facade.sendNotification("nfLoadingAssets","游戏正在初始化中,请稍等片刻...");
         if(this.url12s.length > 0)
         {
            _loc11_ = 0;
            while(_loc11_ < _manIds.length)
            {
               _loc9_ = int(_manIds[_loc11_]);
               _loc4_ = ManModelManager.getIns().getManById(_loc9_,null).resourcesId;
               _loc5_ = ResourceManager.getIns().getResourcesByID(_loc4_);
               if(_loc5_.resourceType == 12 || _loc5_.resourceType == 13)
               {
                  if(_loc5_.resourceType == 12)
                  {
                     _loc10_ = _loc5_.getManBattleURL();
                     _loc2_ = AssetManager.getIns().getAsset(_loc10_);
                     DragonResourceManager.getIns().buildRes(_loc10_,_loc2_.data);
                  }
                  else if(_loc5_.resourceType == 13)
                  {
                     _loc10_ = _loc5_.getManBattleURL();
                     _loc6_ = [_loc10_ + "_skeleton.json",_loc10_ + "_texture.json",_loc10_ + "_texture.png"];
                     DragonResourceManager.getIns().build13(_loc10_);
                  }
                  _loc8_ = _loc5_.getManBattle2URL();
                  if(_loc8_)
                  {
                     for each(var _loc3_:String in _loc8_)
                     {
                        DragonResourceManager.getIns().build13(_loc3_);
                     }
                  }
               }
               _loc11_++;
            }
            _loc7_ = DragonResourceManager.getIns().getAllReady();
            SimpleTextLog.getIns().log2("getAllReady===",_loc7_);
            if(_loc7_)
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
         var _loc1_:Boolean = DragonResourceManager.getIns().getAllReady();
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
      
      private function onLoadC1() : void
      {
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:ResourceVO = null;
         var _loc11_:String = null;
         var _loc3_:AssetItem = null;
         var _loc7_:Boolean = false;
         var _loc5_:Array = null;
         var _loc2_:Number = NaN;
         var _loc9_:int = 0;
         var _loc1_:int = 0;
         var _loc8_:Array = _manIds;
         _loc12_ = 0;
         while(_loc12_ < _loc8_.length)
         {
            _loc10_ = int(_loc8_[_loc12_]);
            if(isRole(_loc10_) == false)
            {
               if(levo)
               {
                  if(_newarr)
                  {
                     _newarr.push(_loc10_);
                  }
               }
            }
            _loc4_ = ManModelManager.getIns().getManById(_loc10_,null).resourcesId;
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc4_);
            _loc11_ = _loc6_.getManBattleURLS()[0];
            _loc3_ = AssetManager.getIns().getAsset(_loc11_);
            _loc7_ = false;
            _loc5_ = ["idle","walk","attack1","attack2","attack3","attack4","attack5","runNormal","hurtStand","dead"];
            _loc5_ = null;
            _loc7_ = false;
            if(UserModelManager.getIns().checkIsMeChar(_loc10_) == false && levo.isMutilPlayerMap())
            {
               if(UserModelManager.getIns().isRole(_loc10_))
               {
                  _loc7_ = true;
               }
            }
            _loc2_ = System.totalMemory / 1024 / 1024;
            ManResourceManager.getIns().buildResourceByMan(_loc10_,_loc3_,!_loc7_ ? true : false,1,_loc7_,false,false,_loc5_);
            SimpleTextLog.getIns().log2("-------------------",int(System.totalMemory / 1024 / 1024 - _loc2_),"manid=" + _loc10_);
            _loc12_++;
         }
         _loc9_ = 0;
         while(_loc9_ < szurl.length)
         {
            _loc1_ = SkillModelManager.getIns().getSkillConfigVOByID(szurl[_loc9_]).resourceId;
            if(_loc1_ > 0)
            {
               _loc6_ = ResourceManager.getIns().getResourcesByID(_loc1_);
               if(_loc6_ && _loc6_.battle)
               {
                  _loc11_ = AssetsURL.getAssetsUrl("skill/" + _loc6_.battle);
                  _loc3_ = AssetManager.getIns().getAsset(_loc11_);
                  ManResourceManager.getIns().buildResourceByMan(szurl[_loc9_],_loc3_,false,1,_loc7_);
               }
            }
            _loc9_++;
         }
         if(TeamHorseModelManager.getIns().dungeonId != this.dungeonId && TeamHorseModelManager.getIns().bossData)
         {
            return;
         }
         facade.sendNotification("NF_START_BATTLE");
         ModuleManager.getIns().removeAll();
         if(BattleMap.Ins)
         {
            BattleMap.Ins.ResSendRoleInfo();
         }
         ApplicationFacade.getInstance().sendNotification("nfChangeRole",uvos[0].getRootUservo());
         ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_KEY_SET,uvos[0].getRootUservo());
         ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",uvos[0]);
         MusicManager.getIns().loadBgByStageName(BattleModelManager.getIns().levelInfo.bgMusic);
         log("TeamHorseLoading onLoadC1",getTimer());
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
      
      private function log(param1:String, param2:*) : void
      {
         trace(param1 + "\n",JSON.stringify(param2));
      }
   }
}

