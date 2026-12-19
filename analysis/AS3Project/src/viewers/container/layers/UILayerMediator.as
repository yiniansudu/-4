package viewers.container.layers
{
   import controllers.team2.TeamHorseModelManager;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import modules.personList.PersonListMediator;
   import modules.personList.PersonListModule;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.container.TaskCopyMediator;
   import viewers.container.TaskCopyViewer;
   import viewers.container.uis.BossBleedContainer;
   import viewers.container.uis.BossBleedContainerMediator;
   import viewers.container.uis.BottomBarViewer;
   import viewers.container.uis.BottomBarViewerMediator;
   import viewers.container.uis.RoleInfoViewer;
   import viewers.container.uis.RoleInfoViewerMediator;
   import viewers.container.uis.SearWarViewer;
   import viewers.container.uis.SearWarViewerMediator;
   import viewers.container.uis.TeamInfoView;
   import viewers.container.uis.ToolTopBarMediator;
   import viewers.container.uis.ToolTopBarViewer;
   
   public class UILayerMediator extends Mediator
   {
      
      public static const NAME:String = "UILayerMediator";
      
      private var _viewer:UILayer;
      
      private var _battleUI:Array = [];
      
      private var _roleInfo2:RoleInfoViewer;
      
      private var _roleInfo1:RoleInfoViewer;
      
      private var _bottom:BottomBarViewer;
      
      private var taskCopy:TaskCopyViewer;
      
      private var personList:PersonListModule;
      
      private var _teamInfo:TeamInfoView;
      
      private var _bcontainer:Sprite;
      
      public function UILayerMediator(param1:Object = null)
      {
         super("UILayerMediator",param1);
      }
      
      override public function onRegister() : void
      {
         var _loc2_:* = null;
         var _loc1_:* = null;
         super.onRegister();
         _viewer = viewComponent as UILayer;
         if(_battleUI.length == 0)
         {
            _roleInfo1 = new RoleInfoViewer(1);
            facade.registerMediator(new RoleInfoViewerMediator("RoleInfoViewerMediator1",_roleInfo1));
            _roleInfo2 = new RoleInfoViewer(2);
            facade.registerMediator(new RoleInfoViewerMediator("RoleInfoViewerMediator2",_roleInfo2));
            _roleInfo2.x = 940 - 267;
            _bcontainer = new Sprite();
            _bcontainer.name = "bcontainer";
            _viewer.addChild(_bcontainer);
            _battleUI.push(_roleInfo1);
            _battleUI.push(_roleInfo2);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_START_BATTLE","nfGoToTown"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "NF_START_BATTLE":
               showInBattle();
               break;
            case "nfGoToTown":
               showInTown();
         }
      }
      
      private function showInTown() : void
      {
         hideBattle();
      }
      
      private function hideBattle() : void
      {
         var _loc1_:int = 0;
         if(_bcontainer)
         {
            _bcontainer.removeChildren();
         }
         _loc1_ = 0;
         while(_loc1_ < _battleUI.length)
         {
            if(_viewer.contains(_battleUI[_loc1_]))
            {
               if(_battleUI[_loc1_] is BottomBarViewer)
               {
                  BottomBarViewer(_battleUI[_loc1_]).showHosrseXP(false,1);
                  BottomBarViewer(_battleUI[_loc1_]).showHosrseXP(false,2);
               }
               _viewer.removeChild(_battleUI[_loc1_]);
            }
            _loc1_++;
         }
         facade.removeMediator("BossBleedContainerMediator");
         facade.removeMediator("SearWarViewerMediator");
         if(_teamInfo)
         {
            _teamInfo.destroy();
            _teamInfo = null;
         }
      }
      
      private function showInBattle() : void
      {
         var _loc4_:ToolTopBarViewer = null;
         var _loc6_:int = 0;
         var _loc2_:DisplayObject = null;
         var _loc5_:SearWarViewer = null;
         if(_battleUI.length == 2)
         {
            _viewer.addChild(_battleUI[0]);
            _viewer.addChild(_battleUI[1]);
            _bottom = new BottomBarViewer();
            _bottom.name = "BottomBarViewer";
            facade.registerMediator(new BottomBarViewerMediator(_bottom));
            _viewer.addChild(_bottom);
            _bottom.y = 590 - _bottom.height;
            _viewer.addChild(_bcontainer);
            _loc4_ = new ToolTopBarViewer();
            facade.registerMediator(new ToolTopBarMediator(_loc4_));
            _viewer.addChild(_loc4_);
            _loc4_.y = 5;
            _loc4_.x = 270;
            taskCopy = new TaskCopyViewer();
            facade.registerMediator(new TaskCopyMediator(taskCopy));
            _viewer.addChild(taskCopy);
            taskCopy.y = 235;
            taskCopy.x = 940 - 200;
            taskCopy.update();
            if(CommonConfig.hasSocial == 1)
            {
               personList = new PersonListModule();
               facade.registerMediator(new PersonListMediator(personList));
               _viewer.addChild(personList);
               personList.y = 145;
               personList.x = 940 - 200;
               personList.update();
               _battleUI.push(personList);
            }
            _battleUI.push(_bottom);
            _battleUI.push(taskCopy);
            _battleUI.push(_loc4_);
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < _battleUI.length)
            {
               _viewer.addChild(_battleUI[_loc6_]);
               if(_battleUI[_loc6_] is TaskCopyViewer)
               {
                  (_battleUI[_loc6_] as TaskCopyViewer).update();
               }
               if(_battleUI[_loc6_] is PersonListModule)
               {
                  (_battleUI[_loc6_] as PersonListModule).update();
               }
               if(_battleUI[_loc6_] is BottomBarViewer)
               {
                  BottomBarViewer(_battleUI[_loc6_]).removeGuideWS();
                  BottomBarViewer(_battleUI[_loc6_]).showHosrseXP(false,1);
                  BottomBarViewer(_battleUI[_loc6_]).showHosrseXP(false,2);
               }
               _loc6_++;
            }
            if(_bcontainer)
            {
               _viewer.addChildAt(_bcontainer,3);
            }
            facade.removeMediator("BossBleedContainerMediator");
         }
         _roleInfo2.visible = _roleInfo1.visible = true;
         if(!UserModelManager.getIns().getCurretPlayerInfo() || UserModelManager.getIns().getCurretPlayerInfo().pMode == 1)
         {
            _roleInfo2.visible = false;
         }
         else
         {
            _roleInfo2.visible = true;
         }
         if(BattleModelManager.getIns().levelInfo)
         {
            if(BattleModelManager.getIns().levelInfo.isPetPk() || BattleModelManager.getIns().levelInfo.isPetTrain())
            {
               _roleInfo2.visible = _roleInfo1.visible = false;
            }
            if(BattleModelManager.getIns().levelInfo.pmode == 1)
            {
               _roleInfo2.visible = false;
            }
         }
         var _loc1_:BossBleedContainer = new BossBleedContainer();
         _viewer.addChild(_loc1_);
         facade.registerMediator(new BossBleedContainerMediator(_loc1_));
         if(_teamInfo)
         {
            _teamInfo.destroy();
            _teamInfo = null;
         }
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            _teamInfo = new TeamInfoView();
            _loc2_ = this._viewer.getChildByName("tipsprite");
            _viewer.addChild(_teamInfo);
            if(_loc2_)
            {
               _viewer.addChild(_loc2_);
            }
         }
         facade.sendNotification(Const.NF_UPDATE_KEY_SET);
         facade.removeMediator("SearWarViewerMediator");
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _loc5_ = new SearWarViewer();
            facade.registerMediator(new SearWarViewerMediator(_loc5_));
            _viewer.addChild(_loc5_);
            for each(var _loc3_ in _battleUI)
            {
               if(_viewer.contains(_loc3_))
               {
                  _viewer.removeChild(_loc3_);
               }
            }
         }
         else if(BattleModelManager.getIns().levelInfo.isPetPk() || BattleModelManager.getIns().levelInfo.isPetTrain())
         {
            if(_viewer.contains(_bottom))
            {
               _viewer.removeChild(_bottom);
            }
            if(_viewer.contains(taskCopy))
            {
               _viewer.removeChild(taskCopy);
            }
         }
         else if(TeamHorseModelManager.getIns().isPlaying)
         {
            if(_viewer.contains(taskCopy))
            {
               _viewer.removeChild(taskCopy);
            }
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         facade.sendNotification(Const.CMD_SYNC_DROP,{"res":false});
         facade.sendNotification("cmdGoToTown");
      }
   }
}

