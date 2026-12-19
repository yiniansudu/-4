package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import flash.display.Sprite;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import models.proxys.ModuleInitDataProxy;
   import modules.MediatorBasic;
   import modules.ModuleBasic;
   import modules.activityAlone.ActivityAloneMediator;
   import modules.antiAddiction.AntiAddictionMediator;
   import modules.backPack.BackPackMediator;
   import modules.backPack.BackPackModule;
   import modules.batch.BatchMediator;
   import modules.cloudLadder.CloudLadderMediator;
   import modules.createTeam.CreateTeamMediator;
   import modules.dailyTask.DailyTaskMediator;
   import modules.dailyTask.DailyTaskModule;
   import modules.diZangZhiYuan.DiZangZhiYuanMediator;
   import modules.double11.Double11Mediator;
   import modules.doubleNinthDay.DoubleNinthDayMediator;
   import modules.fishing.FishingMediator;
   import modules.gameLive.GameLiveMediator;
   import modules.gameLive.GameLiveModule;
   import modules.gameover.GameOverMediator;
   import modules.gameover.GameOverModule;
   import modules.giftBag.GiftBagMediator;
   import modules.helpTip.HelpTipMediator;
   import modules.horseCollect.HorseCollectMediator;
   import modules.jobRank.JobRankMediator;
   import modules.landingReward15.LandingReward15Mediator;
   import modules.levelBag.LevelBagMediator;
   import modules.loginReward.LoginRewardMediator;
   import modules.magicweaponItemDrop.MagicweaponItemDropMediator;
   import modules.mail.MailMediator;
   import modules.midAutumnMc.MidAutumnMcMediator;
   import modules.moduleNotice.ModuleNoticeMediator;
   import modules.neZhaNew.NeZhaNewMediator;
   import modules.oldPlayer.OldPlayerMediator;
   import modules.panTao.PanTaoMediator;
   import modules.personalShow.PersonalShowMediator;
   import modules.petCollect.PetCollectMediator;
   import modules.petEquipDrop.PetEquipDropMediator;
   import modules.propExchange.PropExchangeMediator;
   import modules.rechargeGift.RechargeGiftMediator;
   import modules.redPacket.RedPacketMediator;
   import modules.redPacketTwo.RedPacketTwoMediator;
   import modules.reportMessage.ReportMessageMediator;
   import modules.soul.SoulMediator;
   import modules.soulMap.SoulMapMediator;
   import modules.summerSurfing.SummerSurfingMediator;
   import modules.tiShenTuJian.TiShenTuJianMediator;
   import modules.treeDay.TreeDayMediator;
   import modules.utils.Unify;
   import modules.vip2.Vip2Mediator;
   import modules.walkNumber.WalkNumberMediator;
   import modules.wardRobe.WardRobeMediator;
   import modules.yuanXiao.YuanXiaoMediator;
   import modules.yuanXiao.YuanXiaoModule;
   import modules.zhouYin.ZhouYinMediator;
   import modules.zhouYinProp.ZhouYinPropMediator;
   import org.moon.basic.BasicUI;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateModuleCmd extends UICommnd
   {
      
      private var module:ModuleBasic;
      
      private var mediator:MediatorBasic;
      
      private var assetName:String;
      
      private var className:String;
      
      private var initData:Object = {};
      
      private var proxy:ModuleInitDataProxy;
      
      private var mask:Sprite;
      
      public function CreateModuleCmd()
      {
         initClass();
         super();
      }
      
      private function initClass() : void
      {
         BackPackMediator;
         BackPackModule;
         GameOverMediator;
         GameOverModule;
         YuanXiaoMediator;
         YuanXiaoModule;
         GameLiveMediator;
         GameLiveModule;
         DailyTaskMediator;
         DailyTaskModule;
         GiftBagMediator;
         AntiAddictionMediator;
         LoginRewardMediator;
         JobRankMediator;
         WardRobeMediator;
         ActivityAloneMediator;
         MidAutumnMcMediator;
         Double11Mediator;
         RedPacketMediator;
         CloudLadderMediator;
         SoulMediator;
         SoulMapMediator;
         BatchMediator;
         Vip2Mediator;
         MailMediator;
         PersonalShowMediator;
         ReportMessageMediator;
         CreateTeamMediator;
         LevelBagMediator;
         DoubleNinthDayMediator;
         TreeDayMediator;
         PetEquipDropMediator;
         FishingMediator;
         PetCollectMediator;
         RechargeGiftMediator;
         MagicweaponItemDropMediator;
         OldPlayerMediator;
         HelpTipMediator;
         HorseCollectMediator;
         DiZangZhiYuanMediator;
         LandingReward15Mediator;
         SummerSurfingMediator;
         PanTaoMediator;
         RedPacketTwoMediator;
         ModuleNoticeMediator;
         PropExchangeMediator;
         WalkNumberMediator;
         NeZhaNewMediator;
         TiShenTuJianMediator;
         ZhouYinMediator;
         ZhouYinPropMediator;
      }
      
      private function setMask() : void
      {
         if(mask == null)
         {
            mask = BasicUI.getRect(940,590);
            mask.alpha = 0.1;
            addChild(mask);
         }
         else
         {
            removeChild(mask);
            mask = null;
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_MODULE";
         initData.paramData = param1.getBody();
         assetName = param1.getType();
         className = Unify.LetterChange(assetName.substr(0,1),1) + assetName.substr(1);
         if(facade.hasMediator(assetName) == false)
         {
            try
            {
               addLoad();
               AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName(assetName),"swf",onLoadC,onProgree);
            }
            catch(e:*)
            {
               load && removeChild(load);
               Unify.log("找不到" + assetName);
            }
         }
         else
         {
            Unify.log("当前模块已经打开",assetName);
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         var _loc2_:Class = null;
         var _loc3_:Class = null;
         this.removeChild(load);
         load = null;
         _loc2_ = Unify.getClassByName("modules." + assetName + "." + className + "Module");
         _loc3_ = Unify.getClassByName("modules." + assetName + "." + className + "Mediator");
         module = new _loc2_();
         mediator = new _loc3_(assetName,module);
         facade.registerMediator(mediator);
         addChild(module);
         ModuleManager.getIns().add(mediator);
         requestData();
      }
      
      private function requestData() : void
      {
         proxy = facade.retrieveProxy("ModuleInitDataProxy") as ModuleInitDataProxy;
         proxy.backFun = backFunction;
         proxy.execute(assetName);
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:int = 1;
         initData.requestData = param1;
         mediator.setInitData(initData);
      }
   }
}

