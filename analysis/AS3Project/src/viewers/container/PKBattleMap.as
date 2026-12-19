package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Rectangle;
   import models.ai.AITree;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.man.RoleEntity;
   
   public class PKBattleMap extends BattleMap
   {
      
      private var _pk_readygo_tip:AnimationMovieclip;
      
      private var _pkPlayer2:Vector.<RoleEntity> = new Vector.<RoleEntity>();
      
      public function PKBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         createUI();
         GameFrame.getCurrentFrame().pause();
         GameFrame.getCurrentFrame().nextFrameByManual();
      }
      
      protected function createUI() : void
      {
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","pk_readygo");
         _pk_readygo_tip = new AnimationMovieclip(_loc1_,false);
         _pk_readygo_tip.addEventListener("complete",onTip1C);
         tipsprite.addChild(_pk_readygo_tip);
         _pk_readygo_tip.x = 940 / 2;
         _pk_readygo_tip.y = 590 / 2;
      }
      
      protected function onTip1C(param1:Event) : void
      {
         startRun();
      }
      
      override protected function createPlayer() : void
      {
         var _loc2_:RoleEntity = null;
         var _loc9_:int = 0;
         var _loc4_:UserVO = null;
         var _loc8_:Number = NaN;
         var _loc6_:int = 0;
         var _loc5_:UserVO = null;
         var _loc3_:Number = 240;
         _loc9_ = 0;
         while(_loc9_ < BattleModelManager.getIns().pkUser1.length)
         {
            _loc4_ = BattleModelManager.getIns().pkUser1[_loc9_];
            _loc4_.campId = _loc4_.children.campId = 1;
            _loc4_.x = _loc4_.children.x = _loc3_;
            _loc4_.y = _loc4_.children.y = _levInfo.birthPoint.y;
            _loc4_ = _loc4_.getCurrentUVO();
            _loc2_ = createPlayerByUerVO(_loc4_,false);
            _loc2_.showName(16776960);
            _loc2_.showTitle();
            _loc8_ = 0;
            _loc2_.setScreen(new Rectangle(_loc8_,0,screenWidth,_camera.stagePort.height));
            if(_loc9_ == 0)
            {
               _player1 = _loc2_;
            }
            else
            {
               _player2 = _loc2_;
            }
            _loc3_ -= 60;
            _loc9_++;
         }
         var _loc1_:* = BattleModelManager.getIns().pkEndData["buffid"];
         var _loc7_:Array = [];
         if(_loc1_)
         {
            _loc7_ = _loc1_.split(";");
         }
         _loc3_ = 902;
         _loc6_ = 0;
         while(_loc6_ < BattleModelManager.getIns().pkUser2.length)
         {
            _loc5_ = BattleModelManager.getIns().pkUser2[_loc6_];
            _loc5_.player_ID = _loc5_.children.player_ID = 123;
            _loc5_.ps = _loc5_.children.ps = 3;
            _loc5_.campId = _loc5_.children.campId = 2;
            _loc5_.x = _loc5_.children.x = _loc3_;
            _loc5_.y = _loc5_.children.y = _levInfo.birthPoint.y;
            _loc5_ = _loc5_.getCurrentUVO();
            _loc2_ = createPlayerByUerVO(_loc5_,false);
            _loc2_.updateDirection(-1);
            _loc2_.setScreen(new Rectangle(_loc8_,0,screenWidth,_camera.stagePort.height));
            _pkPlayer2.push(_loc2_);
            _loc3_ += 60;
            if(_loc7_.length > 0)
            {
               BuffModelManager.getIns().createBuff(_loc7_,null,1,_loc5_);
            }
            _loc6_++;
         }
         updateUservo(33);
         ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_KEY_SET,_loc4_);
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         super.onKeyDown(param1);
      }
      
      private function startRun() : void
      {
         var _loc3_:int = 0;
         var _loc1_:AITree = null;
         if(isDeleted)
         {
            return;
         }
         GameFrame.getCurrentFrame().resume();
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.removeMask();
         _loc3_ = 0;
         while(_loc3_ < _pkPlayer2.length)
         {
            _loc1_ = BehaviorManager.getIns().createAIByAIid(_pkPlayer2[_loc3_].userVo.configVo.aiId,_pkPlayer2[_loc3_]);
            _loc3_++;
         }
      }
      
      override protected function updateUservo(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < BattleModelManager.getIns().pkUser1.length)
         {
            BattleModelManager.getIns().pkUser1[_loc3_].advanceTime(param1);
            _loc3_++;
         }
         _loc2_ = 0;
         while(_loc2_ < BattleModelManager.getIns().pkUser2.length)
         {
            BattleModelManager.getIns().pkUser2[_loc2_].advanceTime(param1);
            _loc2_++;
         }
      }
      
      override protected function createEdgeWall2() : Body
      {
         return null;
      }
      
      override protected function createEdgeWall1() : Body
      {
         return null;
      }
      
      override public function ResSendRoleInfo() : void
      {
         var _loc4_:int = 0;
         var _loc1_:UserVO = null;
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         _loc4_ = 0;
         while(_loc4_ < BattleModelManager.getIns().pkUser1.length)
         {
            _loc1_ = BattleModelManager.getIns().pkUser1[_loc4_];
            _loc1_ = _loc1_.getCurrentUVO();
            ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc1_);
            ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_KEY_SET,_loc1_);
            _loc4_++;
         }
         _loc3_ = 0;
         while(_loc3_ < BattleModelManager.getIns().pkUser2.length)
         {
            _loc2_ = BattleModelManager.getIns().pkUser2[_loc3_];
            _loc2_ = _loc2_.getCurrentUVO();
            ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc2_);
            _loc3_++;
         }
      }
   }
}

