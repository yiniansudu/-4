package models.proxys
{
   import com.game.utils.StringUtils;
   import com.game.utils.VoBasic;
   import models.configs.DecorConfigVO;
   import models.configs.WantedConfigVO;
   import models.configs.WantedWeatherConfigVO;
   import models.managers.DropModelManager;
   import models.managers.VipModelManager;
   import models.managers.WantedWeatherManamger;
   import models.vo.BuffSceneConfigVo;
   import models.vo.DungeonThemeVo;
   import models.vo.EXPVo;
   import models.vo.MidAutumnVo;
   import models.vo.ToolTopIconVo;
   import models.vo.horse.HorseEquRefineVo;
   import models.vo.horse.HorseExpVo;
   import models.vo.module.AchievementRewardVo;
   import models.vo.module.AchievementVo;
   import models.vo.module.ActivityVo;
   import models.vo.module.BlessVo;
   import models.vo.module.BodyLevVo;
   import models.vo.module.BodyTrainVo;
   import models.vo.module.BuffRewardVo;
   import models.vo.module.ChunjieVo;
   import models.vo.module.CollectVo;
   import models.vo.module.ComposeVo;
   import models.vo.module.DragonBoatVo;
   import models.vo.module.DungeonDifficultyVo;
   import models.vo.module.DungeonRewardVo;
   import models.vo.module.EquipmentPromote2Vo;
   import models.vo.module.EquipmentPromoteVo;
   import models.vo.module.EquipmentVo;
   import models.vo.module.FashionSuitVo;
   import models.vo.module.FashionTransformVo;
   import models.vo.module.FashionVo;
   import models.vo.module.FriendRequestVo;
   import models.vo.module.GameOverVo;
   import models.vo.module.GemResolveVo;
   import models.vo.module.GridEventsVo;
   import models.vo.module.GridVo;
   import models.vo.module.GroupVo;
   import models.vo.module.HideEquVo;
   import models.vo.module.IntegralGetVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandingReward07Vo;
   import models.vo.module.LandingRewardOtherVo;
   import models.vo.module.LandingRewardVo;
   import models.vo.module.LearnSkillVo;
   import models.vo.module.LivenessRewardVo;
   import models.vo.module.LivenessVo;
   import models.vo.module.MagicweaponLevVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.MakeVo;
   import models.vo.module.MallVo;
   import models.vo.module.MilSoulVo;
   import models.vo.module.NoticeVo;
   import models.vo.module.NpcChangeVo;
   import models.vo.module.PowerAttributeVo;
   import models.vo.module.PrayVo;
   import models.vo.module.PropGiftVo;
   import models.vo.module.PropVo;
   import models.vo.module.QualityColorVo;
   import models.vo.module.QuestionRewardVo;
   import models.vo.module.QuestionVo;
   import models.vo.module.RechargeAddVo;
   import models.vo.module.RefineVo;
   import models.vo.module.RewardVo;
   import models.vo.module.ShopItemVo;
   import models.vo.module.ShopVo;
   import models.vo.module.SignInRewardVo;
   import models.vo.module.SignInTotalVo;
   import models.vo.module.SkillAwakeningVo;
   import models.vo.module.SkillLevVo;
   import models.vo.module.SkillPassiveVo;
   import models.vo.module.SmallHelpVo;
   import models.vo.module.SwordLevVo;
   import models.vo.module.SwordTrainVo;
   import models.vo.module.SwordVo;
   import models.vo.module.TaskVo;
   import models.vo.module.TeacherConditionVo;
   import models.vo.module.TeacherRewardVo;
   import models.vo.module.TeacherVo;
   import models.vo.module.TenWaterVo;
   import models.vo.module.TimeGiftVo;
   import models.vo.module.TimeRepeatVo;
   import models.vo.module.TipsVo;
   import models.vo.module.TitleOpenVo;
   import models.vo.module.TitleVo;
   import models.vo.module.TreasureOnlineVo;
   import models.vo.module.UnionDevoteVo;
   import models.vo.module.UnionFunctionVo;
   import models.vo.module.UnionLowIndexVo;
   import models.vo.module.UnionReDevoteVo;
   import models.vo.module.UnionVo;
   import models.vo.module.VIPIconVo;
   import models.vo.module.VIPVo;
   import models.vo.module.WoodShopVo;
   import models.vo.module.YuanXiaoGuessVo;
   import models.vo.module.YuanXiaoVo;
   import models.vo.pet.PetEquipmentEvolveVo;
   import models.vo.pet.PetEquipmentResetVo;
   import models.vo.pet.PetExpVo;
   import models.vo.pet.PetNpcVo;
   import models.vo.pet.PetPerksVo;
   import models.vo.pet.PetSkillConfigVo;
   import models.vo.pet.PetTrainVo;
   import models.vo.wing.FeatherVo;
   import models.vo.wing.WingFacadeVo;
   import models.vo.wing.WingVo;
   import modules.ApplicationFacade;
   import modules.magicweapon.model.MagicModelManager;
   import modules.mall.model.MallModelManager;
   import modules.pet.model.PetModelManager;
   import modules.refine.model.RefineModelManager;
   import modules.shop.model.ShopModelManager;
   import modules.skill.model.SkillUpgradeModel;
   import modules.task.model.TaskModelManager;
   import modules.title.model.TitleModelManager;
   import modules.union.model.UnionModelManager;
   
   public class ItemProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "ItemProxy";
      
      public function ItemProxy()
      {
         super("ItemProxy");
      }
      
      public static function getBuffSceneVoById(param1:int) : BuffSceneConfigVo
      {
         var _loc2_:* = undefined;
         var _loc3_:BuffSceneConfigVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["BuffScene.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new BuffSceneConfigVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getFashionVoById(param1:int) : FashionVo
      {
         var _loc2_:* = undefined;
         var _loc3_:FashionVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Fashion.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new FashionVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getFashionSuitVoById(param1:int) : FashionSuitVo
      {
         var _loc2_:* = undefined;
         var _loc3_:FashionSuitVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["FashionSuit.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new FashionSuitVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getActivityVoById(param1:int) : ActivityVo
      {
         var _loc2_:* = undefined;
         var _loc3_:ActivityVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Activity.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new ActivityVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getEquipmentVoById(param1:int) : EquipmentVo
      {
         var _loc2_:* = undefined;
         var _loc3_:EquipmentVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Equipment.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new EquipmentVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getTitleVoById(param1:int) : TitleVo
      {
         var _loc2_:* = undefined;
         var _loc3_:TitleVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Title.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new TitleVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getTipsVoById(param1:int) : TipsVo
      {
         var _loc2_:* = undefined;
         var _loc3_:TipsVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Tips.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new TipsVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getPropVoById(param1:int) : PropVo
      {
         var _loc2_:* = undefined;
         var _loc3_:PropVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Prop.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new PropVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getRewardById(param1:int) : RewardVo
      {
         var _loc2_:* = undefined;
         var _loc3_:RewardVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Reward.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new RewardVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getMallVoById(param1:int) : MallVo
      {
         var _loc2_:* = undefined;
         var _loc3_:MallVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Mall.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc3_ = new MallVo();
               _loc3_.buildFormXML(_loc2_[param1]);
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getMallVoByItemId(param1:int) : MallVo
      {
         var _loc2_:* = undefined;
         var _loc4_:MallVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Mall.xml"];
            if(_loc2_)
            {
               for each(var _loc3_ in _loc2_)
               {
                  if(_loc3_.itemId == param1)
                  {
                     _loc4_ = new MallVo();
                     _loc4_.buildFormXML(_loc3_);
                     return _loc4_;
                  }
               }
            }
         }
         return null;
      }
      
      public static function buidAllMallVo() : void
      {
         var _loc1_:* = undefined;
         var _loc3_:Vector.<MallVo> = undefined;
         var _loc4_:MallVo = null;
         if(ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData())
         {
            _loc1_ = ApplicationFacade.getInstance().retrieveProxy("ItemProxy").getData()["Mall.xml"];
            if(_loc1_)
            {
               _loc3_ = new Vector.<MallVo>();
               for each(var _loc2_ in _loc1_)
               {
                  _loc4_ = new MallVo();
                  _loc4_.buildFormXML(_loc2_);
                  _loc3_.push(_loc4_);
               }
               MallModelManager.getIns().mallVos = _loc3_;
            }
         }
      }
      
      override protected function load(param1:String) : void
      {
         if(_dataItem)
         {
            if(dataIsObject)
            {
               parseJson(_dataItem.fzDict);
            }
            parseProp(new XML(_dataItem.fzDict["Prop.xml"]));
            parseEquipment(new XML(_dataItem.fzDict["Equipment.xml"]));
            parseSkillLev("SkillLev.xml");
            parseSkillPassive("SkillPassive.xml");
            parseMagicweapon("Magicweapon.xml");
            parseMagicweaponLev("MagicweaponLev.xml");
            parseCompose(new XML(_dataItem.fzDict["Compose.xml"]));
            parseRefine("Refine.xml");
            parseGameOver("GameOver.xml");
            parseExp("EXP.xml");
            parseFashion(new XML(_dataItem.fzDict["Fashion.xml"]));
            parseHorseEXP("HorseEXP.xml");
            parseActivity(new XML(_dataItem.fzDict["Activity.xml"]));
            parseReward(new XML(_dataItem.fzDict["Reward.xml"]));
            parseTaskType("TaskType.xml");
            parseWanted("Wanted.xml");
            parseWantedWeather("WantedWeather.xml");
            parseTips(new XML(_dataItem.fzDict["Tips.xml"]));
            parseMall(new XML(_dataItem.fzDict["Mall.xml"]));
            parseUnion("Union.xml");
            parseUnionDevote("UnionDevote.xml");
            parseUnionFunction("UnionFunction.xml");
            parseBuffScene("BuffScene.xml");
            parseDungeonDifficulty("DungeonDifficulty.xml");
            parseBuffReward("BuffReward.xml");
            parseFashionSuit("FashionSuit.xml");
            parseTitle("Title.xml");
            parseTitleOpen("TitleOpen.xml");
            parseMake("Make.xml");
            parseHorseEquRefineVo("HorseEquRefine.xml");
            parseShopVo("Shop.xml");
            parseShopItemVo("ShopItem.xml");
            parseVIPVo("VIP.xml");
            parseVIPIconVo("VIPIcon.xml");
            parseSkillAwakeningVo("SkillAwakening.xml");
            parseSignInTotalVo("SignInTotal.xml");
            parseSignInRewardVo("SignInReward.xml");
            parsePetPerksVo("PetPerks.xml");
            parsePetSkillVo("PetSkill.xml");
            parsePetExpVo("PetEXP.xml");
            parseNoticeVo("Notice.xml");
            parseTreasureOnlineVo("TreasureOnline.xml");
            parseTenWaterVo("TenWater.xml");
            parseSmallHelpVo("SmallHelp.xml");
            parsePrayVo("Pray.xml");
            parseLandingRewardVo("LandingReward.xml");
            parseWingFacadeVo("WingFacade.xml");
            parseWingVo("Wing.xml");
            parseFeatherVo("Feather.xml");
            parseFriendRequestVo("FriendRequest.xml");
            parseNpcChangeVos("NpcChange.xml");
            parseMidAutumnVos("MidAutumn.xml");
            parseCollectVos("Collect.xml");
            parseUnionDecorateVos("UnionDecorate.xml");
            parseWoodShopVos("WoodShop.xml");
            parseQualityColorVos("QualityColor.xml");
            parseAchievementVos("Achievement.xml");
            parsePropGiftVos("PropGift.xml");
            parseGridVos("Grid.xml");
            parseGridEventsVos("GridEvents.xml");
            parseTimeGiftVos("TimeGift.xml");
            parseTimeRepeatVos("TimeRepeat.xml");
            parsePetTrainVos("PetTrain.xml");
            parseQuestionVos("Question.xml");
            parseQuestionRewardVos("QuestionReward.xml");
            parseGroupVos("Group.xml");
            parseDragonBoatVos("DragonBoat.xml");
            parseIntegralGetVos("IntegralGet.xml");
            parseBlessVos("Bless.xml");
            parseLandingReward07Vos("LandingReward07.xml");
            parseLandingRechargeAddVos("RechargeAdd.xml");
            parseFashionTransformVos("FashionTransform.xml");
            parseEquipmentPromoteVos("EquipmentPromote.xml");
            parseEquipmentPromote2Vos("EquipmentPromote2.xml");
            parseMilSoulVos("MilSoul.xml");
            parsePetEquipmentEvolveVos("PetEquipmentEvolve.xml");
            parsePetEquipmentResetVos("PetEquipmentReset.xml");
            parsePetNpcVos("PetNpc.xml");
            parseVos("Teacher.xml",TeacherVo,ItemVoManager.getIns().teacherVos);
            parseVos("TeacherCondition.xml",TeacherConditionVo,ItemVoManager.getIns().teacherConditionVos);
            parseVos("TeacherReward.xml",TeacherRewardVo,ItemVoManager.getIns().teacherRewardVos);
            parseVos("LearnSkill.xml",LearnSkillVo,ItemVoManager.getIns().learnSkillVos);
            parseVos("UnionReDevote.xml",UnionReDevoteVo,ItemVoManager.getIns().unionReDevoteVos);
            parseVos("UnionLowIndex.xml",UnionLowIndexVo,ItemVoManager.getIns().unionLowIndexVos);
            parseVos("ToolTopIcon.xml",ToolTopIconVo,ItemVoManager.getIns().toolTopIconVos);
            parseVos("Liveness.xml",LivenessVo,ItemVoManager.getIns().livenessVos);
            parseVos("LivenessReward.xml",LivenessRewardVo,ItemVoManager.getIns().livenessRewardVos);
            parseVos("GemResolve.xml",GemResolveVo,ItemVoManager.getIns().gemResolveVos);
            parseVos("DungeonReward.xml",DungeonRewardVo,ItemVoManager.getIns().dungeonRewardVos);
            parseVos("YuanXiaoGuess.xml",YuanXiaoGuessVo,ItemVoManager.getIns().yuanXiaoGuessVos);
            parseVos("YuanXiao.xml",YuanXiaoVo,ItemVoManager.getIns().yuanXiaoVos);
            parseVos("Chunjie.xml",ChunjieVo,ItemVoManager.getIns().chunjieVos);
            parseVos("DungeonTheme.xml",DungeonThemeVo,ItemVoManager.getIns().dungeonThemeVos);
            parseVos("BodyLev.xml",BodyLevVo,ItemVoManager.getIns().bodyLevVos);
            parseVos("BodyTrain.xml",BodyTrainVo,ItemVoManager.getIns().bodyTrainVos);
            parseVos("Sword.xml",SwordVo,ItemVoManager.getIns().swordVos);
            parseVos("SwordLev.xml",SwordLevVo,ItemVoManager.getIns().swordLevVos);
            parseVos("SwordTrain.xml",SwordTrainVo,ItemVoManager.getIns().swordTrainVos);
            parseVos("AchievementReward.xml",AchievementRewardVo,ItemVoManager.getIns().achievementRewardVos);
            parseVos("LandingRewardOther.xml",LandingRewardOtherVo,ItemVoManager.getIns().landingRewardOtherVos);
            parseVos("PowerAttribute.xml",PowerAttributeVo,ItemVoManager.getIns().powerAttributeVos);
            parseVos("HideEqu.xml",HideEquVo,ItemVoManager.getIns().hideEquVos);
            parseDrop(_dataItem.fzDict["Drop.json"]);
            StringUtils.initChatfilter(_dataItem.fzDict["filter_chat.txt"]);
            ItemVoManager.getIns().initJson(_dataItem.fzDict,dataIsObject);
         }
      }
      
      override protected function parseJson(param1:Object) : void
      {
         super.parseJson(param1);
      }
      
      private function parseVos(param1:String, param2:Object, param3:Array) : void
      {
         var _loc6_:VoBasic = null;
         var _loc5_:* = getConfigDataByName(param1);
         for each(var _loc4_:XML in _loc5_)
         {
            _loc6_ = VoBasic(new param2());
            _loc6_.buildFormXML(_loc4_);
            param3.push(_loc6_);
         }
      }
      
      private function parseWantedWeather(param1:String) : void
      {
         var _loc2_:WantedWeatherConfigVO = null;
         var _loc4_:* = getConfigDataByName(param1);
         for each(var _loc3_:XML in _loc4_)
         {
            _loc2_ = new WantedWeatherConfigVO();
            _loc2_.buildFormXML(_loc3_);
            WantedWeatherManamger.getIns().add(_loc2_);
         }
      }
      
      private function parseWanted(param1:String) : void
      {
         var _loc2_:WantedConfigVO = null;
         var _loc4_:* = getConfigDataByName(param1);
         for each(var _loc3_:XML in _loc4_)
         {
            _loc2_ = new WantedConfigVO();
            _loc2_.buildFormXML(_loc3_);
         }
      }
      
      private function parseDrop(param1:*) : void
      {
         var _loc2_:Object = null;
         if(!dataIsObject)
         {
            _loc2_ = JSON.parse(param1);
         }
         else
         {
            _loc2_ = param1;
         }
         DropModelManager.getIns().setDrop(_loc2_);
      }
      
      private function parseProp(param1:XML) : void
      {
         var _loc4_:PropVo = null;
         var _loc3_:Vector.<PropVo> = new Vector.<PropVo>();
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc4_ = new PropVo();
            _loc4_.buildFormXML(_loc2_);
            _loc3_.push(_loc4_);
         }
         ItemVoManager.getIns().propVos = _loc3_;
      }
      
      private function parseEquipment(param1:XML) : void
      {
         var _loc4_:EquipmentVo = null;
         var _loc3_:Vector.<EquipmentVo> = new Vector.<EquipmentVo>();
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc4_ = new EquipmentVo();
            _loc4_.buildFormXML(_loc2_);
            _loc3_.push(_loc4_);
         }
         ItemVoManager.getIns().equipmentVos = _loc3_;
      }
      
      private function parseSkillLev(param1:String) : void
      {
         var _loc5_:SkillLevVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<SkillLevVo> = new Vector.<SkillLevVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new SkillLevVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         SkillUpgradeModel.getIns().skillLevVos = _loc4_;
      }
      
      private function parseSkillPassive(param1:String) : void
      {
         var _loc5_:SkillPassiveVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<SkillPassiveVo> = new Vector.<SkillPassiveVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new SkillPassiveVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         SkillUpgradeModel.getIns().skillPassiveVos = _loc4_;
      }
      
      private function parseMagicweapon(param1:String) : void
      {
         var _loc5_:MagicweaponVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<MagicweaponVo> = new Vector.<MagicweaponVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new MagicweaponVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().magicweaponVos = _loc4_;
      }
      
      private function parseMagicweaponLev(param1:String) : void
      {
         var _loc5_:MagicweaponLevVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<MagicweaponLevVo> = new Vector.<MagicweaponLevVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new MagicweaponLevVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         MagicModelManager.getIns().magicweaponLevVos = _loc4_;
      }
      
      private function parseCompose(param1:XML) : void
      {
         var _loc4_:ComposeVo = null;
         var _loc3_:Vector.<ComposeVo> = new Vector.<ComposeVo>();
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc4_ = new ComposeVo();
            _loc4_.buildFormXML(_loc2_);
            _loc3_.push(_loc4_);
         }
         RefineModelManager.getIns().composeVos = _loc3_;
      }
      
      private function parseRefine(param1:String) : void
      {
         var _loc5_:RefineVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<RefineVo> = new Vector.<RefineVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new RefineVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         RefineModelManager.getIns().refineVos = _loc4_;
      }
      
      private function parseGameOver(param1:String) : void
      {
         var _loc5_:GameOverVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<GameOverVo> = new Vector.<GameOverVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new GameOverVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().gameOverVos = _loc4_;
      }
      
      private function parseExp(param1:String) : void
      {
         var _loc5_:EXPVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<EXPVo> = new Vector.<EXPVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new EXPVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().expVos = _loc4_;
      }
      
      private function parseFashion(param1:XML) : void
      {
         var _loc4_:FashionVo = null;
         var _loc3_:Vector.<FashionVo> = new Vector.<FashionVo>();
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc4_ = new FashionVo();
            _loc4_.buildFormXML(_loc2_);
            _loc3_.push(_loc4_);
         }
         ItemVoManager.getIns().fashionVos = _loc3_;
      }
      
      private function parseHorseEXP(param1:String) : void
      {
         var _loc5_:HorseExpVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<HorseExpVo> = new Vector.<HorseExpVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new HorseExpVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().horseExpVos = _loc4_;
      }
      
      private function parseActivity(param1:*) : void
      {
         var _loc4_:ActivityVo = null;
         var _loc3_:Vector.<ActivityVo> = new Vector.<ActivityVo>();
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc4_ = new ActivityVo();
            _loc4_.buildFormXML(_loc2_);
            _loc3_.push(_loc4_);
         }
         ItemVoManager.getIns().activityVos = _loc3_;
      }
      
      private function parseReward(param1:XML) : void
      {
         var _loc4_:RewardVo = null;
         var _loc3_:Vector.<RewardVo> = new Vector.<RewardVo>();
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc4_ = new RewardVo();
            _loc4_.buildFormXML(_loc2_);
            _loc3_.push(_loc4_);
         }
         ItemVoManager.getIns().rewardVos = _loc3_;
      }
      
      private function parseTaskType(param1:String) : void
      {
         var _loc5_:TaskVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<TaskVo> = new Vector.<TaskVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new TaskVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         TaskModelManager.getIns().taskVos = _loc4_;
      }
      
      private function parseTips(param1:XML) : void
      {
         var _loc4_:TipsVo = null;
         var _loc3_:Vector.<TipsVo> = new Vector.<TipsVo>();
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc4_ = new TipsVo();
            _loc4_.buildFormXML(_loc2_);
            _loc3_.push(_loc4_);
         }
         ItemVoManager.getIns().tipsVos = _loc3_;
      }
      
      private function parseMall(param1:XML) : void
      {
         var _loc4_:MallVo = null;
         var _loc3_:Vector.<MallVo> = new Vector.<MallVo>();
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc4_ = new MallVo();
            _loc4_.buildFormXML(_loc2_);
            _loc3_.push(_loc4_);
         }
         MallModelManager.getIns().mallVos = _loc3_;
      }
      
      private function parseUnion(param1:String) : void
      {
         var _loc5_:UnionVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<UnionVo> = new Vector.<UnionVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new UnionVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         UnionModelManager.getIns().unionVos = _loc4_;
      }
      
      private function parseUnionDevote(param1:String) : void
      {
         var _loc5_:UnionDevoteVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<UnionDevoteVo> = new Vector.<UnionDevoteVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new UnionDevoteVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         UnionModelManager.getIns().unionDevoteVos = _loc4_;
      }
      
      private function parseUnionFunction(param1:String) : void
      {
         var _loc5_:UnionFunctionVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<UnionFunctionVo> = new Vector.<UnionFunctionVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new UnionFunctionVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         UnionModelManager.getIns().unionFunctionVos = _loc4_;
      }
      
      private function parseBuffScene(param1:String) : void
      {
         var _loc5_:BuffSceneConfigVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<BuffSceneConfigVo> = new Vector.<BuffSceneConfigVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new BuffSceneConfigVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().buffSceneVos = _loc4_;
      }
      
      private function parseDungeonDifficulty(param1:String) : void
      {
         var _loc5_:DungeonDifficultyVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<DungeonDifficultyVo> = new Vector.<DungeonDifficultyVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new DungeonDifficultyVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().dungeonDifficultyVos = _loc4_;
      }
      
      private function parseBuffReward(param1:String) : void
      {
         var _loc5_:BuffRewardVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<BuffRewardVo> = new Vector.<BuffRewardVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new BuffRewardVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().buffRewardVos = _loc4_;
      }
      
      private function parseFashionSuit(param1:String) : void
      {
         var _loc5_:FashionSuitVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<FashionSuitVo> = new Vector.<FashionSuitVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new FashionSuitVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().fashionSuitVos = _loc4_;
      }
      
      private function parseTitle(param1:String) : void
      {
         var _loc5_:TitleVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<TitleVo> = new Vector.<TitleVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new TitleVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().titleVos = _loc4_;
      }
      
      private function parseTitleOpen(param1:String) : void
      {
         var _loc5_:TitleOpenVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<TitleOpenVo> = new Vector.<TitleOpenVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new TitleOpenVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         TitleModelManager.getIns().titleOpenVos = _loc4_;
      }
      
      private function parseMake(param1:String) : void
      {
         var _loc5_:MakeVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<MakeVo> = new Vector.<MakeVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new MakeVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().makeVos = _loc4_;
      }
      
      private function parseHorseEquRefineVo(param1:String) : void
      {
         var _loc5_:HorseEquRefineVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<HorseEquRefineVo> = new Vector.<HorseEquRefineVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new HorseEquRefineVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().horseEquRefineVos = _loc4_;
      }
      
      private function parseShopVo(param1:String) : void
      {
         var _loc5_:ShopVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<ShopVo> = new Vector.<ShopVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new ShopVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ShopModelManager.getIns().shopVos = _loc4_;
      }
      
      private function parseShopItemVo(param1:String) : void
      {
         var _loc5_:ShopItemVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<ShopItemVo> = new Vector.<ShopItemVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new ShopItemVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ShopModelManager.getIns().shopItemVos = _loc4_;
      }
      
      private function parseVIPVo(param1:String) : void
      {
         var _loc5_:VIPVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<VIPVo> = new Vector.<VIPVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new VIPVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         VipModelManager.getIns().vipVos = _loc4_;
      }
      
      private function parseVIPIconVo(param1:String) : void
      {
         var _loc5_:VIPIconVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<VIPIconVo> = new Vector.<VIPIconVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new VIPIconVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         VipModelManager.getIns().vipIconVos = _loc4_;
      }
      
      private function parseSkillAwakeningVo(param1:String) : void
      {
         var _loc5_:SkillAwakeningVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<SkillAwakeningVo> = new Vector.<SkillAwakeningVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new SkillAwakeningVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         SkillUpgradeModel.getIns().skillAwakeningVos = _loc4_;
      }
      
      private function parseSignInTotalVo(param1:String) : void
      {
         var _loc5_:SignInTotalVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<SignInTotalVo> = new Vector.<SignInTotalVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new SignInTotalVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().signInTotalVos = _loc4_;
      }
      
      private function parseSignInRewardVo(param1:String) : void
      {
         var _loc5_:SignInRewardVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<SignInRewardVo> = new Vector.<SignInRewardVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new SignInRewardVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().signInRewardVos = _loc4_;
      }
      
      private function parsePetPerksVo(param1:String) : void
      {
         var _loc5_:PetPerksVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PetPerksVo> = new Vector.<PetPerksVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PetPerksVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         PetModelManager.getIns().petPerksVos = _loc4_;
      }
      
      private function parsePetSkillVo(param1:String) : void
      {
         var _loc5_:PetSkillConfigVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PetSkillConfigVo> = new Vector.<PetSkillConfigVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PetSkillConfigVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         PetModelManager.getIns().petSkillConfigVos = _loc4_;
      }
      
      private function parsePetExpVo(param1:String) : void
      {
         var _loc5_:PetExpVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PetExpVo> = new Vector.<PetExpVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PetExpVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         PetModelManager.getIns().petExpVos = _loc4_;
      }
      
      private function parseNoticeVo(param1:String) : void
      {
         var _loc5_:NoticeVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<NoticeVo> = new Vector.<NoticeVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new NoticeVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().noticeVos = _loc4_;
      }
      
      private function parseTreasureOnlineVo(param1:String) : void
      {
         var _loc5_:TreasureOnlineVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<TreasureOnlineVo> = new Vector.<TreasureOnlineVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new TreasureOnlineVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().treasureOnlineVos = _loc4_;
      }
      
      private function parseTenWaterVo(param1:String) : void
      {
         var _loc5_:TenWaterVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<TenWaterVo> = new Vector.<TenWaterVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new TenWaterVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().tenWaterVos = _loc4_;
      }
      
      private function parseSmallHelpVo(param1:String) : void
      {
         var _loc5_:SmallHelpVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<SmallHelpVo> = new Vector.<SmallHelpVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new SmallHelpVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().smallHelpVos = _loc4_;
      }
      
      private function parsePrayVo(param1:String) : void
      {
         var _loc5_:PrayVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PrayVo> = new Vector.<PrayVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PrayVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().prayVos = _loc4_;
      }
      
      private function parseLandingRewardVo(param1:String) : void
      {
         var _loc5_:LandingRewardVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<LandingRewardVo> = new Vector.<LandingRewardVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new LandingRewardVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().landingRewardVos = _loc4_;
      }
      
      private function parseWingVo(param1:String) : void
      {
         var _loc5_:WingVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<WingVo> = new Vector.<WingVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new WingVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().wingVos = _loc4_;
      }
      
      private function parseFeatherVo(param1:String) : void
      {
         var _loc5_:FeatherVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<FeatherVo> = new Vector.<FeatherVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new FeatherVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().featherVos = _loc4_;
      }
      
      private function parseWingFacadeVo(param1:String) : void
      {
         var _loc5_:WingFacadeVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<WingFacadeVo> = new Vector.<WingFacadeVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new WingFacadeVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().wingFacadeVos = _loc4_;
      }
      
      private function parseFriendRequestVo(param1:String) : void
      {
         var _loc5_:FriendRequestVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<FriendRequestVo> = new Vector.<FriendRequestVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new FriendRequestVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().friendRequestVos = _loc4_;
      }
      
      private function parseNpcChangeVos(param1:String) : void
      {
         var _loc5_:NpcChangeVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<NpcChangeVo> = new Vector.<NpcChangeVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new NpcChangeVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().npcChangeVos = _loc4_;
      }
      
      private function parseMidAutumnVos(param1:String) : void
      {
         var _loc5_:MidAutumnVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<MidAutumnVo> = new Vector.<MidAutumnVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new MidAutumnVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().midAutumnVos = _loc4_;
      }
      
      private function parseCollectVos(param1:String) : void
      {
         var _loc5_:CollectVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<CollectVo> = new Vector.<CollectVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new CollectVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().collectVos = _loc4_;
      }
      
      private function parseUnionDecorateVos(param1:String) : void
      {
         var _loc5_:DecorConfigVO = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<DecorConfigVO> = new Vector.<DecorConfigVO>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new DecorConfigVO();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().DecorConfigVOVos = _loc4_;
      }
      
      private function parseWoodShopVos(param1:String) : void
      {
         var _loc5_:WoodShopVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<WoodShopVo> = new Vector.<WoodShopVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new WoodShopVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().woodShopVos = _loc4_;
      }
      
      private function parseQualityColorVos(param1:String) : void
      {
         var _loc5_:QualityColorVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<QualityColorVo> = new Vector.<QualityColorVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new QualityColorVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().qualityColorVos = _loc4_;
      }
      
      private function parseAchievementVos(param1:String) : void
      {
         var _loc5_:AchievementVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<AchievementVo> = new Vector.<AchievementVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new AchievementVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().achievementVos = _loc4_;
      }
      
      private function parsePropGiftVos(param1:String) : void
      {
         var _loc5_:PropGiftVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PropGiftVo> = new Vector.<PropGiftVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PropGiftVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().propGiftVos = _loc4_;
      }
      
      private function parseGridVos(param1:String) : void
      {
         var _loc5_:GridVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<GridVo> = new Vector.<GridVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new GridVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().gridVos = _loc4_;
      }
      
      private function parseGridEventsVos(param1:String) : void
      {
         var _loc5_:GridEventsVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<GridEventsVo> = new Vector.<GridEventsVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new GridEventsVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().gridEventsVos = _loc4_;
      }
      
      private function parseTimeGiftVos(param1:String) : void
      {
         var _loc5_:TimeGiftVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<TimeGiftVo> = new Vector.<TimeGiftVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new TimeGiftVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().timeGiftVos = _loc4_;
      }
      
      private function parseTimeRepeatVos(param1:String) : void
      {
         var _loc5_:TimeRepeatVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<TimeRepeatVo> = new Vector.<TimeRepeatVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new TimeRepeatVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().timeRepeatVos = _loc4_;
      }
      
      private function parsePetTrainVos(param1:String) : void
      {
         var _loc5_:PetTrainVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PetTrainVo> = new Vector.<PetTrainVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PetTrainVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().petTrainVos = _loc4_;
      }
      
      private function parseQuestionVos(param1:String) : void
      {
         var _loc5_:QuestionVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<QuestionVo> = new Vector.<QuestionVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new QuestionVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().questionVos = _loc4_;
      }
      
      private function parseQuestionRewardVos(param1:String) : void
      {
         var _loc5_:QuestionRewardVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<QuestionRewardVo> = new Vector.<QuestionRewardVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new QuestionRewardVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().questionRewardVos = _loc4_;
      }
      
      private function parseGroupVos(param1:String) : void
      {
         var _loc5_:GroupVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<GroupVo> = new Vector.<GroupVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new GroupVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().groupVos = _loc4_;
      }
      
      private function parseDragonBoatVos(param1:String) : void
      {
         var _loc5_:DragonBoatVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<DragonBoatVo> = new Vector.<DragonBoatVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new DragonBoatVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().dragonBoatVos = _loc4_;
      }
      
      private function parseIntegralGetVos(param1:String) : void
      {
         var _loc5_:IntegralGetVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<IntegralGetVo> = new Vector.<IntegralGetVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new IntegralGetVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().integralGetVos = _loc4_;
      }
      
      private function parseBlessVos(param1:String) : void
      {
         var _loc5_:BlessVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<BlessVo> = new Vector.<BlessVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new BlessVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().blessVos = _loc4_;
      }
      
      private function parseLandingReward07Vos(param1:String) : void
      {
         var _loc5_:LandingReward07Vo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<LandingReward07Vo> = new Vector.<LandingReward07Vo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new LandingReward07Vo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().landingReward07Vos = _loc4_;
      }
      
      private function parseLandingRechargeAddVos(param1:String) : void
      {
         var _loc5_:RechargeAddVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<RechargeAddVo> = new Vector.<RechargeAddVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new RechargeAddVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().rechargeAddVos = _loc4_;
      }
      
      private function parseFashionTransformVos(param1:String) : void
      {
         var _loc5_:FashionTransformVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<FashionTransformVo> = new Vector.<FashionTransformVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new FashionTransformVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().fashionTransformVos = _loc4_;
      }
      
      private function parseEquipmentPromoteVos(param1:String) : void
      {
         var _loc5_:EquipmentPromoteVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<EquipmentPromoteVo> = new Vector.<EquipmentPromoteVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new EquipmentPromoteVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         RefineModelManager.getIns().equipmentPromoteVos = _loc4_;
      }
      
      private function parseEquipmentPromote2Vos(param1:String) : void
      {
         var _loc5_:EquipmentPromote2Vo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<EquipmentPromote2Vo> = new Vector.<EquipmentPromote2Vo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new EquipmentPromote2Vo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         RefineModelManager.getIns().equipmentPromote2Vos = _loc4_;
      }
      
      private function parseMilSoulVos(param1:String) : void
      {
         var _loc5_:MilSoulVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<MilSoulVo> = new Vector.<MilSoulVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new MilSoulVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         ItemVoManager.getIns().milSoulVos = _loc4_;
      }
      
      private function parsePetEquipmentEvolveVos(param1:String) : void
      {
         var _loc5_:PetEquipmentEvolveVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PetEquipmentEvolveVo> = new Vector.<PetEquipmentEvolveVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PetEquipmentEvolveVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         PetModelManager.getIns().petEquipmentEvolveVos = _loc4_;
      }
      
      private function parsePetEquipmentResetVos(param1:String) : void
      {
         var _loc5_:PetEquipmentResetVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PetEquipmentResetVo> = new Vector.<PetEquipmentResetVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PetEquipmentResetVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         PetModelManager.getIns().petEquipmentResetVos = _loc4_;
      }
      
      private function parsePetNpcVos(param1:String) : void
      {
         var _loc5_:PetNpcVo = null;
         var _loc3_:* = getConfigDataByName(param1);
         var _loc4_:Vector.<PetNpcVo> = new Vector.<PetNpcVo>();
         for each(var _loc2_:XML in _loc3_)
         {
            _loc5_ = new PetNpcVo();
            _loc5_.buildFormXML(_loc2_);
            _loc4_.push(_loc5_);
         }
         PetModelManager.getIns().petNpcVos = _loc4_;
      }
      
      public function getConfigDataByName(param1:String) : *
      {
         var _loc2_:* = _dataItem.fzDict[param1];
         if(!_dataItem.fzDictXmlObj[param1])
         {
            _loc2_ = new XML(_dataItem.fzDict[param1]).RECORD;
         }
         return _loc2_;
      }
   }
}

