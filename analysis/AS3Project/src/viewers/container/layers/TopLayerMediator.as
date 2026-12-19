package viewers.container.layers
{
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import flash.geom.Point;
   import models.GameData;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.AttackInfoVO;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.systemset.model.SystemVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.component.AnimationMovieclip;
   import viewers.component.BaoJiNumber;
   import viewers.component.BleedNumber;
   import viewers.component.DidanNumber;
   import viewers.component.MpNumber;
   import viewers.component.MpReduceNumber;
   import viewers.component.NumberComponent;
   import viewers.component.RealBaoJiNumber;
   import viewers.component.RealBleedNumber;
   import viewers.component.SanBiNumber;
   import viewers.container.BattleMap;
   import viewers.container.uis.BossBleedContainerMediator;
   import viewers.entitys.Entity;
   
   public class TopLayerMediator extends Mediator
   {
      
      public static const NAME:String = "TopLayerMediator";
      
      public function TopLayerMediator(param1:Object = null)
      {
         super("TopLayerMediator",param1);
      }
      
      public function get viewer() : TopLayer
      {
         return viewComponent as TopLayer;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_START_BATTLE","NF_ENTITY_HURT","nfEntityHurtAuto","nfGoToNextScreen","nfGoToTown","nfMissionComplete","NF_ENTITY_MP_CHANGE","NF_ENTITY_MP_reduce_CHANGE","NF_ENTITY_HP_CHANGE","NF_ENTITY_BUFF_HURT_ADD_HP","NF_ENTITY_BUFF_USESKILL_ADD_MP","NF_HIT_MONSTER","NF_ENTITY_DIDAN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:UserVO = null;
         var _loc3_:AttackInfoVO = null;
         switch(param1.getName())
         {
            case "NF_START_BATTLE":
               showInBattle();
               break;
            case "nfGoToTown":
               showInTown();
               break;
            case "NF_ENTITY_HURT":
               showHurtData(param1.getBody());
               break;
            case "NF_ENTITY_DIDAN":
               if(this.getShowDiDanNumber())
               {
                  _loc3_ = param1.getBody() as AttackInfoVO;
                  if(_loc3_.didan > 0)
                  {
                     this.showDidan(_loc3_.didan,_loc3_.pos);
                  }
               }
               break;
            case "nfEntityHurtAuto":
               showHurtData2(param1.getBody());
               break;
            case "nfGoToNextScreen":
               showGo();
               break;
            case "nfMissionComplete":
               onMissiionComplete(param1.getBody());
               break;
            case "NF_ENTITY_MP_CHANGE":
               if(this.getShowAddMpNumber())
               {
                  showMp(param1.getBody());
               }
               break;
            case "NF_ENTITY_MP_reduce_CHANGE":
               if(this.getShowReduceMpNumber())
               {
                  showReduceMp(param1.getBody());
               }
               break;
            case "NF_ENTITY_HP_CHANGE":
               showEatHp(param1.getBody());
               break;
            case "NF_ENTITY_BUFF_HURT_ADD_HP":
               showbuffhurtHp(param1.getBody());
               break;
            case "NF_ENTITY_BUFF_USESKILL_ADD_MP":
               showbuffuseskillmp(param1.getBody());
               break;
            case "NF_HIT_MONSTER":
               _loc2_ = param1.getBody().uservo;
               if(_loc2_.isFriend)
               {
                  return;
               }
               if(_loc2_.isRole)
               {
                  if(_loc2_.isPk)
                  {
                     if(_loc2_.ps == 1)
                     {
                        showHit(_loc2_);
                     }
                  }
                  else if(_loc2_.userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
                  {
                     showHit(_loc2_);
                  }
               }
         }
      }
      
      private function showHit(param1:UserVO) : void
      {
         if(param1.charID == 3013 || param1.charID == 3083)
         {
            return;
         }
         viewer.showHit(param1);
      }
      
      private function onMissiionComplete(param1:Object) : void
      {
      }
      
      private function showHurtData(param1:Object) : void
      {
         var _loc2_:AttackInfoVO = param1 as AttackInfoVO;
         if(_loc2_.hurUserVo && _loc2_.hurUserVo.isFriend)
         {
            return;
         }
         if(_loc2_.hurUserVo.charID == 3013 || _loc2_.hurUserVo.charID == 3083)
         {
            return;
         }
         showBleedBlood(_loc2_);
         if(_loc2_.hurUserVo.type == "monster")
         {
            if(_loc2_.hurUserVo.shareUvo && _loc2_.hurUserVo.shareUvo.configVo.boss == 1)
            {
               BossBleedContainerMediator(facade.retrieveMediator("BossBleedContainerMediator")).updateBossBar(_loc2_.hurUserVo.shareUvo);
            }
            if(_loc2_.hurUserVo.configVo.boss == 1)
            {
               BossBleedContainerMediator(facade.retrieveMediator("BossBleedContainerMediator")).updateBossBar(_loc2_.hurUserVo);
            }
         }
         else if(_loc2_.hurUserVo.isTeamHorseMonster)
         {
            BossBleedContainerMediator(facade.retrieveMediator("BossBleedContainerMediator")).updateBossBar(_loc2_.hurUserVo);
         }
      }
      
      private function showHurtData2(param1:Object) : void
      {
         var _loc4_:UserVO = param1.userVo;
         if(_loc4_ && (_loc4_.charID == 3013 || _loc4_.charID == 3083))
         {
            return;
         }
         if(_loc4_ && _loc4_.isFriend)
         {
            return;
         }
         var _loc2_:Number = Number(param1.hp);
         var _loc5_:AttackInfoVO = new AttackInfoVO();
         _loc5_.damageValue = Math.abs(_loc2_);
         _loc5_.isAdd = false;
         _loc5_.hurUserVo = _loc4_;
         if(_loc2_ > 0)
         {
            _loc5_.isAdd = true;
         }
         var _loc3_:Entity = BattleModelManager.getIns().getPlayerByEntityId(_loc4_.entitieId);
         if(_loc3_)
         {
            _loc5_.pos = _loc3_.display.localToGlobal(new Point(0,-120));
         }
         else
         {
            _loc5_.pos = new Point(-500,-500);
         }
         showBleedBlood(_loc5_);
         if(_loc4_.type == "monster")
         {
            if(_loc4_.configVo is MonsterConfigVO && MonsterConfigVO(_loc4_.configVo).boss == 1)
            {
               BossBleedContainerMediator(facade.retrieveMediator("BossBleedContainerMediator")).updateBossBar(_loc4_);
            }
         }
      }
      
      private function showInBattle() : void
      {
      }
      
      private function showInTown() : void
      {
      }
      
      private function showGo() : void
      {
         if(BattleModelManager.getIns().levelInfo.isCatch)
         {
            return;
         }
         if(BattleMap.Ins.atLastScreen())
         {
            return;
         }
         var _loc2_:Class = AssetManager.getIns().getClass("mission","goNextScreen");
         var _loc1_:AnimationMovieclip = new AnimationMovieclip(_loc2_,false);
         _loc1_.x = 940 / 2;
         _loc1_.y = 590 / 2;
         viewer.addChild(_loc1_);
      }
      
      private function showBleedBlood(param1:AttackInfoVO) : void
      {
         var _loc4_:NumberComponent = null;
         if(param1.isAdd && !this.getShowAddHpNumber())
         {
            return;
         }
         if(!(param1.damageType == 0 || param1.damageType == 1 || param1.damageType == 3 || param1.damageType == 4))
         {
            if(param1.damageType == 2)
            {
               showSanBi(param1.pos);
            }
            return;
         }
         if(viewer.getChildIndex(viewer.bleedContainer) != viewer.numChildren - 1)
         {
            viewer.setChildIndex(viewer.bleedContainer,viewer.numChildren - 1);
         }
         var _loc3_:Number = param1.damageValue;
         var _loc7_:Point = param1.pos;
         var _loc2_:Boolean = param1.hurUserVo.type == "role" || param1.hurUserVo.type == ManType.HORSE || param1.hurUserVo.type == "pet";
         if(param1.hurUserVo.isTeamHorseMonster)
         {
            _loc2_ = false;
         }
         if(param1.isAdd)
         {
            _loc4_ = new BleedNumber(_loc3_,true,_loc2_);
         }
         else if(param1.damageType == 3)
         {
            _loc4_ = new RealBleedNumber(_loc3_,false,true);
         }
         else if(param1.damageType == 4)
         {
            _loc4_ = new RealBaoJiNumber(_loc3_);
         }
         else if(param1.damageType == 1)
         {
            _loc4_ = new BaoJiNumber(_loc3_);
         }
         else
         {
            _loc4_ = new BleedNumber(_loc3_,false,_loc2_);
         }
         viewer.bleedContainer.addChild(_loc4_);
         var _loc5_:Number = Math.random();
         if(_loc5_ > 0.5)
         {
            _loc5_ *= 50;
         }
         else
         {
            _loc5_ = -_loc5_ * 50;
         }
         _loc4_.x = _loc7_.x + _loc5_;
         var _loc6_:Number = Math.random();
         _loc6_ = -_loc6_ * 30;
         _loc4_.y = _loc7_.y + _loc6_;
         _loc4_.fly();
      }
      
      private function showDidan(param1:int, param2:Point) : void
      {
         var _loc3_:DidanNumber = new DidanNumber(param1);
         viewer.bleedContainer.addChild(_loc3_);
         var _loc4_:Number = Math.random();
         if(_loc4_ > 0.5)
         {
            _loc4_ *= 50;
         }
         else
         {
            _loc4_ = -_loc4_ * 50;
         }
         _loc3_.x = param2.x + _loc4_;
         var _loc5_:Number = Math.random();
         _loc5_ = -_loc5_ * 30;
         _loc3_.y = param2.y + _loc5_;
         _loc3_.fly();
      }
      
      private function showSanBi(param1:Point) : void
      {
         var _loc2_:SanBiNumber = new SanBiNumber();
         viewer.bleedContainer.addChild(_loc2_);
         var _loc3_:Number = Math.random();
         if(_loc3_ > 0.5)
         {
            _loc3_ *= 50;
         }
         else
         {
            _loc3_ = -_loc3_ * 50;
         }
         _loc2_.x = param1.x + _loc3_;
         var _loc4_:Number = Math.random();
         _loc4_ = -_loc4_ * 30;
         _loc2_.y = param1.y + _loc4_;
         _loc2_.fly();
      }
      
      private function showMp(param1:Object) : void
      {
         var _loc3_:MpNumber = null;
         var _loc4_:UserVO = param1.userVo;
         var _loc5_:Number = Number(param1.value);
         var _loc2_:Entity = BattleModelManager.getIns().getPlayerByEntityId(_loc4_.entitieId);
         if(!_loc2_)
         {
            return;
         }
         var _loc8_:Point = _loc2_.display.localToGlobal(new Point(0,-120));
         _loc3_ = new MpNumber(_loc5_,false,false);
         viewer.bleedContainer.addChild(_loc3_);
         var _loc6_:Number = Math.random();
         if(_loc6_ > 0.5)
         {
            _loc6_ *= 50;
         }
         else
         {
            _loc6_ = -_loc6_ * 50;
         }
         _loc3_.x = _loc8_.x + _loc6_;
         _loc3_.x -= _loc3_.width / 2;
         var _loc7_:Number = Math.random();
         _loc7_ = -_loc7_ * 30;
         _loc3_.y = _loc8_.y + _loc7_;
         _loc3_.fly();
      }
      
      private function showReduceMp(param1:Object) : void
      {
         var _loc3_:MpReduceNumber = null;
         var _loc4_:UserVO = param1.userVo;
         var _loc5_:Number = Number(param1.value);
         var _loc2_:Entity = BattleModelManager.getIns().getPlayerByEntityId(_loc4_.entitieId);
         if(!_loc2_)
         {
            return;
         }
         var _loc8_:Point = _loc2_.display.localToGlobal(new Point(0,-120));
         _loc3_ = new MpReduceNumber(_loc5_,false,false);
         viewer.bleedContainer.addChild(_loc3_);
         var _loc6_:Number = Math.random();
         if(_loc6_ > 0.5)
         {
            _loc6_ *= 50;
         }
         else
         {
            _loc6_ = -_loc6_ * 50;
         }
         _loc3_.x = _loc8_.x + _loc6_;
         _loc3_.x -= _loc3_.width / 2;
         var _loc7_:Number = Math.random();
         _loc7_ = -_loc7_ * 30;
         _loc3_.y = _loc8_.y + _loc7_;
         _loc3_.fly();
      }
      
      private function showEatHp(param1:Object) : void
      {
         var _loc3_:AttackInfoVO = new AttackInfoVO();
         _loc3_.hurUserVo = param1.userVo;
         _loc3_.damageValue = param1.value;
         if(param1.value > 0)
         {
            _loc3_.isAdd = true;
            if(!this.getShowAddHpNumber())
            {
               return;
            }
         }
         else
         {
            _loc3_.damageValue = Math.abs(_loc3_.damageValue);
            _loc3_.isAdd = false;
         }
         _loc3_.damageType = 0;
         var _loc2_:Entity = BattleModelManager.getIns().getPlayerByEntityId(_loc3_.hurUserVo.entitieId);
         if(!_loc2_)
         {
            return;
         }
         var _loc4_:Point = _loc2_.display.localToGlobal(new Point(0,-120));
         _loc3_.pos = _loc4_;
         showBleedBlood(_loc3_);
      }
      
      private function showbuffhurtHp(param1:Object) : void
      {
         var _loc11_:int = 0;
         var _loc10_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc2_:Class = null;
         var _loc5_:AnimationMovieclip = null;
         var _loc9_:UserVO = param1.userVo;
         var _loc4_:Entity = BattleModelManager.getIns().getPlayerByEntityId(_loc9_.entitieId);
         if(!_loc4_)
         {
            return;
         }
         var _loc7_:String = "buff_hurt_add_hp_per";
         var _loc8_:Array = _loc9_.buff_hurt_add_hp_target;
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc10_ = _loc4_.position.clone();
            _loc3_ = _loc8_[_loc11_].position.clone();
            _loc6_ = _loc3_.subtract(_loc10_);
            _loc2_ = AssetManager.getIns().getClass("mission",_loc7_);
            _loc5_ = new AnimationMovieclip(_loc2_,true);
            _loc5_.x = _loc10_.x;
            _loc5_.y = _loc10_.y - 50;
            _loc5_.rotation = _loc6_.angle * 180 / 3.141592653589793;
            try
            {
               BattleMap.Ins.addChild(_loc5_);
               TweenMax.to(_loc5_,1,{
                  "x":_loc3_.x,
                  "y":_loc3_.y - 30,
                  "ease":Cubic.easeOut,
                  "onComplete":_loc5_.destroy
               });
            }
            catch(error:Error)
            {
            }
            _loc11_++;
         }
      }
      
      private function showbuffuseskillmp(param1:Object) : void
      {
         var _loc11_:int = 0;
         var _loc10_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc2_:Class = null;
         var _loc5_:AnimationMovieclip = null;
         var _loc9_:UserVO = param1.userVo;
         var _loc4_:Entity = BattleModelManager.getIns().getPlayerByEntityId(_loc9_.entitieId);
         if(!_loc4_)
         {
            return;
         }
         var _loc7_:String = "buff_useSkill_add_mp_per";
         var _loc8_:Array = _loc9_.buff_useSkill_add_mp_target;
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc10_ = _loc4_.position.clone();
            _loc3_ = _loc8_[_loc11_].position.clone();
            _loc6_ = _loc3_.subtract(_loc10_);
            _loc2_ = AssetManager.getIns().getClass("mission",_loc7_);
            _loc5_ = new AnimationMovieclip(_loc2_,true);
            _loc5_.x = _loc10_.x;
            _loc5_.y = _loc10_.y - 50;
            _loc5_.rotation = _loc6_.angle * 180 / 3.141592653589793;
            try
            {
               BattleMap.Ins.addChild(_loc5_);
               TweenMax.to(_loc5_,1,{
                  "x":_loc3_.x,
                  "y":_loc3_.y - 30,
                  "ease":Cubic.easeOut,
                  "onComplete":_loc5_.destroy
               });
            }
            catch(error:Error)
            {
            }
            _loc11_++;
         }
      }
      
      private function getShowAddHpNumber() : Boolean
      {
         var _loc1_:SystemVo = GameData.systemData.readSo();
         if(_loc1_)
         {
            return _loc1_.reHP;
         }
         return false;
      }
      
      private function getShowAddMpNumber() : Boolean
      {
         var _loc1_:SystemVo = GameData.systemData.readSo();
         if(_loc1_)
         {
            return _loc1_.reMP;
         }
         return false;
      }
      
      private function getShowReduceMpNumber() : Boolean
      {
         var _loc1_:SystemVo = GameData.systemData.readSo();
         if(_loc1_)
         {
            return _loc1_.reduceMp;
         }
         return false;
      }
      
      private function getShowDiDanNumber() : Boolean
      {
         var _loc1_:SystemVo = GameData.systemData.readSo();
         if(_loc1_)
         {
            return _loc1_.didan;
         }
         return false;
      }
   }
}

