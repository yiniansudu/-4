package viewers.entitys.man
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.clearTimeout;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   import models.DragonParamLoader;
   import models.GameData;
   import models.ai.acs.WalkToAI;
   import models.ai.acs.WalkToAI2;
   import models.configs.CommonConfig;
   import models.configs.ShipConfigVO;
   import models.constants.GroupType;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.DragonResourceManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.MusicManager;
   import models.managers.RecordNewManager;
   import models.managers.ResourceManager;
   import models.managers.SkillDebugModelManager;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.managers.WingResourceManager;
   import models.proxys.FashionEffectsProxy;
   import models.vo.BodyUserData;
   import models.vo.BuffVO;
   import models.vo.DropVO;
   import models.vo.FashionEffectsVO;
   import models.vo.FightAttributeVO;
   import models.vo.ManConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.FriendVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ZhouYinVo;
   import modules.ApplicationFacade;
   import modules.chatPrivate.mvc.model.ChatPrivateProxy;
   import modules.title.model.TitleModelManager;
   import modules.utils.MenuManager;
   import nape.callbacks.InteractionCallback;
   import nape.dynamics.Arbiter;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.component.AnimationMovieclip;
   import viewers.component.EquipEffect;
   import viewers.component.HeadBuffIcon;
   import viewers.component.TitleView;
   import viewers.entitys.Entity;
   import viewers.entitys.horses.HorseEntity;
   import viewers.entitys.man.enemys.skills.Buff9902101;
   import viewers.entitys.man.parts.WingEntity;
   import viewers.entitys.man.pets.PetEntity;
   import viewers.entitys.man.skills.ring.RingSkill17;
   import viewers.entitys.man.skills.ring.RingSkill18;
   import viewers.entitys.man.skills.ring.RingTanYuSkill;
   import viewers.entitys.man.skills.szs.SZ;
   import viewers.entitys.man.skills.szs.SZSummer;
   import viewers.entitys.man.skills.szs.SZTongTian;
   import viewers.entitys.man.skills.szs.SZ_Birth11;
   import viewers.entitys.man.skills.szs.SZ_DY_Taisan;
   import viewers.entitys.man.skills.szs.SZ_DY_XZ;
   import viewers.entitys.man.skills.szs.SZ_DY_ZZ;
   import viewers.entitys.man.skills.szs.SZ_JiJia;
   import viewers.entitys.man.skills.szs.SZ_Midautumn;
   import viewers.entitys.man.skills.szs.SZ_XuanYu;
   import viewers.entitys.man.skills.szs.SZ_YinLong;
   import viewers.entitys.man.skills.szs.SZ_Yingyang;
   import viewers.entitys.man.skills.szs.SZ_YtuXZ;
   import viewers.entitys.man.skills.szs.SZ_YueGong;
   import viewers.entitys.man.skills.szs.SpringFestivalSzSkill;
   import viewers.entitys.man.skills.szs.WSJSzSkill;
   import viewers.entitys.man.skills.szs.ZLWSzSkill;
   import viewers.entitys.others.BattleExitGateway;
   import viewers.entitys.others.BuffEffectEntity;
   import viewers.entitys.weapons.MagicWeaponEntity;
   import viewers.entitys.weapons.TakeTitle;
   
   public class RoleEntity extends PlayerEntity
   {
      
      private var _fashionEff0:Armature;
      
      private var _fashionEff1:Armature;
      
      protected var _bleedBar:MovieClip;
      
      private var _bleedBarInter:int = 0;
      
      private var _inGateWay:Entity;
      
      private var _magicWeaponEntity:MagicWeaponEntity;
      
      private var _magicWeaponEntity2:MagicWeaponEntity;
      
      private var _oldLev:int;
      
      private var _name:TextField;
      
      private var _title:TitleView;
      
      public var isKillByDeadEntity:Boolean;
      
      private var _tanSkill:SkillConfigVO;
      
      protected var _skillConfigVo5:SkillConfigVO;
      
      protected var _wingEntity:WingEntity;
      
      protected var _cbMcs:Object = {};
      
      private var _bleedy:Number = 0;
      
      private var _hitWall:Boolean;
      
      public var birthId:int;
      
      private var _pickAddSpeed:Number = 0;
      
      private var ringTanYuSKill:RingTanYuSkill;
      
      private var ringSKill17:RingSkill17;
      
      private var ringSKill18:RingSkill18;
      
      private var _headBuffIcons:HeadBuffIcon;
      
      protected var logCurrSkillTime:int;
      
      protected var startRecord:Boolean;
      
      private var logCurr:Object = {};
      
      private var logCDs:Object = {};
      
      private var _buff9902101:Buff9902101;
      
      private var _weaponEffect:EquipEffect = new EquipEffect();
      
      private var _equipEffect:EquipEffect = new EquipEffect();
      
      private var _takeZhouYins:Array;
      
      private var _takeTitle:TakeTitle;
      
      protected var _powerAddHis:Object;
      
      private var _currSoar:Number;
      
      public function RoleEntity()
      {
         super();
      }
      
      public function get buff9902101() : Buff9902101
      {
         return _buff9902101;
      }
      
      public function getInGateWay() : Boolean
      {
         return _inGateWay != null;
      }
      
      public function get magicWeaponEntity() : MagicWeaponEntity
      {
         return _magicWeaponEntity;
      }
      
      public function get magicWeaponEntity2() : MagicWeaponEntity
      {
         return _magicWeaponEntity2;
      }
      
      public function set oldLev(param1:int) : void
      {
         _oldLev = param1;
      }
      
      override public function handKey(param1:uint, param2:int) : void
      {
         var _loc3_:String = null;
         var _loc4_:* = 0;
         if(userVo && userVo.isCatchingPet)
         {
            return;
         }
         if(this.userVo && this.userVo.buff_sleep_on_hurtMan)
         {
            if(param1 != 72 && param1 != 103)
            {
               return;
            }
         }
         super.handKey(param1,param2);
         if(param2 == 1 && this.userVo && (this.userVo.type == "role" || this.userVo.type == ManType.HORSE))
         {
            _loc4_ = 0;
            _loc3_ = null;
            _loc4_ = uint(userVo.keyBoard.getKeyCodeByAction(301));
            if(_loc4_ > 0 && _loc4_ == param1)
            {
               _loc3_ = keyboard.getKeyName(_loc4_);
               if(userVo.isPk == false && userVo.isQc == false)
               {
                  ApplicationFacade.getInstance().sendNotification("nfOnOffPet",{"pNum":this.userVo.ps});
               }
            }
         }
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc17_:String = null;
         var _loc5_:Array = null;
         var _loc16_:String = null;
         var _loc9_:* = 0;
         var _loc3_:String = null;
         var _loc10_:int = 0;
         var _loc2_:Body = null;
         var _loc6_:int = 0;
         var _loc8_:Vec2 = null;
         _loc8_ = null;
         var _loc13_:int = 0;
         var _loc11_:Array = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         _loc11_ = null;
         var _loc12_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc15_:Boolean = false;
         if(canManipulate == false && !((param1 == 87 || param1 == 38) && _inGateWay))
         {
            if(param1 != 32 && param1 != 96 && (param1 != 72 && param1 != 103))
            {
               return;
            }
         }
         if((param1 == 87 || param1 == 38) && _inGateWay)
         {
            if(this.userVo.isTeam && this.userVo.isTeamMe == false)
            {
               return;
            }
            if(BattleExitGateway(_inGateWay) && BattleExitGateway(_inGateWay).properties.properties.hasOwnProperty("transPos"))
            {
               _loc17_ = BattleExitGateway(_inGateWay).properties.properties.transPos;
               _loc5_ = _loc17_.split(",");
               this.bodyPosition.setxy(_loc5_[0],_loc5_[1]);
               return;
            }
            if(BattleExitGateway(_inGateWay) && BattleExitGateway(_inGateWay).properties.properties.hasOwnProperty("transScreen"))
            {
               if(BattleExitGateway(_inGateWay).display.visible == false)
               {
                  return;
               }
            }
            ApplicationFacade.getInstance().sendNotification("enterGateway",{
               "battleId":BattleExitGateway(_inGateWay).battleId,
               "down":BattleExitGateway(_inGateWay).properties.properties.down,
               "objvo":BattleExitGateway(_inGateWay).properties
            });
            return;
         }
         checkDownW(param1);
         super.onKeyDown(param1);
         if(getNeedJumpDown())
         {
            _loc9_ = 0;
            if(userVo)
            {
               _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(21));
            }
            if(_loc9_ > 0)
            {
               _loc16_ = keyboard.getKeyName(_loc9_);
            }
            else
            {
               _loc16_ = "S";
            }
            if(userVo)
            {
               _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(6));
            }
            if(_loc9_ > 0)
            {
               _loc3_ = keyboard.getKeyName(_loc9_);
            }
            else
            {
               _loc3_ = "K";
            }
            if(_inWater && _onGround)
            {
               if(_grounds.length == 0)
               {
                  this._onGround = false;
               }
            }
            if(_onGround && param1 == _loc9_ && keyboard.pressed(_loc16_) && keyboard.justPressed(_loc3_))
            {
               _loc10_ = 0;
               while(_loc10_ < _grounds.length)
               {
                  _loc2_ = _grounds[_loc10_];
                  if(!(BodyUserData(_loc2_.userData.data).group == "ground" || BodyUserData(_loc2_.userData.data).group == GroupType.ICE))
                  {
                     _onGround = false;
                     _loc2_.userData.data.collisionMask = _loc2_.shapes.at(0).filter.collisionMask;
                     _loc6_ = 0;
                     while(_loc6_ < _loc2_.shapes.length)
                     {
                        _loc2_.shapes.at(_loc6_).filter.collisionMask = ~this._body.shapes.at(0).filter.collisionGroup;
                        _loc6_++;
                     }
                     _needChangeFloor.push(_loc2_);
                     toJumpDown();
                  }
                  _loc10_++;
               }
               return;
            }
            if(_inWater && param1 == _loc9_ && keyboard.pressed(_loc16_) && keyboard.justPressed(_loc3_))
            {
               _loc8_ = _body.velocity;
               _loc8_.y = _jump1HeightMaxWater + _addJumpVelocity.y;
               maxVelocity.y = Math.abs(_loc8_.y);
               toJumpDown();
            }
            else if(getStayInSky() && param1 == _loc9_ && keyboard.pressed(_loc16_) && keyboard.justPressed(_loc3_))
            {
               _loc8_ = _body.velocity;
               _loc8_.y = _jump1HeightMaxWater + _addJumpVelocity.y;
               maxVelocity.y = Math.abs(_loc8_.y);
               toJumpDown();
               cancelStayInSKy();
            }
         }
         var _loc14_:int = userVo.keyBoard.getSkillActionByKey(param1);
         var _loc7_:String = ActionState.getName(_loc14_);
         if(manConfigVo.skills[_loc7_] == null || userVo.isRun)
         {
            _loc14_ = 0;
         }
         if(manConfigVo.skills[_loc7_] && manConfigVo.skills[_loc7_].closed)
         {
            _loc14_ = 0;
         }
         if(_loc14_ > 0)
         {
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isZuoLu())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.zuolu[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_HuanXI())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.huanxi[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_JB())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.jubo[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_TuoTa())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.tuota[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_JinZuo())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.jinzuo[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_GuoJian())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.guojian[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && (BattleModelManager.getIns().levelInfo.isLuoHan_KanMeng() || BattleModelManager.getIns().levelInfo.isLuoHan_XianLong() || BattleModelManager.getIns().levelInfo.isLuoHan_HuFu() || BattleModelManager.getIns().levelInfo.isLuoHan_TanShou() || BattleModelManager.getIns().levelInfo.isLuoHan_CanMei() || BattleModelManager.getIns().levelInfo.isLuoHan_BuDai()))
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.kanmeng[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_ChenShi())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.chenshi[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_DaXian())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.daxian[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_BaJiao())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.daxian[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_XiaoShi())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.xiaoshi[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_WaEr())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.waer[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isYunChuan())
         {
            var _loc18_:* = _loc13_ = this.userVo.charID;
            _loc14_ = 0;
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isWYRat())
         {
            _loc18_ = _loc13_ = this.userVo.charID;
            _loc14_ = 0;
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isDiZan_Baozhu())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.xiaoshi[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isDiZan_BaoYin())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.baoyin[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isDiZan_TanTuo())
         {
            _loc13_ = this.userVo.charID;
            _loc11_ = UserModelManager.tantuo[_loc13_];
            if(_loc11_ && _loc11_.indexOf(_loc14_) > -1)
            {
               _loc14_ = 0;
            }
         }
         if(_loc14_ > 0)
         {
            _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(6));
            _loc12_ = getMpEnough(_loc14_);
            _loc4_ = getSillOpen(_loc14_);
            _loc15_ = getCdOk(_loc14_);
            if(_canNotMJSBuff)
            {
               _loc4_ = false;
            }
            if(_loc12_ && _loc4_ && _loc15_)
            {
               toSkill(_loc14_);
               return;
            }
            if(userVo.isPk && userVo.campId != 1)
            {
               return;
            }
         }
         _loc9_ = 0;
         _loc16_ = null;
         if(userVo && userVo.type == "role" && userVo.isRun == false && userVo.currentHorser == null && !_buff_jing_zu && !hasBuffType(87) && !hasBuffType(3) && !canNotMJSBuff && !_buff_cheng_mo && userVo.isPk == false && userVo.isQc == false && userVo.isPKBoss == false && userVo.isFixed == false && userVo.isTeam == false)
         {
            _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(200));
            if(this.userVo.canNotEnterHore)
            {
               _loc9_ = 0;
            }
            if(_loc9_ > 0)
            {
               _loc16_ = keyboard.getKeyName(_loc9_);
            }
            if(_loc16_ && keyboard.justPressed(_loc16_))
            {
               ApplicationFacade.getInstance().sendNotification("cmdRoleEnterHorse",{"oldEntity":this},"Z");
            }
         }
         else if(userVo && userVo.type == ManType.HORSE && userVo.isRun == false && !_buff_jing_zu && !hasBuffType(87) && !hasBuffType(3) && !canNotMJSBuff && !_buff_cheng_mo && userVo.isPk == false && userVo.isQc == false && userVo.isPKBoss == false && userVo.isFixed == false && userVo.isTeam == false)
         {
            _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(200));
            if(BattleModelManager.getIns().levelInfo.isNewPlayer)
            {
               _loc9_ = 0;
            }
            if(_loc9_ > 0)
            {
               _loc16_ = keyboard.getKeyName(_loc9_);
            }
            if(_loc16_ && keyboard.justPressed(_loc16_))
            {
               HorseEntity(this).roleExit();
            }
         }
         _loc9_ = 0;
         _loc16_ = null;
         if(_magicWeaponEntity && !_magicWeaponEntity.isPutDown)
         {
            if(userVo)
            {
               _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(1002));
            }
            if(_loc9_ > 0)
            {
               _loc16_ = keyboard.getKeyName(_loc9_);
            }
            if(_loc16_ && keyboard.justPressed(_loc16_))
            {
               _magicWeaponEntity.skill(71);
            }
         }
         if(_magicWeaponEntity2)
         {
            if(userVo)
            {
               _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(1003));
            }
            if(_loc9_ > 0)
            {
               _loc16_ = keyboard.getKeyName(_loc9_);
            }
            if(_loc16_ && keyboard.justPressed(_loc16_))
            {
               _magicWeaponEntity2.skill(71);
            }
         }
         _loc16_ = null;
         _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(ActionState.WU_SHUAN));
         if(_loc9_ > 0)
         {
            _loc16_ = keyboard.getKeyName(_loc9_);
         }
         if(_loc16_ && keyboard.justPressed(_loc16_) && userVo.isPk == false && userVo.isQc == false)
         {
            toWuShuan();
         }
         if(userVo.isRun == false && this.getType() == "role" && (this.userVo.children || this.userVo.parent) && userVo.isTeam == false)
         {
            _loc16_ = null;
            _loc9_ = uint(userVo.keyBoard.getKeyCodeByAction(401));
            if(_loc9_ > 0)
            {
               _loc16_ = keyboard.getKeyName(_loc9_);
               if(UserModelManager.hasOpenProfession(this.userVo.get1CharID()) && _loc16_ && keyboard.justPressed(_loc16_) && userVo.isQc == false && userVo.isPk == false)
               {
                  ApplicationFacade.getInstance().sendNotification("cmdChnageProfession",this);
               }
            }
         }
         if(userVo.isRun == false && this.getType() == "role" && (this.userVo.children || this.userVo.parent) && userVo.isTeam == false)
         {
            if(UserModelManager.hasOpenProfession(this.userVo.get1CharID()) && userVo.isQc == false && userVo.isPk == false)
            {
               if(keyboard.justPressed("ONE"))
               {
                  LocalServerMethod.changePro(1,this);
               }
               else if(keyboard.justPressed("TWO"))
               {
                  LocalServerMethod.changePro(2,this);
               }
               else if(keyboard.justPressed("THREE"))
               {
                  LocalServerMethod.changePro(3,this);
               }
               else if(keyboard.justPressed("FOUR"))
               {
                  LocalServerMethod.changePro(4,this);
               }
               else if(keyboard.justPressed("FIVE"))
               {
                  LocalServerMethod.changePro(5,this);
               }
               else if(keyboard.justPressed("SIX"))
               {
                  LocalServerMethod.changePro(6,this);
               }
               else if(keyboard.justPressed("SEVEN"))
               {
                  LocalServerMethod.changePro(7,this);
               }
            }
         }
      }
      
      protected function checkDownW(param1:uint) : void
      {
      }
      
      protected function getCdOk(param1:int) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:String = null;
         var _loc4_:SkillConfigVO = null;
         var _loc5_:int = 0;
         if(this.userVo.type == "role")
         {
            _loc3_ = ActionState.getName(param1);
            _loc4_ = _manConfigVo.skills[_loc3_];
            if(_loc4_)
            {
               _loc5_ = _loc4_.nowCD;
               _loc2_ = _loc5_ <= 0;
            }
            return _loc2_;
         }
         return true;
      }
      
      protected function toWuShuan() : void
      {
         var _loc6_:int = 0;
         var _loc2_:Class = null;
         var _loc1_:AnimationMovieclip = null;
         var _loc5_:SkillConfigVO = null;
         var _loc3_:Boolean = false;
         var _loc4_:ResourceVO = null;
         if(userVo.xp >= CommonConfig.xpMax || false && GameData.uid == 100)
         {
            _loc6_ = _actionState;
            _actionState = ActionState.WU_SHUAN;
            onAttacking();
            _actionState = _loc6_;
            this.userVo.getRootUservo().isWuShuan = this.userVo.getRootUservo().children.isWuShuan = true;
            this.userVo.isWuShuan = true;
            this.userVo.getRootUservo().wuShuanTime = this.userVo.getRootUservo().children.wuShuanTime = 15000;
            this.userVo.wuShuanTime = 15000;
            ApplicationFacade.getInstance().sendNotification("NF_PLAY_WU_SHUAN",this.userVo);
            userVo.xp = 0;
            this.userVo.getRootUservo().xp = this.userVo.getRootUservo().children.xp = 0;
            onC2();
            _loc2_ = AssetManager.getIns().getClass("mission","releaseWS");
            _loc1_ = new AnimationMovieclip(_loc2_,false);
            this.display.addChild(_loc1_);
            _loc3_ = true;
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.closeSuitSkill)
            {
               _loc3_ = false;
            }
            if(this.userVo.suitSkillId > 0 && _loc3_)
            {
               _loc5_ = SkillModelManager.getIns().getSkillConfigVOByID(this.userVo.suitSkillId);
               _loc5_.addBuff81 = 0;
               _loc5_.suckBloodNum = 0;
               _loc5_.backLashNum = 0;
               BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,_loc5_.id,0,this.userVo.type,this.userVo.campId);
               createMyBuffBySkillConfigVo(_loc5_,"");
               if(_loc5_.id != 6007500 && _loc5_.id != 6007600 && _loc5_.id != 6007700 && _loc5_.id != 6007800)
               {
                  checkZhaoHuan(_loc5_);
               }
               if(_loc5_.id == 6001400 || _loc5_.id == 6001500 || _loc5_.id == 6001600 || _loc5_.id == 6005100)
               {
                  new SZTongTian(this,_loc5_);
               }
               else if(_loc5_.id == 6001700 || _loc5_.id == 6001800 || _loc5_.id == 6001900 || _loc5_.id == 6004900)
               {
                  new ZLWSzSkill(this,_loc5_);
               }
               else if(_loc5_.id == 6002000 || _loc5_.id == 6002100 || _loc5_.id == 6002200 || _loc5_.id == 6005700)
               {
                  new WSJSzSkill(this,_loc5_);
               }
               else if(_loc5_.id == 6002600 || _loc5_.id == 6002700 || _loc5_.id == 6002800 || _loc5_.id == 6004700)
               {
                  new SpringFestivalSzSkill(this,_loc5_);
               }
               else if(_loc5_.id == 6002900 || _loc5_.id == 6003000 || _loc5_.id == 6003100 || _loc5_.id == 6005000)
               {
                  new SZSummer(this,_loc5_);
               }
               else if(_loc5_.id == 6003200 || _loc5_.id == 6003300 || _loc5_.id == 6003400 || _loc5_.id == 6005500)
               {
                  new SZ_DY_Taisan(this,_loc5_);
               }
               else if(_loc5_.id == 6003500 || _loc5_.id == 6003600 || _loc5_.id == 6003700 || _loc5_.id == 6005600)
               {
                  new SZ_DY_ZZ(this,_loc5_);
               }
               else if(_loc5_.id == 6004100 || _loc5_.id == 6004200 || _loc5_.id == 6004300 || _loc5_.id == 6005300)
               {
                  new SZ_DY_XZ(this,_loc5_);
               }
               else if(!(_loc5_.id == 6003800 || _loc5_.id == 6003900 || _loc5_.id == 6004000))
               {
                  if(_loc5_.id == 6005900 || _loc5_.id == 6006000 || _loc5_.id == 6006100 || _loc5_.id == 6006200)
                  {
                     new SZ_JiJia(this,_loc5_);
                  }
                  else if(_loc5_.id == 6006300 || _loc5_.id == 6006400 || _loc5_.id == 6006500 || _loc5_.id == 6006600)
                  {
                     new SZ_YinLong(this,_loc5_);
                  }
                  else if(_loc5_.id == 6006700 || _loc5_.id == 6006701 || _loc5_.id == 6006702 || _loc5_.id == 6006703 || _loc5_.id == 6006704 || _loc5_.id == 6006800 || _loc5_.id == 6006801 || _loc5_.id == 6006802 || _loc5_.id == 6006803 || _loc5_.id == 6006804 || _loc5_.id == 6006900 || _loc5_.id == 6006901 || _loc5_.id == 6006902 || _loc5_.id == 6006903 || _loc5_.id == 6006904 || _loc5_.id == 6007000 || _loc5_.id == 6007001 || _loc5_.id == 6007002 || _loc5_.id == 6007003 || _loc5_.id == 6007004 || _loc5_.id == 6006705 || _loc5_.id == 6006805 || _loc5_.id == 6006905 || _loc5_.id == 6007005 || _loc5_.id == 6006706 || _loc5_.id == 6006806 || _loc5_.id == 6006906 || _loc5_.id == 6007006)
                  {
                     new SZ_XuanYu(this,_loc5_);
                  }
                  else if(_loc5_.id == 6007100 || _loc5_.id == 6007200 || _loc5_.id == 6007300 || _loc5_.id == 6007400)
                  {
                     new SZ_Birth11(this,_loc5_);
                  }
                  else if(_loc5_.id == 6007500 || _loc5_.id == 6007600 || _loc5_.id == 6007700 || _loc5_.id == 6007800)
                  {
                     new SZ_Midautumn(this,_loc5_);
                  }
                  else if(_loc5_.id == 6007900 || _loc5_.id == 6008000 || _loc5_.id == 6008100 || _loc5_.id == 6008200)
                  {
                     new SZ_YtuXZ(this,_loc5_);
                  }
                  else if(_loc5_.id == 6008300 || _loc5_.id == 6008400 || _loc5_.id == 6008500 || _loc5_.id == 6008600)
                  {
                     new SZ_YueGong(this,_loc5_);
                  }
                  else if(_loc5_.id == 6009100 || _loc5_.id == 6009200 || _loc5_.id == 6009300 || _loc5_.id == 6009400 || _loc5_.id == 6009500)
                  {
                     new SZ_Yingyang(this,_loc5_);
                  }
                  else
                  {
                     try
                     {
                        _loc4_ = ResourceManager.getIns().getResourcesByID(_loc5_.resourceId);
                        if(_loc4_ && _loc4_.resourceType == 13)
                        {
                           new SZ_Yingyang(this,_loc5_);
                        }
                        else
                        {
                           new SZ(this,_loc5_);
                        }
                     }
                     catch(error:Error)
                     {
                     }
                  }
               }
            }
         }
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         if(MonsterConfigVO(param1.configVo).classType == 60011 || MonsterConfigVO(param1.configVo).classType == 60014)
         {
            param1.campId = this.userVo.campId;
            param1.ps = this.userVo.ps;
         }
         super.onCreateUVOAtZhaoHuan(param1);
      }
      
      protected function onC1() : void
      {
         if(deleted)
         {
            return;
         }
         if(userVo.isWuShuan == false)
         {
            this._display.filters = null;
            return;
         }
         var _loc1_:uint = uint(ManModelManager.getIns().getRoleXPColor(this.userVo.charID));
         TweenMax.to(this._display,1,{
            "glowFilter":{
               "color":_loc1_,
               "alpha":1,
               "blurX":10,
               "blurY":10,
               "strength":1,
               "quality":2
            },
            "onComplete":onC2
         });
      }
      
      protected function onC2() : void
      {
         if(deleted)
         {
            return;
         }
         if(userVo.isWuShuan == false)
         {
            this._display.filters = null;
            return;
         }
         var _loc1_:uint = uint(ManModelManager.getIns().getRoleXPColor(this.userVo.charID));
         TweenMax.to(this._display,1,{
            "glowFilter":{
               "color":_loc1_,
               "alpha":1,
               "blurX":30,
               "blurY":30,
               "strength":1,
               "quality":2
            },
            "onComplete":onC1
         });
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:*;
         var _zhouYinTake_:Object;
         var _zhouYinStack_:String;
         var _loc3_:Class = null;
         var _loc4_:AnimationMovieclip = null;
         var _loc6_:String = null;
         var _loc5_:String = null;
         if(!SimpleTextLog.Close4)
         {
            this.record(param1);
         }
         if(deleted)
         {
            return;
         }
         if(!isDie)
         {
            if(this.getType() == "monster" || this.getType() == "role" || this.getType() == ManType.HORSE || this.getType() == "pet")
            {
               if(this.userVo.isDie && isDie == false)
               {
                  setToDie();
                  if(_magicWeaponEntity && this.getType() == "role")
                  {
                     BattleModelManager.getIns().removeEntityByUid(_magicWeaponEntity.Id,true);
                     _magicWeaponEntity = null;
                  }
                  if(_magicWeaponEntity2 && this.getType() == "role")
                  {
                     BattleModelManager.getIns().removeEntityByUid(_magicWeaponEntity2.Id,true);
                     _magicWeaponEntity2 = null;
                  }
               }
               else if(this.userVo.level != _oldLev)
               {
                  _oldLev = this.userVo.level;
                  _loc3_ = AssetManager.getIns().getClass("mission","levelUp");
                  _loc4_ = new AnimationMovieclip(_loc3_,false);
                  this.display.addChild(_loc4_);
                  _loc6_ = ResourceManager.getIns().getAssetURLByName("sound");
                  _loc5_ = "levlUp";
                  MusicManager.getIns().playSoundEffect(_loc6_,_loc5_);
               }
            }
         }
         super.advanceTime(param1);
         for each(_loc2_ in _manConfigVo.skills)
         {
            if(_loc2_)
            {
               _loc2_.nowCD -= param1;
               if(_loc2_.nowCD <= 0)
               {
                  _loc2_.nowCD = 0;
               }
            }
         }
         if(_bleedBar)
         {
            updateBleed();
         }
         if(this._fashionEff0)
         {
            this._fashionEff0.advanceTime(param1 / 1000);
            try
            {
               if(this._fashionEff0.display.scaleX != this.direction)
               {
                  this._fashionEff0.display.scaleX = this.direction;
               }
            }
            catch(error:Error)
            {
            }
         }
         if(this._fashionEff1)
         {
            this._fashionEff1.advanceTime(param1 / 1000);
            try
            {
               if(this._fashionEff1.display.scaleX != this.direction)
               {
                  this._fashionEff1.display.scaleX = this.direction;
               }
            }
            catch(error:Error)
            {
            }
         }
         if(this._buff9902101)
         {
            this._buff9902101.advanceTime(param1);
         }
         if(this._takeZhouYins)
         {
            for each(_zhouYinTake_ in this._takeZhouYins)
            {
               try
               {
                  _zhouYinTake_.advanceTime(param1);
               }
               catch(_zhouYinAdvanceError_:Error)
               {
                  try
                  {
                     _zhouYinTake_.destroy();
                  }
                  catch(_zhouYinDestroyError_:Error)
                  {
                  }
                  this._takeZhouYins = null;
                  _zhouYinStack_ = _zhouYinAdvanceError_.getStackTrace();
                  SimpleTextLog.getIns().log("ZhouYin battle update disabled: " + _zhouYinAdvanceError_.toString() + (_zhouYinStack_ ? " stack=" + _zhouYinStack_ : ""));
                  break;
               }
            }
         }
         if(this._takeTitle)
         {
            this._takeTitle.advanceTime(param1);
         }
         try
         {
            _weaponEffect.advanceTime(param1 / 1000);
         }
         catch(error:Error)
         {
         }
         try
         {
            _equipEffect.advanceTime(param1 / 1000);
         }
         catch(error:Error)
         {
         }
      }
      
      protected function onAdvanceTimeBefore() : void
      {
         if(_wingEntity)
         {
            _wingEntity.advanceTime(this.direction,_nowAnimation);
         }
      }
      
      protected function getSillOpen(param1:int) : Boolean
      {
         var _loc3_:String = ActionState.getName(param1);
         var _loc5_:SkillConfigVO = _manConfigVo.skills[_loc3_];
         var _loc2_:int = _loc5_.level;
         return _loc2_ > 0;
      }
      
      protected function getMpEnough(param1:int) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc2_:int = getMp(param1);
         if(this.userVo.mp < _loc2_)
         {
            _loc3_ = false;
         }
         if(this.userVo.isPk && this.userVo.isMePk == false)
         {
            _loc3_ = true;
         }
         return _loc3_;
      }
      
      protected function getMp(param1:int) : int
      {
         var _loc4_:String = ActionState.getName(param1);
         var _loc5_:SkillConfigVO = _manConfigVo.skills[_loc4_];
         var _loc3_:int = _loc5_.level;
         var _loc2_:int = int(_loc5_.consumeMP[_loc3_ - 1]);
         if(_loc5_.awakeSKId > 0)
         {
            _loc5_ = getSkillConfigVo(param1);
            if(_loc5_)
            {
               _loc2_ = int(_loc5_.consumeMP[_loc3_ - 1]);
            }
         }
         return _loc2_;
      }
      
      protected function getNeedJumpDown() : Boolean
      {
         return _buff_jing_zu == false && !hasBuffType(87) && !hasBuffType(3);
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:* = null;
         var _loc3_:int = 0;
         var _loc1_:Number = Number(NaN);
         super.onBeginSkil();
         var _loc4_:int = -getMp(_actionState);
         this.userVo.updateMp(_loc4_,false);
         if(this.userVo.buff_useSkill_add_mp_per != 0 && _loc4_ != 0)
         {
            _loc4_ = this.userVo.buff_useSkill_add_mp_per * this.userVo.mpMax;
            this.userVo.updateMp(_loc4_,false);
            SimpleTextLog.getIns().log("this.userVo.buff_useSkill_add_mp_per=" + this.userVo.buff_useSkill_add_mp_per,_loc4_);
            ApplicationFacade.getInstance().sendNotification("NF_ENTITY_BUFF_USESKILL_ADD_MP",{
               "userVo":this.userVo,
               "value":_loc4_
            });
         }
         ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",this.userVo);
         if(_actionState == 71)
         {
            skill1();
         }
         else if(_actionState == 72)
         {
            skill2();
         }
         else if(_actionState == 73)
         {
            skill3();
         }
         else if(_actionState == 74)
         {
            skill4();
         }
         else if(_actionState == 75)
         {
            skill5();
         }
         else if(_actionState == 61)
         {
            skillJumpAttack();
         }
         else if(_actionState == 756)
         {
            aoyiSkill();
         }
         if(skillConfigVo.releaseAddPowerNum > 0)
         {
            if(!this._powerAddHis)
            {
               this._powerAddHis = {};
            }
            if(!this._powerAddHis.hasOwnProperty(skillConfigVo.id))
            {
               this._powerAddHis[skillConfigVo.id] = 0;
            }
            _loc3_ = int(this._powerAddHis[skillConfigVo.id]);
            _loc3_++;
            this._powerAddHis[skillConfigVo.id] = _loc3_;
            _loc1_ = skillConfigVo.releaseAddPowerNum - skillConfigVo.releaseAddPowerSub * (_loc3_ - 1);
            _loc1_ = Math.max(_loc1_,skillConfigVo.releaseAddPowerMin);
            SimpleTextLog.getIns().log2("================addpower",_loc1_);
            this.userVo.addPower(_loc1_);
         }
      }
      
      protected function aoyiSkill() : void
      {
      }
      
      protected function skillJumpAttack() : void
      {
      }
      
      protected function skill5() : void
      {
         if(!_skillConfigVo5)
         {
            _skillConfigVo5 = skillConfigVo;
         }
      }
      
      protected function skill4() : void
      {
      }
      
      protected function skill3() : void
      {
      }
      
      protected function skill2() : void
      {
      }
      
      protected function skill1() : void
      {
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         var _loc3_:FightAttributeVO = null;
         super.setUserVo(param1,param2);
         if(param2 is RoleConfigVO)
         {
            _loc3_ = RoleConfigVO(param2).fightConfig;
            if(_loc3_ != null)
            {
               _walkX_accelerationMax = _loc3_.xMove;
               _walkY_accelerationMax = _loc3_.yMove;
               _run_accelerationMax = _loc3_.xRun;
               _jump1HeightMax = _loc3_.jumpSpeed1;
               _jump2HeightMax = _loc3_.jumpSpeed2;
               _jump1HeightMaxLand = _loc3_.jumpSpeed1;
               _jump2HeightMaxLand = _loc3_.jumpSpeed2;
               _jump1HeightMaxWater = _loc3_.jumpSpeed1 * 2;
               _jump2HeightMaxWater = _loc3_.jumpSpeed2 * 2;
               param1.walkSpeed = _walkX_accelerationMax;
               this.checkSpeed();
            }
         }
         if(param2 is MonsterConfigVO || param2 is ShipConfigVO)
         {
            _walkX_accelerationMax = param1.walkSpeed;
            _walkY_accelerationMax = param1.walkSpeed;
            _run_accelerationMax = param1.walkSpeed;
         }
         if(param1.isPk && param1.campId != 1)
         {
            param1.walkSpeed = _run_accelerationMax;
         }
         _oldLev = param1.level;
      }
      
      private function checkSpeed() : void
      {
         var _loc1_:Number = Number(NaN);
         var _loc2_:Number = Number(NaN);
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isXuMiS())
         {
            _loc1_ = Number(TitleModelManager.getIns().takeJumpWalkSpeedTitle()[0]);
            _loc2_ = _jump1HeightMaxLand * _loc1_;
            this.addJumpVeloctity(0,_loc2_);
         }
      }
      
      private function addTitleWalkSpeed(param1:Number) : Number
      {
         var _loc2_:Number = Number(NaN);
         var _loc3_:Number = 0;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isXuMiS())
         {
            _loc2_ = Number(TitleModelManager.getIns().takeJumpWalkSpeedTitle()[1]);
            _loc3_ = param1 * _loc2_;
         }
         return _loc3_;
      }
      
      private function addTitleRunSpeed(param1:Number) : Number
      {
         var _loc2_:Number = Number(NaN);
         var _loc3_:Number = 0;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isXuMiS())
         {
            _loc2_ = Number(TitleModelManager.getIns().takeJumpWalkSpeedTitle()[1]);
            _loc3_ = param1 * _loc2_;
         }
         return _loc3_;
      }
      
      public function showName(param1:uint) : void
      {
         var _loc2_:TextField = new TextField();
         _loc2_.embedFonts = true;
         var _loc3_:TextFormat = new TextFormat("FZCuYuan-M03S",16,param1);
         _loc2_.defaultTextFormat = _loc3_;
         _loc2_.autoSize = "left";
         _loc2_.selectable = false;
         _loc2_.mouseEnabled = false;
         display.addChild(_loc2_);
         _loc2_.text = this.userVo.name;
         _loc2_.x = -_loc2_.textWidth / 2;
         _loc2_.y = -120;
         _loc2_.filters = [new GlowFilter(0,1,2,2,4)];
         _loc2_.cacheAsBitmap = true;
         _name = _loc2_;
         _bleedy = _name.y - 30;
      }
      
      public function showTitle() : void
      {
         if(_title && _title.parent && _title.parent.contains(_title))
         {
            _title.parent.removeChild(_title);
         }
         _title = null;
         if(!userVo.equipments)
         {
            return;
         }
         var _loc1_:int = 0;
         if(userVo.equipments && userVo.equipments.title)
         {
            _loc1_ = userVo.equipments.title.id;
         }
         var _loc2_:Boolean = false;
         _loc2_ = UserModelManager.isProfession2(this.userVo.charID);
         if(_loc2_)
         {
            if(userVo.equipments.wardRobeTitleTwo > 0)
            {
               _loc1_ = userVo.equipments.wardRobeTitleTwo;
            }
         }
         else if(userVo.equipments.wardRobeTitle > 0)
         {
            _loc1_ = userVo.equipments.wardRobeTitle;
         }
         if(_loc1_ > 0)
         {
            if(!(_takeTitle && _takeTitle.titleId == _loc1_))
            {
               if(_takeTitle)
               {
                  _takeTitle.destroy();
               }
               _takeTitle = new TakeTitle(this.userVo,_loc1_);
               _takeTitle.start();
            }
            _title = new TitleView(_loc1_);
            _title.mouseChildren = _title.mouseEnabled = false;
            display.addChild(_title);
            _title.x += _title.getOffsetX();
            if(_name)
            {
               _title.y = _name.y - 32;
            }
            else
            {
               _title.y = -144;
            }
            _bleedy = _title.y - 30;
         }
         else if(_takeTitle)
         {
            _takeTitle.destroy();
            _takeTitle = null;
         }
         updateHeadBuffIconPos();
      }
      
      private function updateHeadBuffIconPos() : void
      {
         var _loc1_:int = -_animationHeight - 10;
         if(_name)
         {
            _loc1_ -= 30;
         }
         if(_title)
         {
            _loc1_ -= 16;
         }
         if(_bleedBar)
         {
            _loc1_ -= _bleedBar.height + 30;
         }
         if(!this.manConfigVo.headBuffIconOffset)
         {
            this.manConfigVo.headBuffIconOffset = new Point();
         }
         _loc1_ += this.manConfigVo.headBuffIconOffset.y;
         if(_headBuffIcons)
         {
            _headBuffIcons.setX();
            _headBuffIcons.setY(_loc1_);
         }
      }
      
      public function showBuffIcon(param1:BuffVO) : void
      {
         var _loc2_:ResourceVO = null;
         _loc2_ = ResourceManager.getIns().getResourcesByID(param1.config.resourcesId);
         if(param1.config.type == 51 || param1.config.type == 52 || param1.config.type == 53 || param1.config.type == 54 || _loc2_ && _loc2_.icon2)
         {
            if(!_headBuffIcons)
            {
               _headBuffIcons = new HeadBuffIcon(this.display);
            }
            _headBuffIcons.add(param1);
            updateHeadBuffIconPos();
         }
      }
      
      public function removeBuffIcon(param1:BuffVO) : void
      {
         var _loc2_:ResourceVO = null;
         _loc2_ = ResourceManager.getIns().getResourcesByID(param1.config.resourcesId);
         if(param1.config.type == 51 || param1.config.type == 52 || param1.config.type == 53 || param1.config.type == 54 || _loc2_ && _loc2_.icon2)
         {
            if(_headBuffIcons)
            {
               _headBuffIcons.remove(param1);
               updateHeadBuffIconPos();
            }
         }
      }
      
      override public function handOnItem(param1:InteractionCallback) : void
      {
      }
      
      override public function getType() : String
      {
         return "role";
      }
      
      public function handOnDrop(param1:Entity) : void
      {
         var _loc2_:DropVO = param1.drovo;
         if(_loc2_.getIsLuX() == false)
         {
            param1.destory();
         }
      }
      
      public function inGateWay(param1:Entity) : void
      {
         _inGateWay = param1;
      }
      
      public function outGateWay(param1:Entity) : void
      {
         _inGateWay = null;
      }
      
      public function handCollide(param1:BodyUserData) : void
      {
      }
      
      public function wear() : void
      {
         if(this._armature && UserModelManager.getIns().isRole(this.userVo.charID))
         {
            ManResourceManager.getIns().wear(this._armature,this.userVo.equipments,this.userVo,this);
         }
      }
      
      public function updateFashion() : void
      {
         var _loc4_:String = null;
         var _loc1_:FashionEffectsVO = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         this.showFashionEffect(null);
         if(this.userVo && this.userVo.fashions && this.userVo.fashions.length == 2)
         {
            _loc4_ = this.userVo.fashions[0].originalFashionId + ";" + this.userVo.fashions[1].originalFashionId;
            _loc1_ = FashionEffectsProxy.getConfigBy_originalFashionId(_loc4_);
            if(_loc1_)
            {
               _loc3_ = 1;
               if(this.userVo.fashions[0].quality == this.userVo.fashions[1].quality)
               {
                  _loc3_ = int(this.userVo.fashions[0].quality);
               }
               this.showFashionEffect(AssetsURL.getAssetsUrl("fashionEffects/" + _loc1_.getUrlByQuality(_loc3_)));
            }
         }
         else if(this.userVo && this.userVo.equipments && this.userVo.equipments.armor)
         {
            _loc5_ = this.userVo.equipments.armor.id;
            _loc2_ = ItemVoManager.getIns().getEquipmentVoById(_loc5_).resourceId;
         }
         else
         {
            _equipEffect.showEquipByDragon(this.display.getChildAt(1) as Sprite,null,-1,null);
         }
      }
      
      override public function updateEquipEffect() : void
      {
         if(this.armature)
         {
            _weaponEffect.showWeaponByDragon(this.armature,this.userVo,this.userVo.currFashions[2]);
         }
         if(this.userVo.currEqiups && this.userVo.currEqiups.length > 1)
         {
            _equipEffect.showEquipByDragon(this.display.getChildAt(1) as Sprite,this.userVo,this.userVo.currEqiups[1],this);
         }
      }
      
      public function setMagicWeapon(param1:MagicWeaponEntity) : void
      {
         _magicWeaponEntity = param1;
      }
      
      public function setMagicWeapon2(param1:MagicWeaponEntity) : void
      {
         _magicWeaponEntity2 = param1;
      }
      
      override public function destory() : void
      {
         var _loc1_:Object = null;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         if(!deleted && !SimpleTextLog.Close4)
         {
            _loc1_ = {};
            _loc1_.id = this.manConfigVo.id;
            _loc1_.cds = [0,0,0,0,0,0,0,0,0];
            _loc1_.skills = [0,0,0,0,0,0,0,0,0];
            _loc5_ = ["attack1","attack2","attack3","attack4","effect1","effect2","effect3","effect4","effect5"];
            SimpleTextLog.getIns().log4("总结技能CD===========================",this.manConfigVo.id);
            for each(var _loc4_ in logCDs)
            {
               _loc3_ = 0;
               _loc6_ = 1;
               while(_loc6_ < _loc4_.length)
               {
                  _loc3_ += _loc4_[_loc6_].currTime - _loc4_[_loc6_ - 1].currTime;
                  _loc6_++;
               }
               SimpleTextLog.getIns().log4("技能= " + _loc4_[0].id," 平均CD=",int(_loc3_ / (_loc4_.length - 1)));
               _loc2_ = _loc5_.indexOf(_loc4_[0].name);
               _loc1_.cds[_loc2_] = int(_loc3_ / (_loc4_.length - 1)) || 0;
               _loc1_.skills[_loc2_] = _loc4_[0].id;
            }
            SimpleTextLog.getIns().log4("===========================总结技能CD");
            SkillDebugModelManager.getIns().addSkillCdLog(_loc1_);
         }
         this.display.mouseEnabled = false;
         this.display.buttonMode = false;
         this.display.removeEventListener("click",onRoleClick);
         this.display.filters = null;
         if(this.ringTanYuSKill)
         {
            this.ringTanYuSKill.destroy();
            this.ringTanYuSKill = null;
         }
         if(this.ringSKill17)
         {
            this.ringSKill17.destroy();
            this.ringSKill17 = null;
         }
         if(this.ringSKill18)
         {
            this.ringSKill18.destroy();
            this.ringSKill18 = null;
         }
         if(this._buff9902101)
         {
            this._buff9902101.destroy();
         }
         if(this._takeZhouYins)
         {
            for each(var _zhouYinTake_ in this._takeZhouYins)
            {
               _zhouYinTake_.destroy();
            }
            this._takeZhouYins = null;
         }
         if(this._takeTitle)
         {
            this._takeTitle.destroy();
         }
         this._takeTitle = null;
         if(_fashionEff0)
         {
            _fashionEff0.dispose();
            _fashionEff0 = null;
         }
         if(_fashionEff1)
         {
            _fashionEff1.dispose();
            _fashionEff1 = null;
         }
         super.destory();
      }
      
      override public function toDie() : void
      {
         if(this.ringTanYuSKill)
         {
            this.ringTanYuSKill.destroy();
            this.ringTanYuSKill = null;
         }
         if(this.ringSKill17)
         {
            this.ringSKill17.destroy();
            this.ringSKill17 = null;
         }
         if(this.ringSKill18)
         {
            this.ringSKill18.destroy();
            this.ringSKill18 = null;
         }
         if(this._takeTitle)
         {
            this._takeTitle.destroy();
         }
         this._takeTitle = null;
         super.toDie();
      }
      
      public function walkTo(param1:Number, param2:Number) : void
      {
         removeAI();
         _AI = new WalkToAI(this,new Vector2D(param1,param2));
      }
      
      public function walkTo2(param1:Number, param2:Number) : void
      {
         removeAI();
         _AI = new WalkToAI2(this,new Vector2D(param1,param2));
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:String = null;
         super.toAttack(param1);
         if(awayKjAi)
         {
            awayKjAi.destroy();
         }
         if(this.userVo.isPk)
         {
            if(isDie)
            {
               return;
            }
            _loc2_ = ActionState.getName(param1);
            this.setAttackIndex(param1);
            handKey(userVo.keyBoard.getKeyCodeByAction(param1),1);
            handKey(userVo.keyBoard.getKeyCodeByAction(param1),0);
            return;
         }
      }
      
      public function onCreateAfter() : void
      {
         var _zhouYinId_:int;
         var _zhouYinConfig_:ZhouYinVo;
         var _zhouYinClass_:Class;
         var _loc2_:Array = null;
         var _loc1_:SkillConfigVO = userVo.getEquSkillByTan();
         if(_loc1_)
         {
            _tanSkill = _loc1_;
            createEquSkil(_loc1_);
         }
         else
         {
            _loc1_ = userVo.getEquSkillByTanYu();
            if(_loc1_)
            {
               this.ringTanYuSKill = new RingTanYuSkill(this,_loc1_,this.userVo.campId);
               createEquSkil(_loc1_);
            }
            if(!_loc1_)
            {
               _loc2_ = userVo.getEquSkillBy17();
               if(_loc2_)
               {
                  this.createEquSkill17(_loc2_);
               }
            }
            if(!_loc2_)
            {
               _loc2_ = userVo.getEquSkillBy18();
               if(_loc2_)
               {
                  this.createEquSkill18(_loc2_);
               }
            }
         }
         if(userVo.iszhaohuan)
         {
            this.display.filters = [new GlowFilter(16776960)];
         }
         this.updateFashion();
         if(this.userVo.isWuShuan)
         {
            this.onC2();
         }
         if(this.userVo && this.userVo.type == "role" && this.userVo.getRootUservo() && this.userVo.getRootUservo().equipments && this.userVo.getRootUservo().equipments.zhouYin)
         {
            _zhouYinId_ = this.userVo.getRootUservo().equipments.zhouYin.id;
            _zhouYinConfig_ = ItemVoManager.getIns().getConfigVoById(_zhouYinId_,"ZhouYin.xml") as ZhouYinVo;
            if(_zhouYinConfig_)
            {
               try
               {
                  _zhouYinClass_ = getDefinitionByName("viewers.entitys.weapons.TakeZhouYin") as Class;
                  this._takeZhouYins = [new _zhouYinClass_(this,this.userVo.getRootUservo(),_zhouYinConfig_)];
               }
               catch(_zhouYinError_:Error)
               {
                  this._takeZhouYins = null;
                  SimpleTextLog.getIns().log("ZhouYin battle init skipped: " + _zhouYinError_.toString());
               }
            }
         }
      }
      
      private function createEquSkill17(param1:Array) : void
      {
         if(!this.equipSkillCdObj[param1[1]])
         {
            this.equipSkillCdObj[param1[1]] = {"time":-1};
         }
         this.ringSKill17 = new RingSkill17(this,param1[0],this.userVo.campId,this.equipSkillCdObj[param1[1]]);
         this.createEquSkil(param1[0]);
      }
      
      private function createEquSkill18(param1:Array) : void
      {
         if(!this.equipSkillCdObj[param1[1]])
         {
            this.equipSkillCdObj[param1[1]] = {"time":-1};
         }
         this.ringSKill18 = new RingSkill18(this,param1[0],this.userVo.campId,this.equipSkillCdObj[param1[1]]);
         this.createEquSkil(param1[0]);
      }
      
      public function updateSkillTan() : void
      {
         var _loc2_:Array = null;
         var _loc1_:SkillConfigVO = userVo.getEquSkillByTan();
         if(_loc1_)
         {
            _tanSkill = _loc1_;
            createEquSkil(_loc1_);
         }
         else if(_tanSkill)
         {
            removeEquSkil(_tanSkill);
            BuffSceneManager.getIns().removeBySkill(userVo.entitieId,_tanSkill);
         }
         _loc1_ = userVo.getEquSkillByTanYu();
         if(this.ringTanYuSKill)
         {
            this.ringTanYuSKill.destroy();
            this.ringTanYuSKill = null;
         }
         if(this.ringSKill17)
         {
            this.ringSKill17.destroy();
            this.ringSKill17 = null;
         }
         if(this.ringSKill18)
         {
            this.ringSKill18.destroy();
            this.ringSKill18 = null;
         }
         if(_loc1_)
         {
            this.ringTanYuSKill = new RingTanYuSkill(this,_loc1_,this.userVo.campId);
            createEquSkil(_loc1_);
         }
         if(!_loc1_)
         {
            _loc2_ = userVo.getEquSkillBy17();
            if(_loc2_)
            {
               this.createEquSkill17(_loc2_);
            }
         }
         if(!_loc2_)
         {
            _loc2_ = userVo.getEquSkillBy18();
            if(_loc2_)
            {
               this.createEquSkill18(_loc2_);
            }
         }
      }
      
      public function removeSkillTan() : void
      {
         var _loc1_:SkillConfigVO = userVo.getEquSkillByTan();
         if(_loc1_)
         {
            removeEquSkil(_loc1_);
            BuffSceneManager.getIns().removeBySkill(this.userVo.entitieId,_loc1_);
         }
      }
      
      private function removeEquSkil(param1:SkillConfigVO) : void
      {
         BuffModelManager.getIns().removeBySkill(this.userVo.entitieId,param1);
      }
      
      private function setAttackIndex(param1:int) : void
      {
         _attackIndex = param1;
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         this.isReadyCanAI = true;
         if(RoleConfigVO(_manConfigVo).showHP > 0)
         {
            buildBleedBar();
         }
         if(this._armature && this._assetDict.ac["appear"])
         {
            this._armature;
            this.buildAppear();
         }
      }
      
      protected function buildAppear() : void
      {
         if(_actionState != -1)
         {
            if(_isAttack)
            {
               _isAttack = false;
            }
            _actionState = -1;
            updateAnimation();
            if(_nowAnimation)
            {
               _nowAnimation.loop = false;
            }
         }
      }
      
      private function buildBleedBar() : void
      {
         var _loc1_:Class = AssetManager.getIns().getClass("mission","monsterBleedBar");
         _bleedBar = new _loc1_();
         Sprite(_display.getChildAt(1)).addChild(_bleedBar);
         _bleedBar.y = -_nowAnimation.height - 10;
         onSetBleedBarY();
         _bleedy = _bleedBar.y;
         if(RoleConfigVO(_manConfigVo).showHP == 1)
         {
            _bleedBar.visible = false;
         }
         _bleedBar.mouseChildren = _bleedBar.mouseEnabled = false;
      }
      
      protected function onSetBleedBarY() : void
      {
      }
      
      override protected function onDie() : void
      {
         super.onDie();
         if(_bleedBar)
         {
            _bleedBar.visible = false;
         }
      }
      
      override protected function onHurt() : void
      {
         if(_bleedBar)
         {
            if(RoleConfigVO(_manConfigVo).showHP == 1)
            {
               _bleedBar.visible = true;
               _bleedBar.y = _bleedy;
               if(_bleedBarInter > 0)
               {
                  clearTimeout(_bleedBarInter);
               }
               _bleedBarInter = setTimeout(hideBleedBar,2000);
            }
         }
         super.onHurt();
         if(getType() == "monster")
         {
            ApplicationFacade.getInstance().sendNotification("NF_HIT_MONSTER",{
               "uservo":_attackUserVo,
               "hurtUvo":this.userVo
            });
         }
      }
      
      private function hideBleedBar() : void
      {
         if(userVo && userVo.iszhaohuan)
         {
            return;
         }
         if(_bleedBar)
         {
            _bleedBar.visible = false;
         }
      }
      
      protected function updateBleed() : void
      {
         var _loc1_:Number = this.userVo.hp / this.userVo.hpMax;
         if(_bleedBar.mcMask.scaleX == _loc1_)
         {
            return;
         }
         if(_loc1_ > 0 && _loc1_ < 0.04)
         {
            _loc1_ = 0.04;
         }
         if(_loc1_ <= 0)
         {
            _loc1_ = 0;
         }
         if(_loc1_ > 1)
         {
            _loc1_ = 1;
         }
         _bleedBar.mcMask.scaleX = _loc1_;
      }
      
      override public function handCollideEdge() : void
      {
         super.handCollideEdge();
         _enterEdge = true;
      }
      
      override public function handCollideEndEdge() : void
      {
         super.handCollideEndEdge();
         _enterEdge = false;
      }
      
      public function showWing() : void
      {
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         getWingTexture(currentActionState,nowAnimation);
      }
      
      protected function getWingTexture(param1:int, param2:Sprite) : void
      {
         var _loc5_:String;
         var _loc3_:MovieClip = null;
         var _loc7_:Class = null;
         var _loc4_:int = 0;
         var _loc6_:String = null;
         if(this.userVo.isPKBoss && this.userVo.isFriend)
         {
            return;
         }
         if(!param2)
         {
            return;
         }
         _loc5_ = ActionState.getName(param1);
         _loc3_ = this._cbMcs["cb_" + _loc5_];
         if(!_loc3_)
         {
            getRes();
            try
            {
               _loc7_ = AssetManager.getIns().getClass(_normalUrl,"cb_" + _loc5_);
               _loc3_ = new _loc7_();
               _loc3_.mouseChildren = _loc3_.mouseEnabled = false;
               _loc3_.cacheAsBitmap = true;
               this._cbMcs["cb_" + _loc5_] = _loc3_;
            }
            catch(error:Error)
            {
               SimpleTextLog.getIns().log(error,"cb_" + _loc5_,param1);
               return;
            }
         }
         if(!_wingEntity)
         {
            _loc4_ = 0;
            if(userVo.hasWing())
            {
               _loc4_ = userVo.hasWing().resourceId;
            }
            _loc6_ = "";
            if(UserModelManager.isProfession2(userVo.charID))
            {
               _loc6_ = "Two";
            }
            if(userVo.equipments["wardRobeWing" + _loc6_] && userVo.equipments["wardRobeWing" + _loc6_] > 0)
            {
               _loc4_ = int(userVo.equipments["wardRobeWing" + _loc6_]);
               _loc4_ = ItemVoManager.getIns().getWingFacadeVoById(_loc4_).resourceId;
            }
            if(RecordNewManager.getIns().showWing == 1)
            {
               _loc4_ = 0;
            }
            if(_loc4_ > 0)
            {
               _wingEntity = WingResourceManager.getIns().getWing(_loc4_,this.userVo.charID);
            }
         }
         if(_wingEntity)
         {
            _wingEntity.buildBy(_loc3_);
         }
         if(param2 && _wingEntity)
         {
            param2.addChildAt(_wingEntity.display,0);
         }
      }
      
      public function updateWing() : void
      {
         if(_wingEntity)
         {
            _wingEntity.destroy();
         }
         _wingEntity = null;
         getWingTexture(currentActionState,nowAnimation);
      }
      
      public function updateWalk_Run_Jump() : void
      {
         var _loc4_:Number = Number(NaN);
         var _loc5_:Number = Number(NaN);
         var _loc2_:FightAttributeVO = null;
         var _loc1_:Number = Number(NaN);
         var _loc3_:Boolean = true;
         if(this is HorseEntity)
         {
            _loc3_ = false;
         }
         if(_loc3_)
         {
            _loc4_ = userVo.allSprint;
            if(_loc4_ > 80)
            {
               _loc4_ = 80;
            }
            _loc2_ = RoleConfigVO(manConfigVo).fightConfig;
            _loc5_ = _loc2_.xMove * (_loc4_ / 100);
            if(_loc4_ > 100)
            {
               throw new Error("疾行_" + _loc4_);
            }
            _loc5_ += this.addTitleWalkSpeed(_loc2_.xMove);
            _loc5_ += _loc2_.xMove * userVo.getSoulProperty("sprint");
            addWalkVelocity(_loc5_,0);
            _loc5_ = _loc2_.xRun * (_loc4_ / 100);
            _loc5_ += this.addTitleRunSpeed(_loc2_.xRun);
            _loc5_ += _loc2_.xRun * userVo.getSoulProperty("sprint");
            addRunVelocity(_loc5_,0);
            if(userVo.soar > 100)
            {
               throw new Error("跳_" + userVo.soar);
            }
            _loc1_ = 1 - userVo.soar / 100 - userVo.getSoulProperty("soar");
            _loc1_ = MathUtil.decimal(_loc1_,3);
            _currSoar = _loc1_;
            if(!_currStayInSky)
            {
               updateGravMass(_loc1_);
               _gravity = _body.gravMass;
            }
         }
      }
      
      public function updateWalkSpeed(param1:Number) : void
      {
         _walkX_accelerationMax = Math.abs(param1);
         _walkY_accelerationMax = Math.abs(param1);
      }
      
      public function enableClick(param1:Boolean) : void
      {
         this.display.mouseEnabled = true;
         this.display.buttonMode = true;
         this.display.addEventListener("click",onRoleClick);
      }
      
      protected function onRoleClick(param1:MouseEvent) : void
      {
         MenuManager.getIns().clickRoleMenu(param1.currentTarget as DisplayObject,"ROLE_PK");
         MenuManager.getIns().backFunction = backFunction;
      }
      
      private function backFunction(param1:int) : void
      {
         var _loc5_:FriendVo = null;
         var _loc4_:ChatPrivateProxy = null;
         var _loc3_:Object = null;
         MenuManager.getIns().removeMenu();
         var _loc2_:ApplicationFacade = ApplicationFacade.getInstance();
         if(param1 == 9)
         {
            if(BattleModelManager.getIns().levelInfo.isXuMiS())
            {
               if(userVo.userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
               {
                  _loc2_.sendNotification("qcCmdCreate",null,"town");
               }
            }
            if(BattleModelManager.getIns().levelInfo.isMutilPlayerMap())
            {
               if(userVo.userId != UserModelManager.getIns().getCurretPlayerInfo().userId)
               {
                  _loc2_.sendNotification("cmdMutilplayerInvite",{"targetId":userVo.userId});
                  return;
               }
            }
            _loc2_.sendNotification("qcCmdInvitePlayer",{"inviteeUserId":userVo.userId});
         }
         else if(param1 == 10)
         {
            _loc5_ = new FriendVo();
            _loc5_.uid = userVo.userId;
            _loc5_.name = userVo.name;
            _loc4_ = _loc2_.retrieveProxy("ChatPrivateProxy") as ChatPrivateProxy;
            _loc4_.push(_loc5_);
            _loc2_.sendNotification("CMD_CREATE_CHAT_PRIVATE");
         }
         else if(param1 == 11)
         {
            _loc3_ = {
               "uid":userVo.userId,
               "rid":userVo.rid
            };
            _loc2_.sendNotification("CMD_CREATE_PERSON",_loc3_);
         }
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         if(param1.group == "wall" || param1.group == GroupType.WALL2)
         {
            _hitWall = true;
         }
         if(_hitWall && hitWallYunXian)
         {
            BuffModelManager.getIns().createBuff([hitWallYunXian.config.attributeV1],[],1,this.userVo);
         }
      }
      
      override public function handAnyCollidedEnd(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollidedEnd(param1,param2);
         if(param1.group == "wall" || param1.group == GroupType.WALL2)
         {
            _hitWall = false;
         }
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(_hitWall && hitWallYunXian)
         {
            BuffModelManager.getIns().createBuff([hitWallYunXian.config.attributeV1],[],1,this.userVo);
         }
         showBuffIcon(param1);
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         this.removeBuffIcon(param1);
      }
      
      override protected function onAddCanNotEquip() : void
      {
         super.onAddCanNotEquip();
         var _loc1_:UserVO = this.userVo;
         _loc1_ = _loc1_.getCurrentUVO();
         ManResourceManager.getIns().buildResourceByRoleInBattle(_loc1_.userId,_loc1_.charID,null,_loc1_,true,false);
         updateFashion();
         updateWalk_Run_Jump();
         if(_magicWeaponEntity)
         {
            _magicWeaponEntity.display.visible = false;
            _magicWeaponEntity.enabled = false;
         }
      }
      
      override protected function DelCanNotEquip() : void
      {
         super.DelCanNotEquip();
         var _loc1_:UserVO = this.userVo;
         _loc1_ = _loc1_.getCurrentUVO();
         ManResourceManager.getIns().buildResourceByRoleInBattle(_loc1_.userId,_loc1_.charID,_loc1_.equipments,_loc1_,false,true);
         updateFashion();
         updateWalk_Run_Jump();
         if(_magicWeaponEntity)
         {
            _magicWeaponEntity.enabled = true;
         }
      }
      
      private function showFashionEffect(param1:String) : void
      {
         if(param1)
         {
            new DragonParamLoader(param1,this.onFashionEffectComplete,3);
         }
         else
         {
            if(this._fashionEff0)
            {
               this._fashionEff0.display.parent.removeChild(this._fashionEff0.display);
               this._fashionEff0.dispose();
            }
            if(this._fashionEff1)
            {
               this._fashionEff1.display.parent.removeChild(this._fashionEff1.display);
               this._fashionEff1.dispose();
            }
            _fashionEff0 = null;
            _fashionEff1 = null;
         }
      }
      
      private function onFashionEffectComplete(param1:Object) : void
      {
         var _loc2_:Sprite = null;
         if(this.deleted)
         {
            return;
         }
         var _loc3_:String = param1[0];
         this._fashionEff0 = DragonResourceManager.getIns().getArmature(_loc3_);
         this._fashionEff1 = DragonResourceManager.getIns().getArmature(_loc3_);
         _loc2_ = this.display.getChildAt(0) as Sprite;
         _loc2_.addChildAt(this._fashionEff0.display as DisplayObject,0);
         _loc2_ = this.display.getChildAt(1) as Sprite;
         _loc2_.addChild(this._fashionEff1.display as DisplayObject);
         this._fashionEff0.animation.gotoAndPlay("idle0");
         this._fashionEff1.animation.gotoAndPlay("idle1");
      }
      
      public function getPetBuffs() : Array
      {
         var _loc1_:PetEntity = null;
         var _loc2_:* = null;
         if(this.userVo && this.userVo.currentPet)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.currentPet.entitieId) as PetEntity;
            if(_loc1_)
            {
               return _loc1_.getBuffToRole();
            }
         }
         return [];
      }
      
      public function isNotSkill() : Boolean
      {
         return true;
      }
      
      public function pickAddSpeed(param1:Number) : void
      {
         this._pickAddSpeed += param1;
         if(this._pickAddSpeed < -this._walkX_accelerationMax + this.userVo.minSpeed)
         {
            this._pickAddSpeed = -this._walkX_accelerationMax + this.userVo.minSpeed;
         }
      }
      
      public function getPickAddSpeed() : Number
      {
         return this._pickAddSpeed;
      }
      
      public function JumpDown() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Body = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _grounds.length)
         {
            _loc1_ = _grounds[_loc3_];
            if(!(BodyUserData(_loc1_.userData.data).group == "ground" || BodyUserData(_loc1_.userData.data).group == GroupType.ICE))
            {
               _onGround = false;
               _loc1_.userData.data.collisionMask = _loc1_.shapes.at(0).filter.collisionMask;
               _loc2_ = 0;
               while(_loc2_ < _loc1_.shapes.length)
               {
                  _loc1_.shapes.at(_loc2_).filter.collisionMask = ~this._body.shapes.at(0).filter.collisionGroup;
                  _loc2_++;
               }
               _needChangeFloor.push(_loc1_);
            }
            _loc3_++;
         }
      }
      
      private function record(param1:Number) : void
      {
      }
      
      override protected function onAttacking() : void
      {
         var _loc2_:Object = null;
         var _loc1_:* = null;
         var _loc3_:BuffVO = null;
         super.onAttacking();
         this.startRecord = true;
         this.logCurrSkillTime = 0;
         if(!SimpleTextLog.Close4 && skillConfigVo)
         {
            _loc2_ = _manConfigVo.skills || {};
            _loc1_ = ActionState.getName(this.currentActionState);
            for(var _loc4_ in _loc2_)
            {
               if(_loc2_[_loc4_] && _loc2_[_loc4_].id == skillConfigVo.id)
               {
                  _loc1_ = _loc4_;
               }
            }
            this.logCurr = {
               "name":_loc1_,
               "id":skillConfigVo.id,
               "currTime":GameFrame.time
            };
            SimpleTextLog.getIns().log4("开始 记录怪物技能时长====","当前技能=" + _loc1_,"当前技能id=" + skillConfigVo.id);
            if(!this.logCDs.hasOwnProperty(logCurr.id))
            {
               this.logCDs[logCurr.id] = [];
            }
            this.logCDs[logCurr.id].push(this.logCurr);
         }
         if(skillConfigVo)
         {
            _loc3_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,9902401);
            if(_loc3_)
            {
               BuffModelManager.getIns().createBuff([_loc3_.config.attributeV1],null,1,this.userVo,this.userVo);
            }
         }
      }
      
      public function addBuff9902101(param1:Buff9902101) : void
      {
         this._buff9902101 = param1;
      }
      
      public function setUseAttUserVo(param1:UserVO) : void
      {
         this._useAttUservo = param1;
      }
      
      public function calDamageBySkillIdRatio(param1:int, param2:int, param3:UserVO) : int
      {
         return param1;
      }
      
      override protected function getIsSwitchToRun1() : Boolean
      {
         var _loc1_:int = 0;
         if(userVo.equipments && userVo.equipments.title)
         {
            _loc1_ = userVo.equipments.title.id;
            if(_loc1_ == 500031001 || _loc1_ == 510031001)
            {
               return true;
            }
         }
         return super.getIsSwitchToRun1();
      }
      
      public function createOtherBuffByAttackUservo(param1:Object, param2:SkillConfigVO) : Boolean
      {
         return false;
      }
   }
}

