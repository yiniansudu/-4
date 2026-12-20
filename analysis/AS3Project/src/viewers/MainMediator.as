package viewers
{
   import com.game.engine.core.CheckSpeed;
   import com.game.net.AssetManager;
   import controllers.InitGameCmd;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.text.Font;
   import flash.utils.Timer;
   import flash.utils.getDefinitionByName;
   import models.GameData;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.ManResourceManager;
   import models.managers.MusicManager;
   import models.managers.UserModelManager;
   import modules.InitModuleMediator;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import org.moon.MoonTheme;
   import org.moon.TextManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.container.AnYeMengBattleMap;
   import viewers.container.AnYeMengTeamBattleMap;
   import viewers.container.BaoyindizangBattleMap;
   import viewers.container.BattleMap;
   import viewers.container.BattleMapBase;
   import viewers.container.BattleMapMediator;
   import viewers.container.BianFuKuBattleMap;
   import viewers.container.BingchuandilaoBattleMap;
   import viewers.container.BuZhouShanBattleMap;
   import viewers.container.BuffMediator;
   import viewers.container.BuffViewer;
   import viewers.container.BusiquanBattleMap;
   import viewers.container.CangWuYuanBattleMap;
   import viewers.container.CatchBattleMap;
   import viewers.container.CatchPetBattleMap;
   import viewers.container.DiYuBattleMap;
   import viewers.container.DiYuEnterBattleMap;
   import viewers.container.DizangzhiyuanBattleMap;
   import viewers.container.DownBattleMap;
   import viewers.container.EMBuZhouShanBattleMap;
   import viewers.container.EMBuZhouShanBossBattleMap;
   import viewers.container.EMHuanJingGeBattleMap;
   import viewers.container.FuBattleMap;
   import viewers.container.GameMenuViewer;
   import viewers.container.GameMenuViewerMediator;
   import viewers.container.GuHunLingBattleMap;
   import viewers.container.GuanYinBattleMap;
   import viewers.container.GuangHanGong16BattleMap;
   import viewers.container.GuangHanGongBattleMap;
   import viewers.container.HuZhongDongTianBattleMap;
   import viewers.container.HuZhongDongTianTeamBattleMap;
   import viewers.container.HuaYuan2BattleMap;
   import viewers.container.HuaYuanBattleMap;
   import viewers.container.HuanJingGeBattleMap;
   import viewers.container.HuishouhexinBattleMap;
   import viewers.container.JihuojiuzhiBattleMap;
   import viewers.container.KongsangguBattleMap;
   import viewers.container.LianMengBattleMap;
   import viewers.container.LingYunDuBattleMap;
   import viewers.container.LingyunduBossBattleMap;
   import viewers.container.LuXingBattleMap;
   import viewers.container.MantuoluoyaBOSSBattleMap;
   import viewers.container.MinghaiBattleMap;
   import viewers.container.MushanshangBattleMap;
   import viewers.container.MushanshangBossBattleMap;
   import viewers.container.New2BattleMap;
   import viewers.container.New3BattleMap;
   import viewers.container.NewBattleMap;
   import viewers.container.NianshouABattleMap;
   import viewers.container.NianshouBBattleMap;
   import viewers.container.PKBattleMap;
   import viewers.container.PantaomijingBattleMap;
   import viewers.container.PetMainBattleMap;
   import viewers.container.PetPKBattleMap;
   import viewers.container.PetTrainBattleMap;
   import viewers.container.QiXi16BattleMap;
   import viewers.container.QiXiBattleMap;
   import viewers.container.QieCuoBattleMap;
   import viewers.container.QishiBattleMap;
   import viewers.container.Run1BattleMap;
   import viewers.container.Run2BattleMap;
   import viewers.container.Run3BattleMap;
   import viewers.container.Run4BattleMap;
   import viewers.container.Run5BattleMap;
   import viewers.container.RunCatch2BattleMap;
   import viewers.container.RunCatchBattleMap;
   import viewers.container.SWBattleMap;
   import viewers.container.SeaWarBattleMap;
   import viewers.container.ShabaocengBattleMap;
   import viewers.container.ShenyujinmuBattleMap;
   import viewers.container.ShouXingBattleMap;
   import viewers.container.ShouhumoshiBattleMap;
   import viewers.container.ShoujisuipianBattleMap;
   import viewers.container.Shouweixumi2BattleMap;
   import viewers.container.Shouweixumi2BossBattleMap;
   import viewers.container.Shouweixumi4BattleMap;
   import viewers.container.Shouweixumi4BossBattleMap;
   import viewers.container.ShouweixumiBattleMap;
   import viewers.container.ShuKuBattleMap;
   import viewers.container.ShuidiBattleMap;
   import viewers.container.SuoyungeDBattleMap;
   import viewers.container.TaiXuXingHeBattleMap;
   import viewers.container.TaiXuXingHeTeamBattleMap;
   import viewers.container.TeamBattleMap;
   import viewers.container.TeambossBattleMap;
   import viewers.container.Test2BattleMap;
   import viewers.container.ThemeBattleMap;
   import viewers.container.TianShuBattleMap;
   import viewers.container.TiaozhanjingxiangBattleMap;
   import viewers.container.TongMingTieSuoBattleMap;
   import viewers.container.TownBattleMap;
   import viewers.container.TownViewer;
   import viewers.container.TownViewerMediator;
   import viewers.container.TuotaABattleMap;
   import viewers.container.TuotaBBattleMap;
   import viewers.container.UnionBattleMap;
   import viewers.container.WeiLianBattleMap;
   import viewers.container.WutaiYCBattleMap;
   import viewers.container.XiarichonglangBattleMap;
   import viewers.container.XingTian2BattleMap;
   import viewers.container.XingTianBattleMap;
   import viewers.container.YanWuTangBattleMap;
   import viewers.container.YaoYuanBattleMap;
   import viewers.container.YunChuanBattleMap;
   import viewers.container.ZhanYuanBattleMap;
   import viewers.container.ZhanlingxuanshangBattleMap;
   import viewers.container.ZhaobutongBattleMap;
   import viewers.container.ZhuoBattleMap;
   import viewers.container.ZuoqipaokuBattleMap;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.layers.UILayerMediator;
   import viewers.container.uis.ChatMessageMediator;
   
   public class MainMediator extends Mediator
   {
      
      public static const NAME:String = "MainMediator";
      
      private var _viewer:Main;
      
      private var _gameMenuViewer:GameMenuViewer;
      
      private var _townViewer:TownViewer;
      
      private var _gameContainer:Sprite;
      
      private var _lastTime:Number;
      
      private var _lastDate:Date;
      
      private var onReady:Function;

      public function MainMediator(param1:Object = null, onReady:Function = null)
      {
         super("MainMediator",param1);
         this.onReady = onReady;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfShowGameMenu","nfGoToTown","NF_START_BATTLE","nfGetPlayerInfoComplete","NF_LEG_BOSS_END"];
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         facade.registerCommand("cmdInitGame",InitGameCmd);
         facade.sendNotification("cmdInitGame",openAfterInitialization);
      }

      private function openAfterInitialization() : void
      {
         open();
         _lastTime = 0;
         var _loc1_:Timer = new Timer(100);
         _loc1_.start();
         _loc1_.addEventListener("timer",onTimer);
         facade.registerMediator(new ChatMessageMediator());
         var callback:Function = onReady;
         onReady = null;
         if(callback != null)
         {
            callback();
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfShowGameMenu":
               facade.sendNotification(Const.REMOVE_BUTTON_LIGHT);
               showGameMenu();
               break;
            case "nfGoToTown":
               showTown(param1.getBody());
               break;
            case "NF_START_BATTLE":
               showBattle();
               break;
            case "nfGetPlayerInfoComplete":
               break;
            case "NF_LEG_BOSS_END":
               if(BattleModelManager.getIns().pkLegBossVO)
               {
                  BattleModelManager.getIns().pkLegBossVO.onEndBeforeIn = true;
               }
         }
      }
      
      private function open1() : void
      {
         new MoonTheme();
         _viewer = viewComponent as Main;
         _gameContainer = _viewer.createLayerGame();
         createTown();
         facade.registerMediator(new UILayerMediator(_viewer.createLayerUI()));
         facade.registerMediator(new TopLayerMediator(_viewer.createLayerTop()));
         facade.registerMediator(new InitModuleMediator());
         createBuff();
      }
      
      private function open() : void
      {
         new MoonTheme();
         var _loc2_:String = TextManager.fontName;
         var _loc1_:Class = MaterialManager.getIns().getClass(_loc2_);
         var _loc4_:Font = new _loc1_();
         TextManager.setFont(_loc1_,_loc2_,_loc4_.fontName);
         PreloadMediator(facade.retrieveMediator("PreloadMediator")).hide();
         _viewer = viewComponent as Main;
         _gameContainer = _viewer.createLayerGame();
         createGameMenu();
         createTown();
         _townViewer.visible = false;
         facade.registerMediator(new UILayerMediator(_viewer.createLayerUI()));
         facade.registerMediator(new TopLayerMediator(_viewer.createLayerTop()));
         createBuff();
         var _loc3_:CheckSpeed = new CheckSpeed(GameData.stage,hasSpeed);
         facade.registerMediator(new InitModuleMediator());
      }
      
      private function hasSpeed() : void
      {
         CreateComponent.createAutoWarnBar("使用加速器将导致加载异常，建议关闭加速器进行游戏",5);
      }
      
      private function showBattle() : void
      {
         var _loc3_:BattleMapBase = null;
         var _loc1_:Class = null;
         showViewer(null);
         RunCatchBattleMap;
         NewBattleMap;
         New2BattleMap;
         CatchBattleMap;
         TownBattleMap;
         RunCatch2BattleMap;
         DownBattleMap;
         BingchuandilaoBattleMap;
         FuBattleMap;
         Run1BattleMap;
         Run2BattleMap;
         MinghaiBattleMap;
         DiYuEnterBattleMap;
         LuXingBattleMap;
         PKBattleMap;
         WutaiYCBattleMap;
         DiYuBattleMap;
         CatchPetBattleMap;
         YaoYuanBattleMap;
         ZhuoBattleMap;
         QiXiBattleMap;
         QishiBattleMap;
         BianFuKuBattleMap;
         SeaWarBattleMap;
         GuangHanGongBattleMap;
         ShouweixumiBattleMap;
         Shouweixumi2BattleMap;
         Shouweixumi4BattleMap;
         Shouweixumi4BossBattleMap;
         Shouweixumi2BossBattleMap;
         UnionBattleMap;
         ShuidiBattleMap;
         LianMengBattleMap;
         QieCuoBattleMap;
         ShouXingBattleMap;
         YunChuanBattleMap;
         CangWuYuanBattleMap;
         PetPKBattleMap;
         XingTianBattleMap;
         XingTian2BattleMap;
         TuotaBBattleMap;
         GuangHanGong16BattleMap;
         Run3BattleMap;
         TianShuBattleMap;
         TuotaABattleMap;
         HuanJingGeBattleMap;
         HuZhongDongTianBattleMap;
         WeiLianBattleMap;
         QiXi16BattleMap;
         AnYeMengBattleMap;
         GuanYinBattleMap;
         TaiXuXingHeBattleMap;
         PetTrainBattleMap;
         PetMainBattleMap;
         HuZhongDongTianTeamBattleMap;
         SWBattleMap;
         TaiXuXingHeTeamBattleMap;
         AnYeMengTeamBattleMap;
         LingYunDuBattleMap;
         LingyunduBossBattleMap;
         NianshouABattleMap;
         NianshouBBattleMap;
         ShuKuBattleMap;
         MushanshangBattleMap;
         ThemeBattleMap;
         MushanshangBossBattleMap;
         BuZhouShanBattleMap;
         EMBuZhouShanBossBattleMap;
         EMBuZhouShanBattleMap;
         YanWuTangBattleMap;
         MantuoluoyaBOSSBattleMap;
         HuaYuanBattleMap;
         HuaYuan2BattleMap;
         Run4BattleMap;
         Run5BattleMap;
         ZhanlingxuanshangBattleMap;
         ZhaobutongBattleMap;
         TiaozhanjingxiangBattleMap;
         ZuoqipaokuBattleMap;
         ShouhumoshiBattleMap;
         ShoujisuipianBattleMap;
         JihuojiuzhiBattleMap;
         HuishouhexinBattleMap;
         TeambossBattleMap;
         ZhanYuanBattleMap;
         ShenyujinmuBattleMap;
         BusiquanBattleMap;
         ShabaocengBattleMap;
         Test2BattleMap;
         KongsangguBattleMap;
         GuHunLingBattleMap;
         TongMingTieSuoBattleMap;
         SuoyungeDBattleMap;
         BaoyindizangBattleMap;
         EMHuanJingGeBattleMap;
         DizangzhiyuanBattleMap;
         XiarichonglangBattleMap;
         PantaomijingBattleMap;
         New3BattleMap;
         var _loc2_:String = BattleModelManager.getIns().levelInfo.classType;
         if(BattleModelManager.getIns().levelInfo.id == 0)
         {
         }
         if(_loc2_)
         {
            _loc2_ = "viewers.container." + _loc2_ + "BattleMap";
            _loc1_ = getDefinitionByName(_loc2_) as Class;
            _loc3_ = new _loc1_();
         }
         else if(BattleModelManager.getIns().isTeam)
         {
            _loc3_ = new TeamBattleMap();
         }
         else
         {
            _loc3_ = new BattleMap();
         }
         facade.registerMediator(new BattleMapMediator(_loc3_));
         _gameContainer.addChild(_loc3_);
      }
      
      private function showGameMenu() : void
      {
         GameData.playerIsInGameMenu = true;
         showViewer(_gameMenuViewer);
         ManResourceManager.getIns().destroy();
         UserModelManager.getIns().setCurretPlayerInfo(null);
      }
      
      private function showViewer(param1:DisplayObject) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._gameContainer.numChildren)
         {
            this._gameContainer.getChildAt(_loc2_).visible = false;
            _loc2_++;
         }
         if(param1)
         {
            param1.visible = true;
         }
      }
      
      private function showTown(param1:Object) : void
      {
         showViewer(_townViewer);
         MusicManager.getIns().loadBgMenu();
      }
      
      protected function onTimer(param1:TimerEvent) : void
      {
         if(isNaN(this._lastTime))
         {
            this._lastTime = 0;
         }
         var _loc3_:Date = new Date();
         if(!_lastDate)
         {
            _lastDate = _loc3_;
         }
         var _loc2_:Number = _loc3_.time - _lastDate.time;
         _lastDate = _loc3_;
         BuffSceneManager.getIns().advanceTime(_loc2_);
         if(UserModelManager.getIns().serverTime > 0)
         {
            UserModelManager.getIns().serverTime = UserModelManager.getIns().serverTime + _loc2_;
            if(UnionModelManager.getIns().landInfo)
            {
               UnionModelManager.getIns().landInfo.advanceTime(_loc2_);
            }
         }
      }
      
      private function createGameMenu() : void
      {
         var _loc2_:AssetManager = AssetManager.getIns();
         var _loc1_:Class = _loc2_.getClass("ui","asset_GameMenu");
         _gameMenuViewer = new GameMenuViewer(new _loc1_());
         facade.registerMediator(new GameMenuViewerMediator(_gameMenuViewer));
         _gameContainer.addChild(_gameMenuViewer);
      }
      
      private function createTown() : void
      {
         _townViewer = new TownViewer();
         facade.registerMediator(new TownViewerMediator(_townViewer));
         _gameContainer.addChild(_townViewer);
      }
      
      private function createBuff() : void
      {
         var _loc1_:BuffViewer = new BuffViewer();
         facade.registerMediator(new BuffMediator(_loc1_));
         Sprite(facade.retrieveMediator("ToolBarViewerMediator").getViewComponent()).addChild(_loc1_);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

