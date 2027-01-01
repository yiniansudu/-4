package viewers.container
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.LevelModelManager;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.component.MovieClipButton;
   
   public class TownMapMediator extends Mediator
   {
      
      public static const NAME:String = "TownMapMediator";
      
      private var _viewer:TownMap;
      
      private var _arrow:MovieClip;
      
      public function TownMapMediator(param1:Object = null)
      {
         super("TownMapMediator",param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         switch(param1.getName())
         {
            case "nfGoToTown":
               _loc2_ = UserModelManager.getIns().townID;
               if(_viewer.changeTown(_loc2_))
               {
                  _loc3_ = _viewer.btns;
                  _loc4_ = 0;
                  while(_loc4_ < _loc3_.length)
                  {
                     _loc3_[_loc4_].addEventListener("click",onBtnClick);
                     _loc3_[_loc4_].addEventListener("mouseOver",onBtnOver);
                     _loc4_++;
                  }
               }
               this._viewer.mouseChildren = this._viewer.mouseEnabled = true;
               NewGuidManager.isInTown = true;
               if(NewGuidManager.getIns().isVer2)
               {
                  NewGuidManager.getIns().enter();
               }
               else if(GameData.isNewPlayer)
               {
                  NewGuidManager.getIns().showGuideDialog();
               }
               else if(NewGuidManager.getIns().getContinue())
               {
                  NewGuidManager.getIns().show(1);
               }
               else if(NewGuidManager.getIns().getContinue2())
               {
                  NewGuidManager.getIns().show(2);
               }
               GameData.isNewPlayer = false;
               updateTown();
               break;
            case Const.GO_TO_DUNGEON:
               goToDungeon(param1.getBody().dungeonId,param1.getBody().dungeonLevel);
         }
      }
      
      // town0 stN points at the first stage of each town. Its enabled state
      // still comes from that entrance, but the hint covers all normal sN
      // buttons in the town resource. st2 leads to the Xumi hub, not stage 2.
      private function hasNewWorldStage(first:int) : Boolean
      {
         var last:int;
         switch(first)
         {
            case 1: last = 16; break;
            case 17: last = 29; break;
            case 30: last = 39; break;
            case 40: last = 46; break;
            case 47: last = 62; break;
            case 63: last = 64; break;
            default: return false;
         }
         var levels:LevelModelManager = LevelModelManager.getIns();
         for(var id:int = first; id <= last; id++)
         {
            var stage:LevelConfigVO = levels.getLevelByID(id);
            if(stage && stage.passNum == 0 && stage.getCanEnter(false)) return true;
         }
         return false;
      }

      private function updateTown() : void
      {
         var _loc4_:int = 0;
         var _loc3_:LevelConfigVO = null;
         var _loc1_:Boolean = false;
         var _loc5_:MovieClipButton = null;
         var _loc2_:Vector.<MovieClipButton> = _viewer.btns;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc2_[_loc4_].enabled(false);
            _loc2_[_loc4_].removeFirstCanEnter();
            _loc3_ = LevelModelManager.getIns().getLevelByID(resolveBattleID(_loc2_[_loc4_]));
            if(UserModelManager.getIns().townID == 0)
            {
               _loc3_ = LevelModelManager.getIns().getLevelByID(_loc2_[_loc4_].getTownID());
            }
            if(!_loc3_)
            {
               trace("找不到副本---------------->",_loc2_[_loc4_].getTownID());
            }
            if(_loc3_)
            {
               _loc1_ = _loc3_.getCanEnter(false);
               if(UserModelManager.getIns().townID == 6 && resolveBattleID(_loc2_[_loc4_]) == 64)
               {
                  _loc1_ = true;
               }
               if(!(_loc3_.passNum == 0 && _loc1_ == false))
               {
                  var showHint:Boolean = _loc3_.passNum == 0 && _loc1_;
                  if(UserModelManager.getIns().townID == 0)
                  {
                     showHint = hasNewWorldStage(_loc2_[_loc4_].getTownID());
                  }
                  if(showHint)
                  {
                     _loc2_[_loc4_].showFirstCanEnter(true);
                  }
                  else
                  {
                     _loc2_[_loc4_].removeFirstCanEnter();
                  }
                  _loc2_[_loc4_].enabled(true);
                  _loc5_ = _loc2_[_loc4_];
               }
            }
            _loc4_++;
         }
         _viewer.updateTown(_loc5_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGoToTown",Const.GO_TO_DUNGEON];
      }
      
      override public function onRegister() : void
      {
         var _loc2_:int = 0;
         super.onRegister();
         _viewer = viewComponent as TownMap;
         var _loc1_:Vector.<MovieClipButton> = _viewer.btns;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc1_[_loc2_].addEventListener("click",onBtnClick);
            _loc1_[_loc2_].addEventListener("mouseOver",onBtnOver);
            _loc2_++;
         }
      }
      
      protected function onBtnOver(param1:Event) : void
      {
         var _loc4_:LevelConfigVO = null;
         var _loc3_:MovieClipButton = param1.currentTarget as MovieClipButton;
         var _loc2_:int = resolveBattleID(_loc3_);
         if(_loc2_ >= 1 && _loc3_.mcName.indexOf("st") == -1)
         {
            _loc4_ = LevelModelManager.getIns().getLevelByID(_loc2_);
            if(_loc4_.bossName)
            {
               TipsManager.getIns().showBossTip(_loc3_.display,_loc4_);
            }
         }
      }
      
      protected function onBtnClick(param1:Event) : void
      {
         var _loc3_:MovieClipButton = param1.currentTarget as MovieClipButton;
         var _loc4_:int = _loc3_.getTownID();
         if(_loc4_ > -1)
         {
            if(_loc4_ == 2)
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().p1.level >= 20)
               {
                  facade.sendNotification("cmdCreateBattle",1004);
               }
               else
               {
                  CreateComponent.createAutoWarnBar("等级20级开启",3,27);
               }
               return;
            }
            if(_loc4_ == 17)
            {
               _loc4_ = 2;
            }
            else if(_loc4_ == 30)
            {
               _loc4_ = 3;
            }
            else if(_loc4_ == 40)
            {
               _loc4_ = 4;
            }
            else if(_loc4_ == 47)
            {
               _loc4_ = 5;
            }
            else if(_loc4_ == 63)
            {
               _loc4_ = 6;
            }
            UserModelManager.getIns().townID = _loc4_;
            facade.sendNotification("CMD_CHANGE_SCENE");
            facade.sendNotification("nfGoToTown");
            return;
         }
         var _loc2_:int = resolveBattleID(_loc3_);
         goToDungeon(_loc2_);
      }
      
      private function resolveBattleID(param1:MovieClipButton) : int
      {
         var _loc2_:int = param1.getBattleID();
         var _loc3_:LevelConfigVO = null;
         if(UserModelManager.getIns().townID == 6 && _loc2_ == 63)
         {
            _loc3_ = LevelModelManager.getIns().getLevelByID(1048);
            if(_loc3_ && _loc3_.passNum > 0)
            {
               return 64;
            }
         }
         return _loc2_;
      }
      
      private function goToDungeon(param1:int, param2:int = 1) : void
      {
         if(param1 == 0)
         {
         }
         var _loc4_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         if(!_loc4_)
         {
            throw new Error("找不到关卡配置:=" + param1);
         }
         if(_loc4_.noticeId != "-1")
         {
            facade.sendNotification("CMD_CREATE_NEXT_COPY_NOTICE",_loc4_.noticeId);
            return;
         }
         var _loc3_:Boolean = _loc4_.getCanEnter(true);
         if(_loc3_)
         {
            this._viewer.mouseChildren = this._viewer.mouseEnabled = false;
            if(param1 != 1006)
            {
               if(_loc4_.isEm())
               {
                  facade.sendNotification("CMD_CREATE_HARD_COPY",param1,String(param2));
               }
               else
               {
                  facade.sendNotification("cmdCreateBattle",param1,String(param2));
               }
            }
            else
            {
               facade.sendNotification("cmdCreatePKBattle",param1,String(param2));
            }
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

