package viewers.container
{
   import com.game.engine.core.GameFrame;
   import controllers.battle.EntityDeadCmd;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.constants.Const;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.proxys.DungeonRoleProxy;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.BodyType;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class SuoyungeABattleMap extends BattleMap
   {
      
      private var _uvos:Vector.<UserVO> = new Vector.<UserVO>();
      
      private var _uvoOlds:Vector.<UserVO> = new Vector.<UserVO>();
      
      public function SuoyungeABattleMap()
      {
         super();
      }
      
      override protected function createPlayer() : void
      {
         var _loc9_:* = null;
         var _loc7_:int = 0;
         var _loc3_:UserVO = null;
         var _loc5_:Object = null;
         var _loc2_:Object = null;
         var _loc6_:RoleConfigVO = null;
         var _loc12_:RoleConfigVO = null;
         var _loc4_:String = null;
         var _loc10_:UserVO = null;
         var _loc11_:RoleConfigVO = null;
         var _loc8_:int = 0;
         var _loc1_:String = null;
         var _loc13_:SkillConfigVO = null;
         _loc7_ = 0;
         while(_loc7_ < UserModelManager.getIns().getCurretPlayerInfo().pMode)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().getUserVoBypNum(_loc7_ + 1);
            _loc3_ = _loc3_.getRootUservo();
            _loc3_.entitieId = UserVO.EID;
            if(_loc3_.children)
            {
               _loc3_.children.entitieId = _loc3_.entitieId;
            }
            _loc5_ = _loc3_.cloneToObject();
            _loc2_ = _loc3_.children.cloneToObject();
            _loc5_.showFashion = _loc3_.showFashion;
            _loc5_.isFixed = true;
            _loc2_.isFixed = true;
            _loc2_.showFashion = _loc3_.children.showFashion;
            _loc6_ = DungeonRoleProxy(ApplicationFacade.getInstance().retrieveProxy("DungeonRole")).getManByDugeonID(this._levInfo.id,_loc3_.charID);
            _loc12_ = DungeonRoleProxy(ApplicationFacade.getInstance().retrieveProxy("DungeonRole")).getManByDugeonID(this._levInfo.id,_loc3_.charID + 5);
            for(_loc4_ in _loc5_)
            {
               if(_loc6_.hasOwnProperty(_loc4_))
               {
                  _loc5_[_loc4_] = _loc6_[_loc4_];
               }
            }
            for(_loc4_ in _loc2_)
            {
               if(_loc12_.hasOwnProperty(_loc4_))
               {
                  _loc2_[_loc4_] = _loc12_[_loc4_];
               }
            }
            _loc5_.campId = _loc3_.campId;
            _loc2_.campId = _loc3_.campId;
            delete _loc5_.children;
            delete _loc5_.currentChildern;
            delete _loc2_.parent;
            _loc10_ = new UserVO();
            _loc10_.entitieId = _loc3_.entitieId;
            _loc10_.children = new UserVO();
            _loc10_.children.parent = _loc10_;
            _loc10_.buildFromObject(_loc5_);
            _loc10_.children.buildFromObject(_loc2_);
            _loc11_ = ManModelManager.getIns().getManById(_loc10_.charID,"role");
            _loc11_ = _loc11_.clone();
            _loc11_.fightConfig = _loc11_.fightConfig.clone();
            _loc10_.configVo = _loc11_;
            _loc8_ = _loc10_.charID + 5;
            _loc10_.children.charID = _loc8_;
            _loc10_.children.entitieId = _loc10_.entitieId;
            _loc11_ = ManModelManager.getIns().getManById(_loc8_,"role");
            _loc11_ = _loc11_.clone();
            if(UserModelManager.hasOpenProfession(_loc10_.charID))
            {
               _loc11_.fightConfig = _loc11_.fightConfig.clone();
            }
            _loc10_.children.configVo = _loc11_;
            for(_loc1_ in _loc10_.configVo.skills)
            {
               _loc13_ = _loc10_.configVo.skills[_loc1_];
               _loc13_.level = 0;
               _loc13_.level = 10;
               if(_loc1_.indexOf("ttack") > -1)
               {
                  _loc13_.level = 1;
                  _loc13_.level2 = 11;
               }
               else if(_loc1_.indexOf("effect") > -1)
               {
                  _loc13_.level = _loc6_[_loc1_ + "Lev"];
                  _loc13_.level2 = _loc6_[_loc1_ + "Lev"] + 10;
                  _loc13_.updateBuff();
                  _loc13_.awakeSKId = _loc3_.configVo.skills[_loc1_].awakeSKId;
                  _loc13_.awakeSkLev = _loc3_.configVo.skills[_loc1_].awakeSkLev;
               }
            }
            for(_loc1_ in _loc10_.children.configVo.skills)
            {
               _loc13_ = _loc10_.children.configVo.skills[_loc1_];
               _loc13_.level = 0;
               _loc13_.level2 = 10;
               if(_loc1_.indexOf("ttack") > -1)
               {
                  _loc13_.level = 1;
                  _loc13_.level2 = 11;
               }
               else if(_loc1_.indexOf("effect") > -1)
               {
                  _loc13_.level = _loc12_[_loc1_ + "Lev"];
                  _loc13_.level2 = _loc12_[_loc1_ + "Lev"] + 10;
                  _loc13_.updateBuff();
                  _loc13_.awakeSKId = _loc3_.children.configVo.skills[_loc1_].awakeSKId;
                  _loc13_.awakeSkLev = _loc3_.children.configVo.skills[_loc1_].awakeSkLev;
               }
            }
            _uvos.push(_loc10_);
            _uvoOlds.push(UserModelManager.getIns().getCurretPlayerInfo().getUserVoBypNum(_loc7_ + 1));
            _loc10_.x = _loc10_.children.x = _levInfo.birthPoint.x;
            _loc10_.y = _loc10_.children.y = _levInfo.birthPoint.y;
            if(_loc3_.currentChildern)
            {
               _loc10_.currentChildern = _loc10_.children;
            }
            else
            {
               _loc10_.currentChildern = null;
            }
            _loc10_ = _loc10_.getCurrentUVO();
            createPlayer1(_loc10_,_loc10_.ps,false);
            _loc7_++;
         }
      }
      
      override protected function creteExitGateway() : void
      {
         super.creteExitGateway();
         try
         {
            map.createItem(new Rectangle(0,532,2400,10),"ground",BodyType.STATIC);
         }
         catch(error:Error)
         {
         }
      }
      
      private function updatebottom(param1:UserVO) : void
      {
         ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_KEY_SET,param1);
      }
      
      override public function addNewPet(param1:UserVO) : void
      {
      }
      
      override public function setPetOnOff(param1:UserVO) : void
      {
      }
      
      override public function createPlayer1(param1:UserVO, param2:int, param3:Boolean) : void
      {
         var _loc9_:int = 0;
         var _loc5_:UserVO = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         if(param1.isFixed == false)
         {
            _loc9_ = 0;
            while(_loc9_ < _uvos.length)
            {
               _loc5_ = _uvos[_loc9_];
               if(_uvos[_loc9_].ps == param1.ps)
               {
                  _loc6_ = param1.x;
                  _loc8_ = param1.y;
                  param1 = _loc5_;
                  if(_loc5_.currentChildern)
                  {
                     param1 = _loc5_.children;
                  }
                  param1.x = _loc6_;
                  param1.y = _loc8_;
                  _loc5_.onStart();
                  _loc5_.onBattle();
                  if(_loc5_.children)
                  {
                     _loc5_.children.x = _loc6_;
                     _loc5_.children.y = _loc8_;
                     _loc5_.children.onStart();
                     _loc5_.children.onBattle();
                  }
                  break;
               }
               _loc9_++;
            }
         }
         var _loc7_:Boolean = false;
         if(param1.x == -1 && param1.y == -1)
         {
            param1.x = _levInfo.birthPoint.x;
            param1.y = _levInfo.birthPoint.y;
            _loc7_ = true;
         }
         var _loc4_:RoleEntity = createPlayerByUerVO(param1,param3);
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
         _loc4_.showTitle();
         _loc4_.showWing();
         _loc4_.updateWalk_Run_Jump();
         if(_loc7_)
         {
            reStart();
         }
         _camera.follow(_player1,_player2);
         ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",param1);
         GameFrame.juggler.delayCall(updatebottom,100,param1);
      }
      
      override protected function OnChangeProfessionAfter(param1:PlayerEntity) : void
      {
         super.OnChangeProfessionAfter(param1);
         var _loc2_:UserVO = param1.userVo;
         if(_loc2_.getRootUservo().entitieId == UserModelManager.getIns().playerUserVo1.entitieId)
         {
            if(_loc2_.currentChildern)
            {
               UserModelManager.getIns().playerUserVo1.currentChildern = UserModelManager.getIns().playerUserVo1.children;
               UserModelManager.getIns().playerUserVo1.currentChildern.changeCD = _loc2_.currentChildern.changeCD;
            }
            else
            {
               UserModelManager.getIns().playerUserVo1.changeCD = _loc2_.parent.changeCD;
               UserModelManager.getIns().playerUserVo1.currentChildern = null;
            }
            UserModelManager.getIns().playerUserVo1.mode = UserModelManager.getIns().playerUserVo1.children.mode = 1;
         }
         else if(_loc2_.getRootUservo().entitieId == UserModelManager.getIns().playerUserVo2.entitieId)
         {
            if(_loc2_.currentChildern)
            {
               UserModelManager.getIns().playerUserVo2.currentChildern = UserModelManager.getIns().playerUserVo2.children;
               UserModelManager.getIns().playerUserVo2.currentChildern.changeCD = _loc2_.currentChildern.changeCD;
            }
            else
            {
               UserModelManager.getIns().playerUserVo2.changeCD = _loc2_.parent.changeCD;
               UserModelManager.getIns().playerUserVo2.currentChildern = null;
            }
            UserModelManager.getIns().playerUserVo2.mode = UserModelManager.getIns().playerUserVo2.children.mode = 1;
         }
      }
      
      override public function ChangeProfession(param1:PlayerEntity) : void
      {
         super.ChangeProfession(param1);
      }
      
      private function getBirth(param1:UserVO) : Point
      {
         var _loc3_:int = 0;
         var _loc2_:Point = null;
         if(_uvos.length > 1)
         {
            _loc3_ = 0;
            while(_loc3_ < _uvos.length)
            {
               if(_uvos[_loc3_].isDie == false)
               {
                  _loc2_ = new Point();
                  _loc2_.x = _uvos[_loc3_].x;
                  _loc2_.y = _uvos[_loc3_].y;
               }
               _loc3_++;
            }
            if(!_loc2_)
            {
               _loc2_ = new Point(EntityDeadCmd.DeadPoint.x,EntityDeadCmd.DeadPoint.y);
            }
         }
         else
         {
            _loc2_ = new Point(param1.x,param1.y);
         }
         return _loc2_;
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         super.onKeyDown(param1);
      }
      
      override protected function OnCheckKey_E(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 69 && _player1.userVo.currentHorser == null)
         {
            if(_player1.userVo.getCurrentUVO().mode == 1)
            {
               ApplicationFacade.getInstance().sendNotification("nfItemMode",{"user":_player1.userVo.getCurrentUVO()});
               UserModelManager.getIns().playerUserVo1.mode = _player1.userVo.getCurrentUVO().mode;
               UserModelManager.getIns().playerUserVo1.children.mode = _player1.userVo.getCurrentUVO().mode;
            }
            else
            {
               ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":_player1.userVo.getCurrentUVO()});
               UserModelManager.getIns().playerUserVo1.mode = _player1.userVo.getCurrentUVO().mode;
               UserModelManager.getIns().playerUserVo1.children.mode = _player1.userVo.getCurrentUVO().mode;
            }
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2 && _player2.userVo.currentHorser == null)
         {
            if(param1.keyCode == 109)
            {
               if(_player2.userVo.getCurrentUVO().mode == 1)
               {
                  ApplicationFacade.getInstance().sendNotification("nfItemMode",{"user":_player2.userVo.getCurrentUVO()});
                  UserModelManager.getIns().playerUserVo2.mode = _player2.userVo.getCurrentUVO().mode;
                  UserModelManager.getIns().playerUserVo2.children.mode = _player2.userVo.getCurrentUVO().mode;
               }
               else
               {
                  ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":_player2.userVo.getCurrentUVO()});
                  UserModelManager.getIns().playerUserVo2.mode = _player2.userVo.getCurrentUVO().mode;
                  UserModelManager.getIns().playerUserVo2.children.mode = _player2.userVo.getCurrentUVO().mode;
               }
            }
         }
      }
      
      override protected function updateUservo(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         _loc3_ = 0;
         _loc3_ = 0;
         while(_loc3_ < _uvos.length)
         {
            _uvos[_loc3_].advanceTime(param1);
            _loc2_ = _uvos[_loc3_];
            if(_loc2_.getRootUservo().entitieId == UserModelManager.getIns().playerUserVo1.entitieId)
            {
               UserModelManager.getIns().playerUserVo1.getCurrentUVO().x = _loc2_.getCurrentUVO().x;
               UserModelManager.getIns().playerUserVo1.getCurrentUVO().y = _loc2_.getCurrentUVO().y;
            }
            else if(UserModelManager.getIns().playerUserVo2 && _loc2_.getRootUservo().entitieId == UserModelManager.getIns().playerUserVo2.entitieId)
            {
               UserModelManager.getIns().playerUserVo2.getCurrentUVO().x = _loc2_.getCurrentUVO().x;
               UserModelManager.getIns().playerUserVo2.getCurrentUVO().y = _loc2_.getCurrentUVO().y;
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _uvoOlds.length)
         {
            _uvoOlds[_loc3_].advanceTimeChangeCD(param1);
            _loc3_++;
         }
      }
      
      override public function createMagicWeapon(param1:UserVO, param2:Boolean) : void
      {
      }
      
      override public function createMagicWeapon2(param1:UserVO, param2:Boolean) : void
      {
      }
      
      override public function destroy() : void
      {
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.getCurrentUVO().mode = 3;
            ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":UserModelManager.getIns().playerUserVo1.getCurrentUVO()});
            UserModelManager.getIns().playerUserVo1.mode = 1;
            UserModelManager.getIns().playerUserVo1.children.mode = 1;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.getCurrentUVO().mode = 3;
            ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":UserModelManager.getIns().playerUserVo2.getCurrentUVO()});
            UserModelManager.getIns().playerUserVo2.mode = 1;
            UserModelManager.getIns().playerUserVo2.children.mode = 1;
         }
         super.destroy();
      }
   }
}

