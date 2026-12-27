package controllers
{
   import com.game.engine.character.ActionState;
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.BuffSceneManager;
   import models.managers.ClickRoleHead;
   import models.managers.DateModelManager;
   import models.managers.LevelModelManager;
   import models.managers.ManModelManager;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseListVo;
   import models.vo.pet.PetListVo;
   import models.vo.players.BagVO;
   import models.vo.wing.WingListVo;
   import modules.ApplicationFacade;
   import modules.arena.model.ArenaModelManager;
   import modules.landingReward15.model.LR15Manager;
   import modules.maze.model.MazeModelManager;
   import modules.midAutumn.model.MidModelManager;
   import modules.midAutumnMc.model.MidMcModelManager;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import modules.petPk.model.PetPkModelManager;
   import modules.sailing.model.SailingModelManager;
   import modules.signIn.SignInModelManager;
   import modules.task.model.TaskModelManager;
   import modules.union.model.UnionModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StartGameCmd extends SimpleCommand
   {
      
      public function StartGameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = null;
         var _loc16_:SkillConfigVO = null;
         var _loc14_:RoleConfigVO = null;
         var _loc17_:Array = null;
         var _keyp1one_:Array = null;
         var _keyp1two_:Array = null;
         var _loc11_:int = 0;
         var _loc4_:int = 0;
         var _loc12_:* = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc13_:Object = null;
         _loc4_ = 0;
         _loc4_ = 0;
         var _loc3_:Object = param1.getBody();
         ClickRoleHead.playerInfo = null;
         if(_loc3_.curRecord.time)
         {
            GameData.time = _loc3_.curRecord.time;
         }
         trace("StartGameCmd");
         var _loc15_:PlayerInfoVO = new PlayerInfoVO();
         _loc15_.updateFromObject(_loc3_.user);
         _loc15_.updateFromObject(_loc3_.curRecord);
         _loc15_.equipsBag = new BagVO();
         _loc15_.equipsBag.buildFromObject(_loc3_.curRecord.equipsBag);
         _loc15_.fashionsBag = new BagVO();
         _loc15_.fashionsBag.buildFromObject(_loc3_.curRecord.fashionsBag);
         _loc15_.itemsBag = new BagVO();
         _loc15_.itemsBag.buildFromObject(_loc3_.curRecord.itemsBag);
         // The offline backpack UI exposes 500 slots in each gear, fashion,
         // and item tab. Older saves may still carry the server-era 25-slot
         // count, so normalize these before battle pickup checks run. Opening
         // the backpack must not be required to receive the offline capacity.
         _loc15_.equipsBag.itemCount = 500;
         _loc15_.fashionsBag.itemCount = 500;
         _loc15_.itemsBag.itemCount = 500;
         _loc15_.featherBag = new BagVO();
         _loc15_.featherBag.buildFromObject(_loc3_.curRecord.featherBag);
         if(_loc3_.curRecord.titleList)
         {
            _loc15_.titleBag = new BagVO();
            _loc15_.titleBag.buildFromObject(_loc3_.curRecord.titleList);
         }
         else
         {
            _loc15_.titleBag = null;
         }
         _loc15_.pointTicket = _loc3_.user.gem;
         _loc15_.zhouYinBag = new BagVO();
         _loc15_.zhouYinBag.buildFromObject({"items":[]});
         if(_loc3_.curRecord.zhouYin)
         {
            var _zhouYinItems_:Array = [];
            for(var _zhouYinKey_:String in _loc3_.curRecord.zhouYin)
            {
               var _zhouYinItem_:Object = _loc3_.curRecord.zhouYin[_zhouYinKey_];
               if(_zhouYinItem_)
               {
                  _zhouYinItems_.push(_zhouYinItem_);
               }
            }
            _loc15_.zhouYinBag.buildFromObject({"items":_zhouYinItems_});
         }
         TaskModelManager.getIns().setWantedTask(_loc3_.curRecord.wantedTask);
         UnionModelManager.getIns().unionId = _loc3_.user.leagueId;
         UnionModelManager.getIns().unionPost = _loc3_.user.leaguePost;
         if(_loc3_.curRecord.hasOwnProperty("enterNumOne"))
         {
            SignInModelManager.getIns().setData(_loc3_.curRecord);
         }
         BuffSceneManager.getIns().data = _loc3_.curRecord;
         _loc15_.horseListVo = new HorseListVo();
         if(_loc3_.curRecord.horseList)
         {
            _loc15_.horseListVo.itemCount = _loc3_.curRecord.horseList.itemCount;
            _loc15_.horseListVo.buildFromObject(_loc3_.curRecord.horseList);
         }
         _loc15_.petListVo = new PetListVo();
         if(_loc3_.curRecord.petList)
         {
            _loc15_.petListVo.itemCount = _loc3_.curRecord.petList.itemCount;
            _loc15_.petListVo.buildFromObject(_loc3_.curRecord.petList);
         }
         PetPkModelManager.getIns().removeEntityIds();
         GameData.playName = _loc3_.user.name;
         if(_loc3_.curRecord.specialItemBuyNum)
         {
            _loc15_.specialItemBuyNum = _loc3_.curRecord.specialItemBuyNum;
         }
         VipModelManager.getIns().setVipInfoData(_loc3_.curRecord.vipInfo);
         VipModelManager.getIns().setVipData(_loc3_.user.vipLevel,_loc3_.user.vipExp);
         if(_loc3_.user.vipGiftList)
         {
            VipModelManager.getIns().vipGiftList = _loc3_.user.vipGiftList;
         }
         if(_loc3_.curRecord.treasureInfo)
         {
            MazeModelManager.getIns().setData(_loc3_.curRecord.treasureInfo);
         }
         if(_loc3_.curRecord.sailingInfo)
         {
            SailingModelManager.getIns().setData(_loc3_.curRecord.sailingInfo);
         }
         LR15Manager.getIns().initData(_loc3_.curRecord);
         NeZhaNewProxy.setNewRoleAct(_loc3_.curRecord);
         if(_loc3_.curRecord.hasOwnProperty("autumnNum"))
         {
            MidModelManager.getIns().setData(_loc3_.curRecord);
            MidMcModelManager.getIns().setData(_loc3_.curRecord);
         }
         _loc15_.wingListVo = new WingListVo();
         if(_loc3_.curRecord.wingList)
         {
            _loc15_.wingListVo.buildFromObject(_loc3_.curRecord.wingList);
         }
         if(_loc3_.curRecord.p1)
         {
            _loc15_.p1 = new UserVO();
            _loc15_.p1.children = new UserVO();
            _loc15_.p1.children.parent = _loc15_.p1;
            _loc15_.p1.children2 = new UserVO();
            _loc15_.p1.children2.parent = _loc15_.p1;
            if(_loc3_.curRecord.p1.professionType == 2)
            {
               _loc15_.p1.currentChildern = _loc15_.p1.children;
            }
            _loc15_.p1.buildFromObject(_loc3_.curRecord.p1);
            _loc15_.p1.campId = 1;
            _loc15_.p1.userId = _loc15_.userId;
            _loc15_.p1.ps = 1;
            _loc15_.p1.type = "role";
            _loc15_.p1.name = _loc15_.name;
            _loc15_.p1.isRole = true;
            _loc15_.p1.children.buildFromObject(_loc3_.curRecord.p1);
            _loc15_.p1.children.campId = 1;
            _loc15_.p1.children.userId = _loc15_.userId;
            _loc15_.p1.children.ps = 1;
            _loc15_.p1.children.type = "role";
            _loc15_.p1.children.name = _loc15_.name;
            _loc15_.p1.children.isRole = true;
            _loc15_.p1.children2.buildFromObject(_loc3_.curRecord.p1);
            _loc15_.p1.children2.campId = 1;
            _loc15_.p1.children2.userId = _loc15_.userId;
            _loc15_.p1.children2.ps = 1;
            _loc15_.p1.children2.type = "role";
            _loc15_.p1.children2.name = _loc15_.name;
            _loc15_.p1.children2.isRole = true;
            _loc14_ = ManModelManager.getIns().getManById(_loc15_.p1.charID,"role");
            _loc14_ = _loc14_.clone();
            if(_loc14_.param && !_loc14_.param2)
            {
               _loc14_.param2 = JSON.parse(_loc14_.param);
            }
            _loc14_.fightConfig = _loc14_.fightConfig.clone();
            _loc15_.p1.configVo = _loc14_;
            _loc11_ = _loc15_.p1.charID + 5;
            _loc15_.p1.children.charID = _loc11_;
            _loc14_ = ManModelManager.getIns().getManById(_loc11_,"role");
            _loc14_ = _loc14_.clone();
            if(UserModelManager.hasOpenProfession(_loc15_.p1.charID))
            {
               _loc14_.fightConfig = _loc14_.fightConfig.clone();
            }
            _loc15_.p1.children.configVo = _loc14_;
            _loc4_ = _loc15_.p1.charID + 10;
            _loc15_.p1.children2.charID = _loc4_;
            _loc14_ = ManModelManager.getIns().getManById(_loc4_,"role");
            _loc14_ = _loc14_.clone();
            if(_loc14_.param && !_loc14_.param2)
            {
               _loc14_.param2 = JSON.parse(_loc14_.param);
            }
            _loc14_.fightConfig = _loc14_.fightConfig.clone();
            _loc15_.p1.children2.configVo = _loc14_;
            for(_loc2_ in _loc15_.p1.configVo.skills)
            {
               _loc16_ = _loc15_.p1.configVo.skills[_loc2_];
               _loc16_.level = 0;
               _loc16_.level2 = 10;
               if(_loc2_.indexOf("ttack") > -1)
               {
                  _loc16_.level = 1;
                  _loc16_.level2 = 11;
               }
            }
            for(_loc2_ in _loc15_.p1.children.configVo.skills)
            {
               _loc16_ = _loc15_.p1.children.configVo.skills[_loc2_];
               _loc16_.level = 0;
               _loc16_.level2 = 10;
               if(_loc2_.indexOf("ttack") > -1)
               {
                  _loc16_.level = 1;
                  _loc16_.level2 = 11;
               }
            }
            for(_loc2_ in _loc15_.p1.children2.configVo.skills)
            {
               _loc16_ = _loc15_.p1.children2.configVo.skills[_loc2_];
               _loc16_.level = 0;
               _loc16_.level2 = 10;
               if(_loc2_.indexOf("ttack") > -1)
               {
                  _loc16_.level = 1;
                  _loc16_.level2 = 11;
               }
            }
            for each(_loc12_ in _loc15_.p1.fightSkills)
            {
               for each(_loc16_ in _loc15_.p1.configVo.skills)
               {
                  if(_loc16_.id == _loc12_.skillId)
                  {
                     _loc16_.level = _loc12_.level;
                     _loc16_.level2 = _loc12_.level + 10;
                     _loc16_.updateBuff();
                     _loc16_.awakeSKId = _loc12_.awakeSkId;
                     _loc16_.awakeSkLev = _loc12_.awakeSkLev;
                  }
               }
               for each(_loc16_ in _loc15_.p1.children.configVo.skills)
               {
                  if(_loc16_.id == _loc12_.skillId)
                  {
                     _loc16_.level = _loc12_.level;
                     _loc16_.level2 = _loc12_.level + 10;
                     _loc16_.updateBuff();
                     _loc16_.awakeSKId = _loc12_.awakeSkId;
                     _loc16_.awakeSkLev = _loc12_.awakeSkLev;
                     break;
                  }
               }
               for each(_loc16_ in _loc15_.p1.children2.configVo.skills)
               {
                  if(_loc16_.id == _loc12_.skillId)
                  {
                     _loc16_.level = _loc12_.level;
                     _loc16_.level2 = _loc12_.level + 10;
                     _loc16_.updateBuff();
                     _loc16_.awakeSKId = _loc12_.awakeSkId;
                     _loc16_.awakeSkLev = _loc12_.awakeSkLev;
                     break;
                  }
               }
            }
            _loc15_.p1.keyBoard.setKey(87,22);
            _loc15_.p1.keyBoard.setKey(65,23);
            _loc15_.p1.keyBoard.setKey(83,21);
            _loc15_.p1.keyBoard.setKey(68,24);
            _loc15_.p1.keyBoard.setKey(74,41);
            _loc15_.p1.keyBoard.setKey(75,6);
            _loc15_.p1.keyBoard.setKey(32,ActionState.WU_SHUAN);
            _loc15_.p1.keyBoard.setKey(72,1002);
            _loc15_.p1.keyBoard.setKey(80,1003);
            _loc15_.p1.keyBoard.setKey(70,301);
            _loc15_.p1.keyBoard.setKey(89,71);
            _loc15_.p1.keyBoard.setKey(85,72);
            _loc15_.p1.keyBoard.setKey(73,73);
            _loc15_.p1.keyBoard.setKey(79,74);
            _loc15_.p1.keyBoard.setKey(76,75);
            _loc15_.p1.keyBoard.setKey(90,200);
            _loc15_.p1.keyBoard.setKey(81,401);
            _loc15_.p1.keyBoard.setKey(49,2001);
            _loc15_.p1.keyBoard.setKey(50,2002);
            _loc15_.p1.keyBoard.setKey(51,2003);
            _loc15_.p1.keyBoard.setKey(52,2003);
            _loc15_.p1.keyBoard.setKey(53,2004);
            _loc15_.p1.keyBoard.setKey(54,2005);
            _loc15_.p1.keyBoard.setKey(55,20001);
            _loc15_.p1.keyBoard.setKey(56,20002);
            _loc15_.p1.children.keyBoard.setKey(87,22);
            _loc15_.p1.children.keyBoard.setKey(65,23);
            _loc15_.p1.children.keyBoard.setKey(83,21);
            _loc15_.p1.children.keyBoard.setKey(68,24);
            _loc15_.p1.children.keyBoard.setKey(74,41);
            _loc15_.p1.children.keyBoard.setKey(75,6);
            _loc15_.p1.children.keyBoard.setKey(32,ActionState.WU_SHUAN);
            _loc15_.p1.children.keyBoard.setKey(72,1002);
            _loc15_.p1.children.keyBoard.setKey(80,1003);
            _loc15_.p1.children.keyBoard.setKey(70,301);
            _loc15_.p1.children.keyBoard.setKey(89,71);
            _loc15_.p1.children.keyBoard.setKey(85,72);
            _loc15_.p1.children.keyBoard.setKey(73,73);
            _loc15_.p1.children.keyBoard.setKey(79,74);
            _loc15_.p1.children.keyBoard.setKey(76,75);
            _loc15_.p1.children.keyBoard.setKey(90,200);
            _loc15_.p1.children.keyBoard.setKey(81,401);
            _loc15_.p1.children.keyBoard.setKey(49,2001);
            _loc15_.p1.children.keyBoard.setKey(50,2002);
            _loc15_.p1.children.keyBoard.setKey(51,2003);
            _loc15_.p1.children.keyBoard.setKey(52,2003);
            _loc15_.p1.children.keyBoard.setKey(53,2004);
            _loc15_.p1.children.keyBoard.setKey(54,2005);
            _loc15_.p1.children.keyBoard.setKey(55,20001);
            _loc15_.p1.children.keyBoard.setKey(56,20002);
            _loc15_.p1.children2.keyBoard.setKey(87,22);
            _loc15_.p1.children2.keyBoard.setKey(65,23);
            _loc15_.p1.children2.keyBoard.setKey(83,21);
            _loc15_.p1.children2.keyBoard.setKey(68,24);
            _loc15_.p1.children2.keyBoard.setKey(74,41);
            _loc15_.p1.children2.keyBoard.setKey(32,ActionState.WU_SHUAN);
            _loc15_.p1.children2.keyBoard.setKey(72,1002);
            _loc15_.p1.children2.keyBoard.setKey(80,1003);
            _loc15_.p1.children2.keyBoard.setKey(89,71);
            _loc15_.p1.children2.keyBoard.setKey(85,72);
            _loc15_.p1.children2.keyBoard.setKey(73,73);
            _loc15_.p1.children2.keyBoard.setKey(79,74);
            _loc15_.p1.children2.keyBoard.setKey(76,75);
            if(_loc3_.curRecord.p1.keyBoard)
            {
               _keyp1one_ = [];
               _keyp1one_.push({
                  "keyCode":89,
                  "ac":71
               });
               _keyp1one_.push({
                  "keyCode":85,
                  "ac":72
               });
               _keyp1one_.push({
                  "keyCode":73,
                  "ac":73
               });
               _keyp1one_.push({
                  "keyCode":79,
                  "ac":74
               });
               _keyp1one_.push({
                  "keyCode":76,
                  "ac":75
               });
               GameData.systemData.setp1SkillKeys(_keyp1one_);
            }
            _loc9_ = GameData.systemData.readp1SkillKeysSo();
            _loc10_ = 0;
            if(_loc9_ == null || _loc9_ && _loc9_.length == 0)
            {
               _loc17_ = [];
               _loc17_.push({
                  "keyCode":89,
                  "ac":71
               });
               _loc17_.push({
                  "keyCode":85,
                  "ac":72
               });
               _loc17_.push({
                  "keyCode":73,
                  "ac":73
               });
               _loc17_.push({
                  "keyCode":79,
                  "ac":74
               });
               _loc17_.push({
                  "keyCode":76,
                  "ac":75
               });
               GameData.systemData.writep1SkillKeysSo(_loc17_);
            }
            else
            {
               _loc10_ = 0;
               while(_loc10_ < _loc9_.length)
               {
                  _loc13_ = _loc9_[_loc10_];
                  _loc15_.p1.keyBoard.setKey(_loc13_.keyCode,_loc13_.ac);
                  _loc10_++;
               }
            }
            if(_loc3_.curRecord.p1.keyBoardTwo)
            {
               _keyp1two_ = [];
               _keyp1two_.push({
                  "keyCode":89,
                  "ac":71
               });
               _keyp1two_.push({
                  "keyCode":85,
                  "ac":72
               });
               _keyp1two_.push({
                  "keyCode":73,
                  "ac":73
               });
               _keyp1two_.push({
                  "keyCode":79,
                  "ac":74
               });
               _keyp1two_.push({
                  "keyCode":76,
                  "ac":75
               });
               GameData.systemData.setp1SkillTwoKeys(_keyp1two_);
            }
            _loc9_ = GameData.systemData.readp1SkillTwoKeysSo();
            if(_loc9_ == null || _loc9_ && _loc9_.length == 0)
            {
               _loc17_ = [];
               _loc17_.push({
                  "keyCode":89,
                  "ac":71
               });
               _loc17_.push({
                  "keyCode":85,
                  "ac":72
               });
               _loc17_.push({
                  "keyCode":73,
                  "ac":73
               });
               _loc17_.push({
                  "keyCode":79,
                  "ac":74
               });
               _loc17_.push({
                  "keyCode":76,
                  "ac":75
               });
               GameData.systemData.writep1SkillTwoKeysSo(_loc17_);
            }
            else
            {
               _loc10_ = 0;
               while(_loc10_ < _loc9_.length)
               {
                  _loc13_ = _loc9_[_loc10_];
                  _loc15_.p1.children.keyBoard.setKey(_loc13_.keyCode,_loc13_.ac);
                  _loc10_++;
               }
            }
         }
         if(_loc3_.curRecord.p2)
         {
            _loc15_.p2 = new UserVO();
            _loc15_.p2.children = new UserVO();
            _loc15_.p2.children2 = new UserVO();
            _loc15_.p2.children.parent = _loc15_.p2;
            _loc15_.p2.children2.parent = _loc15_.p2;
            if(_loc3_.curRecord.p2.professionType == 2)
            {
               _loc15_.p2.currentChildern = _loc15_.p2.children;
            }
            _loc15_.p2.buildFromObject(_loc3_.curRecord.p2);
            _loc15_.p2.campId = 1;
            _loc15_.p2.userId = _loc15_.userId;
            _loc15_.p2.ps = 2;
            _loc15_.p2.type = "role";
            _loc15_.p2.name = _loc15_.name;
            _loc15_.p2.isRole = true;
            _loc15_.p2.children.buildFromObject(_loc3_.curRecord.p2);
            _loc15_.p2.children.campId = 1;
            _loc15_.p2.children.userId = _loc15_.userId;
            _loc15_.p2.children.ps = 2;
            _loc15_.p2.children.type = "role";
            _loc15_.p2.children.name = _loc15_.name;
            _loc15_.p2.children.isRole = true;
            _loc15_.p2.children2.buildFromObject(_loc3_.curRecord.p2);
            _loc15_.p2.children2.campId = 1;
            _loc15_.p2.children2.userId = _loc15_.userId;
            _loc15_.p2.children2.ps = 2;
            _loc15_.p2.children2.type = "role";
            _loc15_.p2.children2.name = _loc15_.name;
            _loc15_.p2.children2.isRole = true;
            _loc14_ = ManModelManager.getIns().getManById(_loc15_.p2.charID,"role");
            _loc14_ = _loc14_.clone();
            _loc14_.fightConfig = _loc14_.fightConfig.clone();
            _loc15_.p2.configVo = _loc14_;
            _loc4_ = _loc15_.p2.charID + 5;
            _loc15_.p2.children.charID = _loc4_;
            _loc14_ = ManModelManager.getIns().getManById(_loc4_,"role");
            _loc14_ = _loc14_.clone();
            if(UserModelManager.hasOpenProfession(_loc15_.p2.charID))
            {
               _loc14_.fightConfig = _loc14_.fightConfig.clone();
            }
            _loc15_.p2.children.configVo = _loc14_;
            _loc4_ = _loc15_.p2.charID + 10;
            _loc15_.p2.children2.charID = _loc4_;
            _loc14_ = ManModelManager.getIns().getManById(_loc4_,"role");
            _loc14_ = _loc14_.clone();
            _loc14_.fightConfig = _loc14_.fightConfig.clone();
            _loc15_.p2.children2.configVo = _loc14_;
            for(_loc2_ in _loc15_.p2.configVo.skills)
            {
               _loc16_ = _loc15_.p2.configVo.skills[_loc2_];
               _loc16_.level = 0;
               _loc16_.level2 = 10;
               if(_loc2_.indexOf("ttack") > -1)
               {
                  _loc16_.level = 1;
                  _loc16_.level2 = 11;
               }
            }
            for(_loc2_ in _loc15_.p2.children.configVo.skills)
            {
               _loc16_ = _loc15_.p2.children.configVo.skills[_loc2_];
               _loc16_.level = 0;
               _loc16_.level2 = 10;
               if(_loc2_.indexOf("ttack") > -1)
               {
                  _loc16_.level = 1;
                  _loc16_.level2 = 11;
               }
            }
            for(_loc2_ in _loc15_.p2.children2.configVo.skills)
            {
               _loc16_ = _loc15_.p2.children2.configVo.skills[_loc2_];
               _loc16_.level = 0;
               _loc16_.level2 = 10;
               if(_loc2_.indexOf("ttack") > -1)
               {
                  _loc16_.level = 1;
                  _loc16_.level2 = 11;
               }
            }
            for each(var _loc8_ in _loc15_.p2.fightSkills)
            {
               for each(var _loc6_ in _loc15_.p2.configVo.skills)
               {
                  if(_loc6_.id == _loc8_.skillId)
                  {
                     _loc6_.level = _loc8_.level;
                     _loc6_.level2 = _loc8_.level + 10;
                     _loc6_.updateBuff();
                     _loc6_.awakeSKId = _loc8_.awakeSkId;
                     _loc6_.awakeSkLev = _loc8_.awakeSkLev;
                  }
               }
               for each(var _loc5_ in _loc15_.p2.children.configVo.skills)
               {
                  if(_loc5_.id == _loc8_.skillId)
                  {
                     _loc5_.level = _loc8_.level;
                     _loc5_.level2 = _loc8_.level + 10;
                     _loc5_.updateBuff();
                     _loc5_.awakeSKId = _loc8_.awakeSkId;
                     _loc5_.awakeSkLev = _loc8_.awakeSkLev;
                  }
               }
               for each(var _loc7_ in _loc15_.p2.children2.configVo.skills)
               {
                  if(_loc7_.id == _loc8_.skillId)
                  {
                     _loc7_.level = _loc8_.level;
                     _loc7_.level2 = _loc8_.level + 10;
                     _loc7_.updateBuff();
                     _loc7_.awakeSKId = _loc8_.awakeSkId;
                     _loc7_.awakeSkLev = _loc8_.awakeSkLev;
                  }
               }
            }
            _loc15_.p2.keyBoard.setKey(38,22);
            _loc15_.p2.keyBoard.setKey(40,21);
            _loc15_.p2.keyBoard.setKey(37,23);
            _loc15_.p2.keyBoard.setKey(39,24);
            _loc15_.p2.keyBoard.setKey(97,41);
            _loc15_.p2.keyBoard.setKey(98,6);
            _loc15_.p2.keyBoard.setKey(96,ActionState.WU_SHUAN);
            _loc15_.p2.keyBoard.setKey(103,1002);
            _loc15_.p2.keyBoard.setKey(106,1003);
            _loc15_.p2.keyBoard.setKey(70,301);
            _loc15_.p2.keyBoard.setKey(99,71);
            _loc15_.p2.keyBoard.setKey(100,72);
            _loc15_.p2.keyBoard.setKey(101,73);
            _loc15_.p2.keyBoard.setKey(102,74);
            _loc15_.p2.keyBoard.setKey(104,75);
            _loc15_.p2.keyBoard.setKey(105,200);
            _loc15_.p2.keyBoard.setKey(107,401);
            _loc15_.p2.children.keyBoard.setKey(38,22);
            _loc15_.p2.children.keyBoard.setKey(40,21);
            _loc15_.p2.children.keyBoard.setKey(37,23);
            _loc15_.p2.children.keyBoard.setKey(39,24);
            _loc15_.p2.children.keyBoard.setKey(97,41);
            _loc15_.p2.children.keyBoard.setKey(98,6);
            _loc15_.p2.children.keyBoard.setKey(96,ActionState.WU_SHUAN);
            _loc15_.p2.children.keyBoard.setKey(103,1002);
            _loc15_.p2.children.keyBoard.setKey(106,1003);
            _loc15_.p2.children.keyBoard.setKey(70,301);
            _loc15_.p2.children.keyBoard.setKey(99,71);
            _loc15_.p2.children.keyBoard.setKey(100,72);
            _loc15_.p2.children.keyBoard.setKey(101,73);
            _loc15_.p2.children.keyBoard.setKey(102,74);
            _loc15_.p2.children.keyBoard.setKey(104,75);
            _loc15_.p2.children.keyBoard.setKey(105,200);
            _loc15_.p2.children.keyBoard.setKey(107,401);
            _loc15_.p2.children2.keyBoard.setKey(38,22);
            _loc15_.p2.children2.keyBoard.setKey(40,21);
            _loc15_.p2.children2.keyBoard.setKey(37,23);
            _loc15_.p2.children2.keyBoard.setKey(39,24);
            _loc15_.p2.children2.keyBoard.setKey(97,41);
            _loc15_.p2.children2.keyBoard.setKey(96,ActionState.WU_SHUAN);
            _loc15_.p2.children2.keyBoard.setKey(103,1002);
            _loc15_.p2.children2.keyBoard.setKey(106,1003);
            _loc15_.p2.children2.keyBoard.setKey(99,71);
            _loc15_.p2.children2.keyBoard.setKey(100,72);
            _loc15_.p2.children2.keyBoard.setKey(101,73);
            _loc15_.p2.children2.keyBoard.setKey(102,74);
            _loc15_.p2.children2.keyBoard.setKey(104,75);
            if(_loc3_.curRecord.p2.keyBoard)
            {
               GameData.systemData.setp2SkillKeys(_loc3_.curRecord.p2.keyBoard);
            }
            _loc9_ = GameData.systemData.readp2SkillKeysSo();
            if(_loc9_ == null || _loc9_ && _loc9_.length == 0)
            {
               _loc17_ = [];
               _loc17_.push({
                  "keyCode":99,
                  "ac":71
               });
               _loc17_.push({
                  "keyCode":100,
                  "ac":72
               });
               _loc17_.push({
                  "keyCode":101,
                  "ac":73
               });
               _loc17_.push({
                  "keyCode":102,
                  "ac":74
               });
               _loc17_.push({
                  "keyCode":104,
                  "ac":75
               });
               GameData.systemData.writep2SkillKeysSo(_loc17_);
            }
            else
            {
               _loc10_ = 0;
               while(_loc10_ < _loc9_.length)
               {
                  _loc13_ = _loc9_[_loc10_];
                  _loc15_.p2.keyBoard.setKey(_loc13_.keyCode,_loc13_.ac);
                  _loc10_++;
               }
            }
            if(_loc3_.curRecord.p2.keyBoardTwo)
            {
               GameData.systemData.setp2SkillTwoKeys(_loc3_.curRecord.p2.keyBoardTwo);
            }
            _loc9_ = GameData.systemData.readp2SkillTwoKeysSo();
            if(_loc9_ == null || _loc9_ && _loc9_.length == 0)
            {
               _loc17_ = [];
               _loc17_.push({
                  "keyCode":99,
                  "ac":71
               });
               _loc17_.push({
                  "keyCode":100,
                  "ac":72
               });
               _loc17_.push({
                  "keyCode":101,
                  "ac":73
               });
               _loc17_.push({
                  "keyCode":102,
                  "ac":74
               });
               _loc17_.push({
                  "keyCode":104,
                  "ac":75
               });
               GameData.systemData.writep2SkillTwoKeysSo(_loc17_);
            }
            else
            {
               _loc10_ = 0;
               while(_loc10_ < _loc9_.length)
               {
                  _loc13_ = _loc9_[_loc10_];
                  _loc15_.p2.children.keyBoard.setKey(_loc13_.keyCode,_loc13_.ac);
                  _loc10_++;
               }
            }
         }
         UserModelManager.getIns().townID = _loc3_.curRecord.areaId;
         UserModelManager.getIns().setCurretPlayerInfo(_loc15_);
         LevelModelManager.getIns().updateLevelHistory(_loc3_.curRecord.copyHistory);
         JudgmentManager.setSignActiveInfo(_loc3_.curRecord.signActiveInfo);
         DateModelManager.getIns().initOnLineTime();
         NewGuidManager.getIns().start();
         if(GameData.isNewPlayer)
         {
            UserModelManager.getIns().playerUserVo1.isNewPlayer = true;
            if(UserModelManager.getIns().playerUserVo1.charID == 20001)
            {
               facade.sendNotification("cmdCreateBattle",1024);
            }
            else if(UserModelManager.getIns().playerUserVo1.charID == 20002)
            {
               facade.sendNotification("cmdCreateBattle",1039);
            }
            else
            {
               facade.sendNotification("cmdCreateBattle",1002);
            }
            facade.sendNotification("INFO_INIT_COMPLETE");
         }
         else
         {
            facade.sendNotification("nfGoToTown");
         }
         ArenaModelManager.getIns().removeCurrentRank();
         ClickRoleHead.setUserVo(UserModelManager.getIns().playerUserVo1);
         ClickRoleHead.playerInfo = UserModelManager.getIns().getCurretPlayerInfo();
         DateModelManager.getIns().setTimeoutRequest();
         requestData();
         LocalServerCopyHandler.AddRecordNewManager();
         LocalHold.showMsg("统统");
      }
      
      private function requestData() : void
      {
         facade.sendNotification("CMD_START_REQUEST_DATA");
      }
      
      private function onccc(... rest) : void
      {
         var args:Array = rest;
         setTimeout(function():*
         {
            ApplicationFacade.getInstance().sendNotification("cmdLandStorage");
         },5000);
      }
   }
}

