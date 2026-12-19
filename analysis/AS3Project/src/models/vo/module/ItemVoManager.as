package models.vo.module
{
   import com.game.utils.Singleton;
   import com.game.utils.VoBasic;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import models.configs.DecorConfigVO;
   import models.configs.LevelConfigVO;
   import models.configs.ShipEquConfigVO;
   import models.managers.LevelModelManager;
   import models.proxys.ItemProxy;
   import models.vo.BuffSceneConfigVo;
   import models.vo.DungeonThemeListVo;
   import models.vo.EXPVo;
   import models.vo.MailVo;
   import models.vo.MidAutumnVo;
   import models.vo.SummerSurfingVO;
   import models.vo.horse.HorseEquRefineVo;
   import models.vo.horse.HorseEquipmentBuffVo;
   import models.vo.horse.HorseExpVo;
   import models.vo.horse.HorseSkillLevVo;
   import models.vo.pet.PetEquipDropVo;
   import models.vo.pet.PetTrainVo;
   import models.vo.wing.FeatherAdvanceVo;
   import models.vo.wing.FeatherVo;
   import models.vo.wing.WingFacadeVo;
   import models.vo.wing.WingVo;
   
   public class ItemVoManager extends Singleton
   {
      
      private var _propVoDic:Dictionary;
      
      private var _equipmentVoDic:Dictionary;
      
      private var _magicweaponDic:Dictionary;
      
      private var _fashionDic:Dictionary;
      
      private var _titleDic:Dictionary;
      
      public var fashionSuitVos:Vector.<FashionSuitVo>;
      
      public var expVos:Vector.<EXPVo>;
      
      public var horseExpVos:Vector.<HorseExpVo>;
      
      public var horseEquRefineVos:Vector.<HorseEquRefineVo>;
      
      public var gameOverVos:Vector.<GameOverVo>;
      
      public var propVos:Vector.<PropVo> = new Vector.<PropVo>();
      
      public var equipmentVos:Vector.<EquipmentVo> = new Vector.<EquipmentVo>();
      
      public var fashionVos:Vector.<FashionVo> = new Vector.<FashionVo>();
      
      public var titleVos:Vector.<TitleVo> = new Vector.<TitleVo>();
      
      public var magicweaponVos:Vector.<MagicweaponVo>;
      
      public var activityVos:Vector.<ActivityVo>;
      
      public var rewardVos:Vector.<RewardVo>;
      
      public var tipsVos:Vector.<TipsVo>;
      
      public var buffSceneVos:Vector.<BuffSceneConfigVo>;
      
      public var dungeonDifficultyVos:Vector.<DungeonDifficultyVo>;
      
      public var buffRewardVos:Vector.<BuffRewardVo>;
      
      public var makeVos:Vector.<MakeVo>;
      
      public var signInTotalVos:Vector.<SignInTotalVo>;
      
      public var signInRewardVos:Vector.<SignInRewardVo>;
      
      public var noticeVos:Vector.<NoticeVo>;
      
      public var treasureOnlineVos:Vector.<TreasureOnlineVo>;
      
      public var tenWaterVos:Vector.<TenWaterVo>;
      
      public var smallHelpVos:Vector.<SmallHelpVo>;
      
      public var prayVos:Vector.<PrayVo>;
      
      public var landingRewardVos:Vector.<LandingRewardVo>;
      
      public var wingVos:Vector.<WingVo>;
      
      public var featherVos:Vector.<FeatherVo>;
      
      public var wingFacadeVos:Vector.<WingFacadeVo>;
      
      public var friendRequestVos:Vector.<FriendRequestVo>;
      
      public var npcChangeVos:Vector.<NpcChangeVo>;
      
      public var midAutumnVos:Vector.<MidAutumnVo>;
      
      public var collectVos:Vector.<CollectVo>;
      
      public var woodShopVos:Vector.<WoodShopVo>;
      
      public var qualityColorVos:Vector.<QualityColorVo>;
      
      public var achievementVos:Vector.<AchievementVo>;
      
      public var propGiftVos:Vector.<PropGiftVo>;
      
      public var gridVos:Vector.<GridVo>;
      
      public var gridEventsVos:Vector.<GridEventsVo>;
      
      private var _shipEquVec:Vector.<ShipEquConfigVO> = new Vector.<ShipEquConfigVO>();
      
      public var DecorConfigVOVos:Vector.<DecorConfigVO>;
      
      public var timeGiftVos:Vector.<TimeGiftVo> = new Vector.<TimeGiftVo>();
      
      public var timeRepeatVos:Vector.<TimeRepeatVo> = new Vector.<TimeRepeatVo>();
      
      public var petTrainVos:Vector.<PetTrainVo> = new Vector.<PetTrainVo>();
      
      public var questionVos:Vector.<QuestionVo> = new Vector.<QuestionVo>();
      
      public var questionRewardVos:Vector.<QuestionRewardVo> = new Vector.<QuestionRewardVo>();
      
      public var groupVos:Vector.<GroupVo> = new Vector.<GroupVo>();
      
      public var dragonBoatVos:Vector.<DragonBoatVo> = new Vector.<DragonBoatVo>();
      
      public var integralGetVos:Vector.<IntegralGetVo> = new Vector.<IntegralGetVo>();
      
      public var blessVos:Vector.<BlessVo> = new Vector.<BlessVo>();
      
      public var landingReward07Vos:Vector.<LandingReward07Vo> = new Vector.<LandingReward07Vo>();
      
      public var rechargeAddVos:Vector.<RechargeAddVo> = new Vector.<RechargeAddVo>();
      
      public var fashionTransformVos:Vector.<FashionTransformVo> = new Vector.<FashionTransformVo>();
      
      public var milSoulVos:Vector.<MilSoulVo> = new Vector.<MilSoulVo>();
      
      public var teacherVos:Array = [];
      
      public var teacherConditionVos:Array = [];
      
      public var teacherRewardVos:Array = [];
      
      public var learnSkillVos:Array = [];
      
      public var unionReDevoteVos:Array = [];
      
      public var unionLowIndexVos:Array = [];
      
      public var toolTopIconVos:Array = [];
      
      public var livenessVos:Array = [];
      
      public var livenessRewardVos:Array = [];
      
      public var gemResolveVos:Array = [];
      
      public var dungeonRewardVos:Array = [];
      
      public var yuanXiaoGuessVos:Array = [];
      
      public var yuanXiaoVos:Array = [];
      
      public var chunjieVos:Array = [];
      
      public var dungeonThemeVos:Array = [];
      
      public var bodyLevVos:Array = [];
      
      public var bodyTrainVos:Array = [];
      
      public var swordVos:Array = [];
      
      public var swordLevVos:Array = [];
      
      public var swordTrainVos:Array = [];
      
      public var achievementRewardVos:Array = [];
      
      public var landingRewardOtherVos:Array = [];
      
      public var powerAttributeVos:Array = [];
      
      public var hideEquVos:Array = [];
      
      private var voDictionary:Dictionary;
      
      private var xmlDictionary:Dictionary;
      
      private var jsonDictionary:Object;
      
      private var classDictionary:Dictionary;
      
      private var cjVo:ChunjieVo;
      
      public function ItemVoManager()
      {
         super();
      }
      
      public static function getIns() : ItemVoManager
      {
         return Singleton.getIns(ItemVoManager);
      }
      
      public function initJson(param1:Dictionary, param2:Boolean) : void
      {
         if(!param1["ZhouYin.xml"])
         {
            param1["ZhouYin.xml"] = (<RECORDS>
              <RECORD>
                <id>930001001</id>
                <name>慈悲菩提咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930001001</originalZhouYinId>
                <type>1</type>
                <series>1</series>
                <nextZhouYin>930001002</nextZhouYin>
                <lv>1</lv>
                <roleConditions>0</roleConditions>
                <quality>0</quality>
                <hpMax>0</hpMax>
                <mpMax>33</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0</dodge>
                <critical>0</critical>
                <toughness>0</toughness>
                <lucky>2</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>1</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>32066</buffSceneId>
                <skillId>9300100</skillId>
                <skill_isInSkillRange>0</skill_isInSkillRange>
                <skill_initCd>0</skill_initCd>
                <resourceId>6470</resourceId>
                <itemId>144000010</itemId>
                <num>1</num>
                <describe>掉宝率加成5%</describe>
                <flashUrl>930001001.swf</flashUrl>
                <order>1</order>
                <icon>930001001.png</icon>
                <icon1>930001001_1.png</icon1>
                <describe2>使用菩提之心激活，菩提之心可在仙果商店兑换或商城购买</describe2>
              </RECORD>
              <RECORD>
                <id>930001002</id>
                <name>慈悲菩提咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930001001</originalZhouYinId>
                <type>1</type>
                <series>1</series>
                <nextZhouYin>930001003</nextZhouYin>
                <lv>2</lv>
                <roleConditions>0</roleConditions>
                <quality>1</quality>
                <hpMax>0</hpMax>
                <mpMax>54</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0</dodge>
                <critical>0</critical>
                <toughness>0</toughness>
                <lucky>3</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>2</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>32067</buffSceneId>
                <skillId>9300100</skillId>
                <skill_isInSkillRange>0</skill_isInSkillRange>
                <skill_initCd>0</skill_initCd>
                <resourceId>6470</resourceId>
                <itemId>144100024</itemId>
                <num>1</num>
                <describe>掉宝率加成8%</describe>
                <flashUrl>930001001.swf</flashUrl>
                <order>1</order>
                <icon>930001001.png</icon>
                <icon1>930001001_1.png</icon1>
                <describe2>使用菩提灵心激活，菩提灵心由3个菩提之心合成可得</describe2>
              </RECORD>
              <RECORD>
                <id>930001003</id>
                <name>慈悲菩提咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930001001</originalZhouYinId>
                <type>1</type>
                <series>1</series>
                <nextZhouYin>930001004</nextZhouYin>
                <lv>3</lv>
                <roleConditions>0</roleConditions>
                <quality>2</quality>
                <hpMax>0</hpMax>
                <mpMax>143</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0</dodge>
                <critical>0</critical>
                <toughness>0</toughness>
                <lucky>4</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>3</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>32068</buffSceneId>
                <skillId>9300100</skillId>
                <skill_isInSkillRange>0</skill_isInSkillRange>
                <skill_initCd>0</skill_initCd>
                <resourceId>6470</resourceId>
                <itemId>144200023</itemId>
                <num>1</num>
                <describe>掉宝率加成11%</describe>
                <flashUrl>930001001.swf</flashUrl>
                <order>1</order>
                <icon>930001001.png</icon>
                <icon1>930001001_1.png</icon1>
                <describe2>使用菩提禅心激活，菩提禅心由3个菩提灵心合成可得</describe2>
              </RECORD>
              <RECORD>
                <id>930001004</id>
                <name>慈悲菩提咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930001001</originalZhouYinId>
                <type>1</type>
                <series>1</series>
                <nextZhouYin>-1</nextZhouYin>
                <lv>4</lv>
                <roleConditions>0</roleConditions>
                <quality>3</quality>
                <hpMax>0</hpMax>
                <mpMax>271</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0</dodge>
                <critical>0</critical>
                <toughness>0</toughness>
                <lucky>5</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>5</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>32069</buffSceneId>
                <skillId>9300100</skillId>
                <skill_isInSkillRange>0</skill_isInSkillRange>
                <skill_initCd>0</skill_initCd>
                <resourceId>6470</resourceId>
                <itemId>144300018</itemId>
                <num>1</num>
                <describe>掉宝率加成15%</describe>
                <flashUrl>930001001.swf</flashUrl>
                <order>1</order>
                <icon>930001001.png</icon>
                <icon1>930001001_1.png</icon1>
                <describe2>使用菩提慧心激活，菩提慧心由3个菩提禅心合成可得</describe2>
              </RECORD>
              <RECORD>
                <id>930002001</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930002001</originalZhouYinId>
                <type>1</type>
                <series>2</series>
                <nextZhouYin>930002002</nextZhouYin>
                <lv>1</lv>
                <roleConditions>0</roleConditions>
                <quality>1</quality>
                <hpMax>0</hpMax>
                <mpMax>67</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.03</dodge>
                <critical>0</critical>
                <toughness>0</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300200</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6606</resourceId>
                <itemId>144000012</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚之瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930002002</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930002001</originalZhouYinId>
                <type>1</type>
                <series>2</series>
                <nextZhouYin>930002003</nextZhouYin>
                <lv>2</lv>
                <roleConditions>0</roleConditions>
                <quality>2</quality>
                <hpMax>0</hpMax>
                <mpMax>108</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.04</dodge>
                <critical>0</critical>
                <toughness>0</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300210</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6606</resourceId>
                <itemId>144100026</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚明瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930002003</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930002001</originalZhouYinId>
                <type>1</type>
                <series>2</series>
                <nextZhouYin>930002004</nextZhouYin>
                <lv>3</lv>
                <roleConditions>0</roleConditions>
                <quality>3</quality>
                <hpMax>0</hpMax>
                <mpMax>285</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.05</dodge>
                <critical>0</critical>
                <toughness>0.05</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300220</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6606</resourceId>
                <itemId>144200025</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害和眩晕</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚怒瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930002004</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930002001</originalZhouYinId>
                <type>1</type>
                <series>2</series>
                <nextZhouYin>930002005</nextZhouYin>
                <lv>4</lv>
                <roleConditions>0</roleConditions>
                <quality>3</quality>
                <hpMax>4442</hpMax>
                <mpMax>542</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.06</dodge>
                <critical>0</critical>
                <toughness>0.06</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300300</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6607</resourceId>
                <itemId>144400014</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害和眩晕，并为敌人施加易伤效果</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚般若瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930002005</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930002001</originalZhouYinId>
                <type>1</type>
                <series>2</series>
                <nextZhouYin>930002006</nextZhouYin>
                <lv>5</lv>
                <roleConditions>0</roleConditions>
                <quality>4</quality>
                <hpMax>5875</hpMax>
                <mpMax>700</mpMax>
                <atk>587</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.07</dodge>
                <critical>0</critical>
                <toughness>0.07</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300310</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6607</resourceId>
                <itemId>144500003</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害和眩晕，并为敌人施加易伤效果</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚破障瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930002006</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>0</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930002001</originalZhouYinId>
                <type>1</type>
                <series>2</series>
                <nextZhouYin>-1</nextZhouYin>
                <lv>6</lv>
                <roleConditions>0</roleConditions>
                <quality>4</quality>
                <hpMax>7508</hpMax>
                <mpMax>878</mpMax>
                <atk>751</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.08</dodge>
                <critical>0</critical>
                <toughness>0.08</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>15</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300320</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6607</resourceId>
                <itemId>144500004</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害和眩晕，并为敌人施加易伤效果</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚劫火瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930003001</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>1</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930003001</originalZhouYinId>
                <type>1</type>
                <series>3</series>
                <nextZhouYin>930003002</nextZhouYin>
                <lv>1</lv>
                <roleConditions>0</roleConditions>
                <quality>1</quality>
                <hpMax>0</hpMax>
                <mpMax>67</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.03</dodge>
                <critical>0</critical>
                <toughness>0</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300200</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6606</resourceId>
                <itemId>144000012</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚之瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930003002</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>1</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930003001</originalZhouYinId>
                <type>1</type>
                <series>3</series>
                <nextZhouYin>930003003</nextZhouYin>
                <lv>2</lv>
                <roleConditions>0</roleConditions>
                <quality>2</quality>
                <hpMax>0</hpMax>
                <mpMax>108</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.04</dodge>
                <critical>0</critical>
                <toughness>0</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300210</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6606</resourceId>
                <itemId>144100026</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚明瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930003003</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>1</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930003001</originalZhouYinId>
                <type>1</type>
                <series>3</series>
                <nextZhouYin>930003004</nextZhouYin>
                <lv>3</lv>
                <roleConditions>0</roleConditions>
                <quality>3</quality>
                <hpMax>0</hpMax>
                <mpMax>285</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.05</dodge>
                <critical>0</critical>
                <toughness>0.05</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300220</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6606</resourceId>
                <itemId>144200025</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害和眩晕</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚怒瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930003004</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>1</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930003001</originalZhouYinId>
                <type>1</type>
                <series>3</series>
                <nextZhouYin>930003005</nextZhouYin>
                <lv>4</lv>
                <roleConditions>0</roleConditions>
                <quality>3</quality>
                <hpMax>4442</hpMax>
                <mpMax>542</mpMax>
                <atk>0</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.06</dodge>
                <critical>0</critical>
                <toughness>0.06</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300300</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6607</resourceId>
                <itemId>144400014</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害和眩晕，并为敌人施加易伤效果</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚般若瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930003005</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>1</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930003001</originalZhouYinId>
                <type>1</type>
                <series>3</series>
                <nextZhouYin>930003006</nextZhouYin>
                <lv>5</lv>
                <roleConditions>0</roleConditions>
                <quality>4</quality>
                <hpMax>5875</hpMax>
                <mpMax>700</mpMax>
                <atk>587</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.07</dodge>
                <critical>0</critical>
                <toughness>0.07</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>0</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300310</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6607</resourceId>
                <itemId>144500003</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害和眩晕，并为敌人施加易伤效果</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚破障瞳激活，超值礼包限时出售</describe2>
              </RECORD>
              <RECORD>
                <id>930003006</id>
                <name>忿怒无障明王咒印</name>
                <is2pShow>1</is2pShow>
                <itemType>zhouYin</itemType>
                <part>zhouYin</part>
                <originalZhouYinId>930003001</originalZhouYinId>
                <type>1</type>
                <series>3</series>
                <nextZhouYin>-1</nextZhouYin>
                <lv>6</lv>
                <roleConditions>0</roleConditions>
                <quality>4</quality>
                <hpMax>7508</hpMax>
                <mpMax>878</mpMax>
                <atk>751</atk>
                <phyDef>0</phyDef>
                <magRes>0</magRes>
                <reduceMagDef>0</reduceMagDef>
                <hit>0</hit>
                <dodge>0.08</dodge>
                <critical>0</critical>
                <toughness>0.08</toughness>
                <lucky>0</lucky>
                <guardian>0</guardian>
                <reHP>0</reHP>
                <reMP>15</reMP>
                <suckBlood>0</suckBlood>
                <backLash>0</backLash>
                <sprint>0</sprint>
                <buffSceneId>-1</buffSceneId>
                <skillId>9300320</skillId>
                <skill_isInSkillRange>1</skill_isInSkillRange>
                <skill_initCd>3000</skill_initCd>
                <resourceId>6607</resourceId>
                <itemId>144500004</itemId>
                <num>1</num>
                <describe>召唤明王法相，并对全屏范围的敌人造成伤害和眩晕，并为敌人施加易伤效果</describe>
                <flashUrl>930002001.swf</flashUrl>
                <order>1</order>
                <icon>930002001.png</icon>
                <icon1>930002001_1.png</icon1>
                <describe2>使用金刚劫火瞳激活，超值礼包限时出售</describe2>
              </RECORD>
            </RECORDS>
            )
            .toXMLString();
         }
         xmlDictionary = param1;
         if(param2)
         {
            jsonDictionary = param1;
         }
         voDictionary = new Dictionary();
         initClass();
      }
      
      private function initClass() : void
      {
         classDictionary = new Dictionary();
         classDictionary["Reward.xml"] = RewardVo;
         classDictionary["DailyTask.xml"] = DailyTaskVo;
         classDictionary["DailyTaskHelper.xml"] = DailyTaskHelperVo;
         classDictionary["DailyTaskSignIn.xml"] = DailyTaskSignInVo;
         classDictionary["DailyTaskReward.xml"] = DailyTaskRewardVo;
         classDictionary["CreateRole.xml"] = CreateRoleVo;
         classDictionary["SafeLev.xml"] = SafeLevVo;
         classDictionary["WardRobe.xml"] = WardRobeVo;
         classDictionary["FeedDog.xml"] = FeedDogVo;
         classDictionary["FeedDogHelp.xml"] = FeedDogHelpVo;
         classDictionary["HorseSkillLev.xml"] = HorseSkillLevVo;
         classDictionary["RedPacket.xml"] = RedPacketVo;
         classDictionary["CloudLadder.xml"] = CloudLadderVo;
         classDictionary["CloudLadderHelp.xml"] = CloudLadderHelpVo;
         classDictionary["CloudLadderHelp.xml"] = CloudLadderHelpVo;
         classDictionary["SoulResolve.xml"] = SoulResolveVo;
         classDictionary["SoulReset.xml"] = SoulResetVo;
         classDictionary["SoulRefine.xml"] = SoulRefineVo;
         classDictionary["SoulCompose.xml"] = SoulComposeVo;
         classDictionary["Soul.xml"] = SoulVo;
         classDictionary["Mail.xml"] = MailVo;
         classDictionary["SoulBead.xml"] = SoulBeadVo;
         classDictionary["SoulStone.xml"] = SoulStoneVo;
         classDictionary["MagicweaponEments.xml"] = MagicweaponEmentsVo;
         classDictionary["ShenyuWanted.xml"] = ShenyuWantedVo;
         classDictionary["SoulStone.xml"] = SoulStoneVo;
         classDictionary["DungeonThemeList.xml"] = DungeonThemeListVo;
         classDictionary["ReportMessage.xml"] = ReportMessageVo;
         classDictionary["HorseSoul.xml"] = HorseSoulVo;
         classDictionary["TeamHorse.xml"] = TeamHorseVo;
         classDictionary["TeamHorseHelp.xml"] = TeamHorseHelpVo;
         classDictionary["Chat.xml"] = ChatVo;
         classDictionary["UnionBossNew.xml"] = UnionBossNewVo;
         classDictionary["LevelBag.xml"] = LevelBagVo;
         classDictionary["ChongYangHelp.xml"] = ChongYangHelpVo;
         classDictionary["EquipmentEvolve.xml"] = EquipmentEvolveVo;
         classDictionary["HorseEquipmentBuff.xml"] = HorseEquipmentBuffVo;
         classDictionary["RoleChangeId.xml"] = RoleChangeIdVo;
         classDictionary["Activity.xml"] = ActivityVo;
         classDictionary["ComposeSeed.xml"] = ComposeSeedVo;
         classDictionary["PetEquipDrop.xml"] = PetEquipDropVo;
         classDictionary["Fish.xml"] = FishVo;
         classDictionary["ItemResolve.xml"] = ItemResolveVo;
         classDictionary["ActivityTask.xml"] = ActivityTaskVo;
         classDictionary["PetCollect.xml"] = PetCollectVo;
         classDictionary["RechargeActivity.xml"] = RechargeActivityVo;
         classDictionary["YiPan.xml"] = YiPanVo;
         classDictionary["ZhouYin.xml"] = ZhouYinVo;
         classDictionary["SwordYi.xml"] = SwordYiVo;
         classDictionary["SwordShi.xml"] = SwordShiVo;
         classDictionary["SwordYiZhuanJing.xml"] = SwordYiZhuanJingVo;
         classDictionary["YiPanTransform.xml"] = YiPanTransformVo;
         classDictionary["OpenPack.xml"] = OpenPackVo;
         classDictionary["MagicweaponItemDrop.xml"] = MagicweaponItemDropVo;
         classDictionary["ComposeTogether.xml"] = ComposeTogetherVo;
         classDictionary["LevelEquity.xml"] = LevelEquityVo;
         classDictionary["OldPlayerReturn.xml"] = OldPlayerReturnVo;
         classDictionary["Mall.xml"] = MallVo;
         classDictionary["DungeonTreasure.xml"] = DungeonTreasureVo;
         classDictionary["MagicweaponResetLucky.xml"] = MagicweaponResetLuckyVo;
         classDictionary["FeatherAdvance.xml"] = FeatherAdvanceVo;
         classDictionary["Feather.xml"] = FeatherVo;
         classDictionary["HelpTip.xml"] = HelpTipVo;
         classDictionary["Title.xml"] = TitleVo;
         classDictionary["FastBuy.xml"] = FastBuyVo;
         classDictionary["DiZangZhiYuan.xml"] = DiZangZhiYuanVo;
         classDictionary["LandingReward15.xml"] = LandingReward15Vo;
         classDictionary["LandingReward15Helper.xml"] = LandingReward15HelperVo;
         classDictionary["SummerSurfing.xml"] = SummerSurfingVO;
         classDictionary["PanTaoHelp.xml"] = PanTaoHelpVo;
         classDictionary["ModuleNotice.xml"] = ModuleNoticeVo;
         classDictionary["EquipmentPromoteType.xml"] = EquipmentPromoteTypeVo;
         classDictionary["PropExchange.xml"] = PropExchangeVo;
         classDictionary["NeZhaNew.xml"] = NeZhaNewVo;
         classDictionary["WalkNumber.xml"] = WalkNumberVo;
      }
      
      public function getResourceIdById(param1:int) : int
      {
         if(getPropVoById(param1))
         {
            return getPropVoById(param1).resourceId;
         }
         if(getEquipmentVoById(param1))
         {
            return getEquipmentVoById(param1).resourceId;
         }
         if(getFashionVoById(param1))
         {
            return getFashionVoById(param1).resourceId;
         }
         if(getMagicweaponVoById(param1))
         {
            return getMagicweaponVoById(param1).resourceId;
         }
         if(getTitleVoById(param1))
         {
            return getTitleVoById(param1).resourceId;
         }
         if(getWingVoById(param1))
         {
            return getWingVoById(param1).resourceId;
         }
         if(getWingFacadeVoById(param1))
         {
            return getWingFacadeVoById(param1).resourceId;
         }
         if(getDecorById(param1))
         {
            return getDecorById(param1).resourceId;
         }
         if(getSoulVoById(param1))
         {
            return getSoulVoById(param1).resourceId;
         }
         if(getSoulBeadVoById(param1))
         {
            return getSoulBeadVoById(param1).resourceId;
         }
         if(getYiPanVoById(param1))
         {
            return getYiPanVoById(param1).resourceId;
         }
         return 1;
      }
      
      public function getPropVoById(param1:int) : PropVo
      {
         var _loc3_:PropVo = null;
         var _loc2_:int = 0;
         if(_propVoDic == null)
         {
            _propVoDic = new Dictionary();
            _loc2_ = 0;
            while(_loc2_ < propVos.length)
            {
               _loc3_ = propVos[_loc2_];
               if(_propVoDic[_loc3_.id] == null)
               {
                  _propVoDic[_loc3_.id] = _loc3_;
               }
               _loc2_++;
            }
         }
         _loc3_ = _propVoDic[param1];
         if(!_loc3_)
         {
            _loc3_ = ItemProxy.getPropVoById(param1);
            if(_loc3_)
            {
               _propVoDic[_loc3_.id] = _loc3_;
               propVos.push(_loc3_);
            }
         }
         return _loc3_;
      }
      
      public function getPropsVoByType(param1:int) : Vector.<PropVo>
      {
         var _loc2_:Vector.<PropVo> = new Vector.<PropVo>();
         for each(var _loc3_ in _propVoDic)
         {
            if(_loc3_.propType == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function getEquipmentVoById(param1:int) : EquipmentVo
      {
         var _loc3_:EquipmentVo = null;
         var _loc2_:int = 0;
         if(_equipmentVoDic == null)
         {
            _equipmentVoDic = new Dictionary();
            _loc2_ = 0;
            while(_loc2_ < equipmentVos.length)
            {
               _loc3_ = equipmentVos[_loc2_];
               if(_equipmentVoDic[_loc3_.id] == null)
               {
                  _equipmentVoDic[_loc3_.id] = _loc3_;
               }
               _loc2_++;
            }
         }
         _loc3_ = _equipmentVoDic[param1];
         if(!_loc3_)
         {
            _loc3_ = ItemProxy.getEquipmentVoById(param1);
            if(_loc3_)
            {
               equipmentVos.push(_loc3_);
               _equipmentVoDic[param1] = _loc3_;
            }
         }
         return _loc3_;
      }
      
      public function getFashionVoById(param1:int) : FashionVo
      {
         var _loc3_:FashionVo = null;
         var _loc2_:int = 0;
         if(_fashionDic == null)
         {
            _fashionDic = new Dictionary();
            _loc2_ = 0;
            while(_loc2_ < fashionVos.length)
            {
               _loc3_ = fashionVos[_loc2_];
               if(_fashionDic[_loc3_.id] == null)
               {
                  _fashionDic[_loc3_.id] = _loc3_;
               }
               _loc2_++;
            }
         }
         _loc3_ = _fashionDic[param1];
         if(!_loc3_)
         {
            _loc3_ = ItemProxy.getFashionVoById(param1);
            if(_loc3_)
            {
               _fashionDic[param1] = _loc3_;
            }
         }
         return _loc3_;
      }
      
      public function getMagicweaponVoById(param1:int) : MagicweaponVo
      {
         var _loc3_:MagicweaponVo = null;
         var _loc2_:int = 0;
         if(_magicweaponDic == null)
         {
            _magicweaponDic = new Dictionary();
            _loc2_ = 0;
            while(_loc2_ < magicweaponVos.length)
            {
               _loc3_ = magicweaponVos[_loc2_];
               if(_magicweaponDic[_loc3_.id] == null)
               {
                  _magicweaponDic[_loc3_.id] = _loc3_;
               }
               _loc2_++;
            }
         }
         return _magicweaponDic[param1];
      }
      
      public function getTitleVoById(param1:int) : TitleVo
      {
         var _loc3_:TitleVo = null;
         var _loc2_:int = 0;
         if(_titleDic == null)
         {
            _titleDic = new Dictionary();
            _loc2_ = 0;
            while(_loc2_ < titleVos.length)
            {
               _loc3_ = titleVos[_loc2_];
               if(_titleDic[_loc3_.id] == null)
               {
                  _titleDic[_loc3_.id] = _loc3_;
               }
               _loc2_++;
            }
         }
         _loc3_ = _titleDic[param1];
         if(!_loc3_)
         {
            _loc3_ = ItemProxy.getTitleVoById(param1);
            if(_loc3_)
            {
               titleVos.push(_loc3_);
               _titleDic[param1] = _loc3_;
            }
         }
         return _loc3_;
      }
      
      public function getPropItemType(param1:int) : String
      {
         var _loc3_:int = int(param1.toString().substr(0,1));
         var _loc2_:String = "未命名";
         if(_loc3_ == 1)
         {
            _loc2_ = "item";
         }
         else if(_loc3_ == 2)
         {
            _loc2_ = "equipment";
         }
         else if(_loc3_ == 3)
         {
            _loc2_ = "fashion";
         }
         else if(_loc3_ == 4)
         {
            _loc2_ = "amulet";
         }
         else if(_loc3_ == 6)
         {
            _loc2_ = "feather";
         }
         else if(_loc3_ == 7)
         {
            _loc2_ = "soul";
         }
         else if(_loc3_ == 8)
         {
            _loc2_ = "soulBead";
         }
         else
         {
            var _loc4_:* = param1.toString().substr(0,2);
            if("91" === _loc4_)
            {
               _loc2_ = "yiPan";
            }
         }
         return _loc2_;
      }
      
      public function getPropName(param1:int) : String
      {
         return String(getPropAttribute(param1,"name"));
      }
      
      public function getPropPrice(param1:int) : int
      {
         return int(getPropAttribute(param1,"price"));
      }
      
      public function getPropQuality(param1:int, param2:int = 1) : int
      {
         var _loc3_:int = int(getPropAttribute(param1,"quality"));
         if(_loc3_ > 1000)
         {
            return _loc3_;
         }
         if(_loc3_ == 10)
         {
            return _loc3_;
         }
         return int(String(_loc3_).substr(0,param2));
      }
      
      public function getPropPart(param1:int) : String
      {
         var _loc2_:String = String(getPropAttribute(param1,"part"));
         switch(_loc2_)
         {
            case "weaponMo":
               return "weapon";
            case "weaponTwoMo":
               return "weaponTwo";
            case "armorMo":
               return "armor";
            case "ornamentMo":
               return "ornament";
            default:
               return _loc2_;
         }
      }
      
      public function getPropPropType(param1:int) : int
      {
         var _loc2_:int = -1;
         if(getPropVoById(param1))
         {
            _loc2_ = int(getPropAttribute(param1,"propType"));
         }
         return _loc2_;
      }
      
      public function getPropClass(param1:int) : int
      {
         return int(param1.toString().substr(0,1));
      }
      
      public function getPropAttribute(param1:int, param2:String) : Object
      {
         var _loc3_:Object = null;
         var _loc4_:int = int(param1.toString().substr(0,1));
         if(_loc4_ == 1)
         {
            if(getPropVoById(param1))
            {
               _loc3_ = getPropVoById(param1)[param2];
            }
         }
         else if(_loc4_ == 2)
         {
            if(getEquipmentVoById(param1))
            {
               _loc3_ = getEquipmentVoById(param1)[param2];
            }
         }
         else if(_loc4_ == 3)
         {
            if(getFashionVoById(param1))
            {
               _loc3_ = getFashionVoById(param1)[param2];
            }
         }
         else if(_loc4_ == 4)
         {
            if(getMagicweaponVoById(param1))
            {
               _loc3_ = getMagicweaponVoById(param1)[param2];
            }
         }
         else if(_loc4_ == 5)
         {
            if(getTitleVoById(param1))
            {
               _loc3_ = getTitleVoById(param1)[param2];
            }
         }
         else if(_loc4_ == 6)
         {
            if(getWingVoById(param1))
            {
               _loc3_ = getWingVoById(param1)[param2];
            }
            if(getFeatherVoById(param1) && getFeatherVoById(param1).hasOwnProperty(param2))
            {
               _loc3_ = getFeatherVoById(param1)[param2];
            }
         }
         else if(_loc4_ == 7)
         {
            if(getConfigVoById(param1,"Soul.xml"))
            {
               _loc3_ = getConfigVoById(param1,"Soul.xml")[param2];
            }
         }
         else if(_loc4_ == 8)
         {
            if(getConfigVoById(param1,"SoulBead.xml"))
            {
               _loc3_ = getConfigVoById(param1,"SoulBead.xml")[param2];
            }
         }
         else
         {
            switch(param1.toString().substr(0,2))
            {
               case "91":
                  if(getConfigVoById(param1,"YiPan.xml"))
                  {
                     _loc3_ = getConfigVoById(param1,"YiPan.xml")[param2];
                  }
                  break;
               case "93":
                  if(getConfigVoById(param1,"ZhouYin.xml"))
                  {
                     _loc3_ = getConfigVoById(param1,"ZhouYin.xml")[param2];
                  }
            }
         }
         return _loc3_;
      }
      
      public function getExpVoByLevel(param1:int) : EXPVo
      {
         var _loc3_:EXPVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < expVos.length)
         {
            _loc3_ = expVos[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getHorseExpVoByLevel(param1:int) : HorseExpVo
      {
         var _loc3_:HorseExpVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < horseExpVos.length)
         {
            _loc3_ = horseExpVos[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getLevelByHorseExp(param1:Number) : int
      {
         var _loc3_:int = 0;
         var _loc2_:EXPVo = null;
         _loc3_ = 0;
         while(_loc3_ < horseExpVos.length)
         {
            _loc2_ = horseExpVos[_loc3_];
            if(_loc2_.upgradeEXP > param1)
            {
               break;
            }
            _loc3_++;
         }
         return _loc2_.id;
      }
      
      public function getRewardById(param1:int) : RewardVo
      {
         var _loc4_:int = 0;
         var _loc3_:RewardVo = null;
         _loc4_ = 0;
         while(_loc4_ < rewardVos.length)
         {
            _loc3_ = rewardVos[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         var _loc2_:RewardVo = ItemProxy.getRewardById(param1);
         if(_loc2_)
         {
            rewardVos.push(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function getActivityById(param1:int) : ActivityVo
      {
         var _loc4_:int = 0;
         var _loc3_:ActivityVo = null;
         _loc4_ = 0;
         while(_loc4_ < activityVos.length)
         {
            _loc3_ = activityVos[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         var _loc2_:ActivityVo = ItemProxy.getActivityVoById(param1);
         if(_loc2_)
         {
            activityVos.push(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function getTipsContentById(param1:int) : String
      {
         var _loc3_:int = 0;
         var _loc2_:TipsVo = null;
         _loc3_ = 0;
         while(_loc3_ < tipsVos.length)
         {
            _loc2_ = tipsVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_.contentText;
            }
            _loc3_++;
         }
         _loc2_ = ItemProxy.getTipsVoById(param1);
         if(_loc2_)
         {
            tipsVos.push(_loc2_);
            return _loc2_.contentText;
         }
         return "暂无TIPS配置" + param1;
      }
      
      public function getTipReplaces(param1:int, param2:Array) : String
      {
         var _loc3_:String = getTipsContentById(param1);
         return getContentAndReplaces(_loc3_,param2);
      }
      
      public function getTipReplace(param1:int, param2:*) : String
      {
         var _loc3_:String = getTipsContentById(param1);
         return _loc3_.replace("num",param2);
      }
      
      public function getContentAndReplaces(param1:String, param2:Array) : String
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_ = param2[_loc4_];
            param1 = param1.replace("num",_loc3_);
            _loc4_++;
         }
         return param1;
      }
      
      public function getTipsVoById(param1:int) : TipsVo
      {
         var _loc3_:int = 0;
         var _loc2_:TipsVo = null;
         _loc3_ = 0;
         while(_loc3_ < tipsVos.length)
         {
            _loc2_ = tipsVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         _loc2_ = ItemProxy.getTipsVoById(param1);
         if(_loc2_)
         {
            tipsVos.push(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function getBuffSceneConfigVoById(param1:int) : BuffSceneConfigVo
      {
         var _loc4_:int = 0;
         var _loc3_:BuffSceneConfigVo = null;
         _loc4_ = 0;
         while(_loc4_ < buffSceneVos.length)
         {
            _loc3_ = buffSceneVos[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         var _loc2_:BuffSceneConfigVo = ItemProxy.getBuffSceneVoById(param1);
         if(_loc2_)
         {
            buffSceneVos.push(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function getDungeonDifficultyVoById(param1:int) : DungeonDifficultyVo
      {
         var _loc3_:int = 0;
         var _loc2_:DungeonDifficultyVo = null;
         _loc3_ = 0;
         while(_loc3_ < dungeonDifficultyVos.length)
         {
            _loc2_ = dungeonDifficultyVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getBuffRewardVoById(param1:int) : BuffRewardVo
      {
         var _loc3_:int = 0;
         var _loc2_:BuffRewardVo = null;
         _loc3_ = 0;
         while(_loc3_ < buffRewardVos.length)
         {
            _loc2_ = buffRewardVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getFashionSuitVoById(param1:int) : FashionSuitVo
      {
         var _loc4_:int = 0;
         var _loc3_:FashionSuitVo = null;
         _loc4_ = 0;
         while(_loc4_ < fashionSuitVos.length)
         {
            _loc3_ = fashionSuitVos[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         var _loc2_:FashionSuitVo = ItemProxy.getFashionSuitVoById(param1);
         if(_loc2_)
         {
            fashionSuitVos.push(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function getMakeVoById(param1:int) : MakeVo
      {
         var _loc3_:int = 0;
         var _loc2_:MakeVo = null;
         _loc3_ = 0;
         while(_loc3_ < makeVos.length)
         {
            _loc2_ = makeVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getHorseEquRefineVoById(param1:int) : HorseEquRefineVo
      {
         var _loc3_:int = 0;
         var _loc2_:HorseEquRefineVo = null;
         _loc3_ = 0;
         while(_loc3_ < horseEquRefineVos.length)
         {
            _loc2_ = horseEquRefineVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getSignInRewardVoById(param1:int) : SignInRewardVo
      {
         var _loc3_:int = 0;
         var _loc2_:SignInRewardVo = null;
         _loc3_ = 0;
         while(_loc3_ < signInRewardVos.length)
         {
            _loc2_ = signInRewardVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getSignInTotalVoById(param1:int) : SignInTotalVo
      {
         var _loc3_:int = 0;
         var _loc2_:SignInTotalVo = null;
         _loc3_ = 0;
         while(_loc3_ < signInTotalVos.length)
         {
            _loc2_ = signInTotalVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getTreasureOnlineVoByDay(param1:int) : TreasureOnlineVo
      {
         var _loc3_:int = 0;
         var _loc2_:TreasureOnlineVo = null;
         _loc3_ = 0;
         while(_loc3_ < treasureOnlineVos.length)
         {
            _loc2_ = treasureOnlineVos[_loc3_];
            if(_loc2_.day == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getTenWaterVoById(param1:int) : TenWaterVo
      {
         var _loc3_:int = 0;
         var _loc2_:TenWaterVo = null;
         _loc3_ = 0;
         while(_loc3_ < tenWaterVos.length)
         {
            _loc2_ = tenWaterVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getSmallHelpVoByName(param1:String) : SmallHelpVo
      {
         var _loc3_:int = 0;
         var _loc2_:SmallHelpVo = null;
         _loc3_ = 0;
         while(_loc3_ < smallHelpVos.length)
         {
            _loc2_ = smallHelpVos[_loc3_];
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getWingVoById(param1:int) : WingVo
      {
         var _loc3_:int = 0;
         var _loc2_:WingVo = null;
         _loc3_ = 0;
         while(_loc3_ < wingVos.length)
         {
            _loc2_ = wingVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getFeatherVoById(param1:int) : FeatherVo
      {
         var _loc3_:int = 0;
         var _loc2_:FeatherVo = null;
         _loc3_ = 0;
         while(_loc3_ < featherVos.length)
         {
            _loc2_ = featherVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getSoulVoById(param1:int) : SoulVo
      {
         return getConfigVoById(param1,"Soul.xml") as SoulVo;
      }
      
      public function getSoulBeadVoById(param1:int) : SoulBeadVo
      {
         return getConfigVoById(param1,"SoulBead.xml") as SoulBeadVo;
      }
      
      public function getYiPanVoById(param1:int) : YiPanVo
      {
         return getConfigVoById(param1,"YiPan.xml") as YiPanVo;
      }
      
      public function getWingFacadeVoById(param1:int) : WingFacadeVo
      {
         var _loc3_:int = 0;
         var _loc2_:WingFacadeVo = null;
         _loc3_ = 0;
         while(_loc3_ < wingFacadeVos.length)
         {
            _loc2_ = wingFacadeVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getCollectVoById(param1:int) : CollectVo
      {
         var _loc3_:int = 0;
         var _loc2_:CollectVo = null;
         _loc3_ = 0;
         while(_loc3_ < collectVos.length)
         {
            _loc2_ = collectVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getNpcChangeVoById(param1:int) : NpcChangeVo
      {
         var _loc3_:int = 0;
         var _loc2_:NpcChangeVo = null;
         _loc3_ = 0;
         while(_loc3_ < npcChangeVos.length)
         {
            _loc2_ = npcChangeVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getMidAutumnVoById(param1:int) : MidAutumnVo
      {
         var _loc3_:int = 0;
         var _loc2_:MidAutumnVo = null;
         _loc3_ = 0;
         while(_loc3_ < midAutumnVos.length)
         {
            _loc2_ = midAutumnVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function addShipEqu(param1:ShipEquConfigVO) : void
      {
         _shipEquVec.push(param1);
      }
      
      public function getShipEquById(param1:int) : ShipEquConfigVO
      {
         for each(var _loc2_ in _shipEquVec)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getDecorById(param1:int) : DecorConfigVO
      {
         for each(var _loc2_ in DecorConfigVOVos)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getWoodShopVoById(param1:int) : WoodShopVo
      {
         for each(var _loc2_ in woodShopVos)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getQualityColorVoByName(param1:String) : QualityColorVo
      {
         var _loc3_:int = 0;
         var _loc2_:QualityColorVo = null;
         _loc3_ = 0;
         while(_loc3_ < qualityColorVos.length)
         {
            _loc2_ = qualityColorVos[_loc3_];
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getPropGiftById(param1:int) : PropGiftVo
      {
         var _loc3_:int = 0;
         var _loc2_:PropGiftVo = null;
         _loc3_ = 0;
         while(_loc3_ < propGiftVos.length)
         {
            _loc2_ = propGiftVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getQuestionId(param1:int) : QuestionVo
      {
         var _loc3_:int = 0;
         var _loc2_:QuestionVo = null;
         _loc3_ = 0;
         while(_loc3_ < questionVos.length)
         {
            _loc2_ = questionVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getQuestionRewardId(param1:int) : QuestionRewardVo
      {
         var _loc3_:int = 0;
         var _loc2_:QuestionRewardVo = null;
         _loc3_ = 0;
         while(_loc3_ < questionRewardVos.length)
         {
            _loc2_ = questionRewardVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getBodyLevId(param1:int) : BodyLevVo
      {
         var _loc3_:int = 0;
         var _loc2_:BodyLevVo = null;
         _loc3_ = 0;
         while(_loc3_ < bodyLevVos.length)
         {
            _loc2_ = bodyLevVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getBodyTrainId(param1:int) : BodyTrainVo
      {
         var _loc3_:int = 0;
         var _loc2_:BodyTrainVo = null;
         _loc3_ = 0;
         while(_loc3_ < bodyTrainVos.length)
         {
            _loc2_ = bodyTrainVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getEquipById(param1:int) : String
      {
         if(getMagicweaponVoById(param1))
         {
            return getMagicweaponVoById(param1).name;
         }
         if(getEquipmentVoById(param1))
         {
            return getEquipmentVoById(param1).name;
         }
         if(getPropVoById(param1))
         {
            return getPropVoById(param1).name;
         }
         return "";
      }
      
      public function getSwordVoById(param1:Number) : SwordVo
      {
         var _loc3_:int = 0;
         var _loc2_:SwordVo = null;
         _loc3_ = 0;
         while(_loc3_ < swordVos.length)
         {
            _loc2_ = swordVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getSwordLevVoById(param1:Number) : SwordLevVo
      {
         var _loc3_:int = 0;
         var _loc2_:SwordLevVo = null;
         _loc3_ = 0;
         while(_loc3_ < swordLevVos.length)
         {
            _loc2_ = swordLevVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getSwordTrainVoById(param1:int) : SwordTrainVo
      {
         var _loc3_:int = 0;
         var _loc2_:SwordTrainVo = null;
         _loc3_ = 0;
         while(_loc3_ < swordTrainVos.length)
         {
            _loc2_ = swordTrainVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function hasConfigVoById(param1:*, param2:String = null) : Boolean
      {
         var _loc3_:String = xmlDictionary[param2];
         return _loc3_.search(param1) >= 0;
      }
      
      public function getConfigVoById(param1:*, param2:String = null) : Object
      {
         return createVo(param2,param1);
      }
      
      public function getConfigVosByKey(param1:String) : Array
      {
         var _loc4_:Array = [];
         this.createVo(param1,0);
         var _loc2_:Object = voDictionary[param1];
         for(var _loc3_ in _loc2_)
         {
            _loc4_.push(_loc2_[_loc3_]);
         }
         return _loc4_;
      }
      
      public function createVo(param1:String, param2:*) : VoBasic
      {
         var _loc7_:* = null;
         var _loc9_:VoBasic = null;
         var _loc8_:XML = null;
         var _loc4_:Object = this.xmlDictionary[param1];
         var _loc3_:Dictionary = voDictionary[param1];
         if(!jsonDictionary)
         {
            if(_loc3_ == null)
            {
               _loc3_ = new Dictionary();
               _loc8_ = new XML(_loc4_);
               for each(var _loc5_ in _loc8_.RECORD)
               {
                  _loc9_ = new classDictionary[param1]();
                  _loc9_.buildFormXML(_loc5_);
                  _loc3_[_loc9_["id"]] = _loc9_;
               }
               voDictionary[param1] = _loc3_;
            }
         }
         else
         {
            _loc4_ = this.xmlDictionary[param1];
            if(_loc3_ == null)
            {
               _loc3_ = new Dictionary();
               voDictionary[param1] = _loc3_;
            }
            if(param2 == 0)
            {
               for each(var _loc6_ in _loc4_)
               {
                  _loc9_ = new classDictionary[param1]();
                  _loc9_.buildFormXML(_loc6_);
                  _loc3_[_loc9_["id"]] = _loc9_;
               }
            }
            else
            {
               _loc9_ = new classDictionary[param1]();
               _loc9_.buildFormXML(_loc4_[param2]);
               _loc3_[_loc9_["id"]] = _loc9_;
            }
         }
         return _loc3_[param2];
      }
      
      public function get chunjieVo() : ChunjieVo
      {
         if(cjVo == null)
         {
            cjVo = ItemVoManager.getIns().chunjieVos[0];
         }
         return cjVo;
      }
      
      public function getLevelById(param1:int) : LevelConfigVO
      {
         return LevelModelManager.getIns().getLevelByID(param1);
      }
      
      public function levelIsPassById(param1:int) : Boolean
      {
         return getLevelById(param1).passNum > 0;
      }
   }
}

