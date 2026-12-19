package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.BodyUserData;
   import models.vo.BuffVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import models.vo.players.Equipment;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.man.CatchRoleEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.others.CatchSpriteOutTrigger;
   import viewers.entitys.prefabs.others.CatchSpriteTrigger;
   import viewers.entitys.prefabs.others.SpriteEntity;
   
   public class DizangzhiyuanBattleMap extends BattleMap
   {
      
      private static const Yu1:int = 500101;
      
      private static const Yu2:int = 500201;
      
      private static const XianHeId:int = 500301;
      
      private static const LU_UI_NAME:String = "lu";
      
      private var _run_tip1:AnimationMovieclip;
      
      private var _funDeadArr:Array = [];
      
      private var _dlxbDeadArr:Array = [];
      
      private var _totalTime:int = 60;
      
      private var _timer:Timer;
      
      private var _timeTip:MovieClip;
      
      private var _nowJf:int = 0;
      
      private var _heNum:int = 0;
      
      private var mcs:Array = [];
      
      public function DizangzhiyuanBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         GameFrame.getCurrentFrame().pause();
         createUI();
      }
      
      protected function createUI() : void
      {
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         trace("assets/map/");
         LocalHold.showMsg("【*】" + _levInfo.mapURL);
         var _loc3_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc1_:Class = _ass.getClass(_loc3_,"fu_start_tip");
         _run_tip1 = new AnimationMovieclip(_loc1_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         _loc2_.viewer.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 590 / 2;
         _loc1_ = _ass.getClass(_loc3_,"fu_time_jf_tip");
         _timeTip = new _loc1_();
         tipsprite.addChild(_timeTip);
         _timeTip.x = 940 / 2;
         _timeTip.y = 0;
         _timeTip.txt_jf.text = _nowJf.toString();
         _timeTip.mc_dis["m1"].gotoAndStop(1);
         _timeTip.mc_dis["m2"].gotoAndStop(7);
         EventManager.on("buzhuoshibai",this.buzhuoshibai);
         EventManager.on("buzhuochenggong",this.buzhuochenggong);
         EventManager.on("feng_tip",this.feng_tip);
      }
      
      private function feng_tip() : void
      {
         var _loc1_:MovieClip = getmc("feng_tip");
         _loc1_.gotoAndPlay(1);
         _loc1_.x = 470;
         _loc1_.y = 130;
         tipsprite.addChild(_loc1_);
      }
      
      private function buzhuochenggong() : void
      {
         var _loc1_:MovieClip = getmc("buzhuochenggong");
         _loc1_.gotoAndPlay(1);
         _loc1_.x = 470;
         _loc1_.y = 180;
         tipsprite.addChild(_loc1_);
         BattleModelManager.getIns().updateHitCombo();
      }
      
      private function getmc(param1:String) : MovieClip
      {
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         _loc5_ = 0;
         while(_loc5_ < mcs.length)
         {
            _loc3_ = mcs[_loc5_];
            if(_loc3_ && _loc3_.currentFrame == _loc3_.totalFrames && _loc3_.name == param1)
            {
               return _loc3_;
            }
            _loc5_++;
         }
         var _loc4_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc2_:Class = _ass.getClass(_loc4_,param1);
         _loc3_ = new _loc2_();
         _loc3_.name = param1;
         mcs.push(_loc3_);
         return _loc3_;
      }
      
      private function buzhuoshibai() : void
      {
         var _loc1_:MovieClip = getmc("buzhuoshibai");
         _loc1_.gotoAndPlay(1);
         _loc1_.x = 470;
         _loc1_.y = 180;
         tipsprite.addChild(_loc1_);
         BattleModelManager.getIns().hitCombo = 0;
      }
      
      protected function onTip1C(param1:Event) : void
      {
         param1.currentTarget.removeEventListener("complete",onTip1C);
         start();
      }
      
      private function start() : void
      {
         GameFrame.getCurrentFrame().resume();
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.viewer.removeMask();
         _timer = new Timer(onTimer,1000,0);
         _timer.start();
      }
      
      private function onTimer() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _totalTime -= 1;
         if(_totalTime <= 0)
         {
            _timer.destroy();
            goInNextScreen();
         }
         var _loc1_:Array = String(_totalTime).split("");
         _loc1_ = _loc1_.reverse();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _timeTip.mc_dis["m" + (_loc2_ + 1)].gotoAndStop(1);
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _timeTip.mc_dis["m" + (_loc3_ + 1)].gotoAndStop(int(_loc1_[_loc3_]) + 1);
            _loc3_++;
         }
      }
      
      override public function createPlayer1(param1:UserVO, param2:int, param3:Boolean) : void
      {
         var _loc5_:int = param1.getRootUservo().charID + 200;
         var _loc8_:RoleConfigVO = ManModelManager.getIns().getManById(_loc5_,"role").clone();
         _loc8_.fightConfig = param1.configVo.fightConfig;
         var _loc9_:int = param1.x;
         var _loc7_:int = param1.y;
         var _loc6_:UserVO = UserVO.buildFrom(_loc8_);
         _loc6_.charID = _loc8_.id;
         _loc6_.configVo = _loc8_;
         _loc6_.equipments = new Equipment();
         _loc6_.x = _loc9_;
         _loc6_.y = _loc7_;
         _loc6_.ps = param1.ps;
         _loc6_.keyBoard = param1.keyBoard;
         var _loc4_:RoleEntity = createPlayerByUerVO(_loc6_,param3);
         if(param2 == 1)
         {
            if(_player1)
            {
               _player1.display.visible = false;
            }
            _player1 = _loc4_;
         }
         else
         {
            if(_player2)
            {
               _player2.display.visible = false;
            }
            _player2 = _loc4_;
         }
         _loc4_.updateWalk_Run_Jump();
         _camera.follow(_player1,_player2);
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(_nowJf != _levInfo.fu)
         {
            _nowJf = _levInfo.fu;
            _timeTip.txt_jf.text = _nowJf.toString();
         }
      }
      
      override protected function createPlayerByUerVO(param1:UserVO, param2:Boolean) : RoleEntity
      {
         var _loc3_:RoleEntity = null;
         param1.type = "role";
         if(isNaN(param1.entitieId))
         {
            param1.entitieId = UserVO.EID;
         }
         param1.buff_gaiLiArr = new Vector.<BuffVO>();
         param1.buff_gaiLiHurtArr = new Vector.<BuffVO>();
         _loc3_ = new CatchRoleEntity();
         _loc3_.setUserVo(param1,param1.configVo);
         _loc3_.setDirection(param1.scaleX);
         _loc3_.setTestSkill(SkillModelManager.getIns().getSkillConfigVOByID(1001010));
         if(this.needBuildResouce(param1))
         {
            ManResourceManager.getIns().buildResourceByRoleInBattle(param1.userId,param1.charID,param1.equipments,param1,false,false);
         }
         else
         {
            ManResourceManager.getIns().buildResourceByRoleInBattleShowFashion(param1.userId,param1.charID,param1.equipments,param1,false,false);
         }
         _loc3_.setAssets(ManResourceManager.getIns().getResourceByRoleId(param1.userId,param1.charID));
         _manContainer.addChild(_loc3_.display);
         _loc3_.position = new Vector2D(param1.x,param1.y);
         var _loc4_:Body = _physic.createMan(new Rectangle(_loc3_.position.x,_loc3_.position.y,40,70),1,param1.ps);
         var _loc5_:BodyUserData = new BodyUserData();
         _loc5_.entity = _loc3_;
         _loc5_.group = "role";
         _loc4_.userData.data = _loc5_;
         _loc3_.setPhysicsBody(_loc4_);
         _loc3_.setLayerIndex(100);
         GameFrame.juggler.add(_loc3_);
         BattleModelManager.getIns().addEntity(_loc3_,param1.campId);
         if(_levInfo)
         {
            _levInfo.addRole(param1);
         }
         _loc3_.onCreateAfter();
         return _loc3_;
      }
      
      override public function goInNextScreen() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         super.goInNextScreen();
         Prefab.objs;
         _loc2_ = 0;
         while(_loc2_ < Prefab.objs.length)
         {
            _loc1_ = Prefab.objs[_loc2_];
            if(_loc1_ is CatchSpriteOutTrigger)
            {
               _loc1_.destroy();
            }
            else if(_loc1_ is SpriteEntity)
            {
               _loc1_.destroy();
            }
            else if(_loc1_ is CatchSpriteTrigger)
            {
               _loc1_.destroy();
            }
            _loc2_++;
         }
      }
      
      override public function ResSendRoleInfo() : void
      {
         if(_player1)
         {
            ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_KEY_SET,_player1.userVo);
         }
         if(_player2)
         {
            ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_KEY_SET,_player2.userVo);
         }
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < mcs.length)
         {
            _loc1_ = mcs[_loc2_];
            if(_loc1_ && _loc1_.parent.contains(_loc1_))
            {
               _loc1_.stop();
               _loc1_.parent.removeChild(_loc1_);
            }
            _loc2_++;
         }
         mcs.length = 0;
         super.destroy();
         EventManager.off("buzhuoshibai",this.buzhuoshibai);
         EventManager.off("buzhuochenggong",this.buzhuochenggong);
         EventManager.off("feng_tip",this.feng_tip);
      }
   }
}

