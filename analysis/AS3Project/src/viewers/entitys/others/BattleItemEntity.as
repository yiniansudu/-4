package viewers.entitys.others
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.BitmapUtils;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import models.constants.GroupType;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.vo.BuffVO;
   import models.vo.DropVO;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import viewers.component.AnimationMovieclip;
   import viewers.component.Trigger;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   
   public class BattleItemEntity extends Trigger
   {
      
      protected var _hb:Bitmap;
      
      protected var _ab:Bitmap = new Bitmap();
      
      protected var _bd:BitmapData;
      
      protected var _hurtNum:int = 0;
      
      private var _drovo:DropVO;
      
      private var _nowNightMc:MovieClip;
      
      private var _isNight:Boolean;
      
      private var _needCha:Boolean;
      
      private var _needNight:Boolean;
      
      private var _event_delay:Number;
      
      private var limitSkillId:Array;
      
      private var or_limitSkillId2:Array;
      
      public function BattleItemEntity()
      {
         super();
      }
      
      public function get hurtNum() : int
      {
         return _hurtNum;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc2_:Material = null;
         super.setPhysicsBody(param1);
         if(properties)
         {
            if(properties.properties.cannotMoveX)
            {
               _loc2_ = Material.ice();
               _loc2_.dynamicFriction = 0;
               _loc2_.rollingFriction = 0;
               _loc2_.staticFriction = 0;
               this.body.shapes.at(0).material = _loc2_;
            }
         }
         if(properties)
         {
            if(properties.properties.direction)
            {
               this.setDirection(int(this.properties.properties.direction));
            }
         }
      }
      
      private function one11(param1:Event) : void
      {
      }
      
      override public function draw() : void
      {
         var _loc2_:Object = null;
         var _loc1_:RoleConfigVO = null;
         if(getCampId() != 0)
         {
            this._userVo = new UserVO();
            this._userVo.charID = properties.properties.itemId;
            this._userVo.entitieId = UserVO.EID;
            this._userVo.campId = getCampId();
            this._userVo.buff_gaiLiArr = new Vector.<BuffVO>();
            this._userVo.buff_gaiLiHurtArr = new Vector.<BuffVO>();
            this._oldUservo = this._userVo;
         }
         if(properties.properties.hasOwnProperty("dropItem"))
         {
            _loc2_ = JSON.parse(properties.properties.dropItem);
         }
         super.draw();
         if(rvo && getCampId() != 0)
         {
            _loc1_ = new RoleConfigVO();
            _loc1_.resourcesId = rvo.resourcesId;
            this._userVo.configVo = _loc1_;
         }
         if(properties.properties.groupType == GroupType.DROP_ITEM)
         {
            _drovo = new DropVO();
            if(itemVo.attributeT1 == "xp")
            {
               _drovo.id = 3;
               _drovo.num = itemVo.attributV1;
            }
            else if(itemVo.attributeT1 == "reFatigue")
            {
               _drovo.id = 143400003;
               _drovo.num = itemVo.attributV1;
            }
            else if(itemVo.attributeT1 == "addSpeed")
            {
               _drovo.id = 143400004;
               _drovo.num = itemVo.attributV1;
            }
         }
      }
      
      override public function get drovo() : DropVO
      {
         return _drovo;
      }
      
      override protected function buildIdle() : void
      {
         if(_useMan)
         {
            super.buildIdle();
            return;
         }
         if(_nowMc)
         {
            _nowMc.removeEventListener("enterFrame",one1);
         }
         super.buildIdle();
         this.buildHB(_nowMc);
         _nowMc.play();
         _display.addChild(_nowMc);
         if(_needCha)
         {
            changNight(_needNight);
         }
         if(_nowMc)
         {
            if(properties)
            {
               if(properties.properties.cannotMoveX)
               {
                  _nowMc.addEventListener("enterFrame",this.one11);
               }
            }
         }
      }
      
      protected function buildHB(param1:MovieClip) : void
      {
         _bd = BitmapUtils.drawMcToBitmapdatas(param1,true,true,param1.scaleX,1,false)[0][0];
         _hb = new Bitmap(_bd);
         _hb.x = _position.x;
         _hb.y = _position.y;
         _hb.x = _position.x - _hb.width / 2;
         _hb.y = _position.y - _hb.height;
         if(param1.scaleX == -1)
         {
            _hb.x -= _hb.width;
         }
      }
      
      private function playHurtAni() : void
      {
         if(_nowMc && _nowMc.parent && _nowMc.parent.contains(_nowMc))
         {
            _nowMc.parent.removeChild(_nowMc);
         }
         var _loc1_:Class = _at.loaderInfo.applicationDomain.getDefinition(ActionState.getName(5)) as Class;
         _nowMc = new _loc1_();
         _display.addChild(_nowMc);
         _nowMc.addEventListener("enterFrame",one1);
         if(properties.properties.hasOwnProperty("scaleX"))
         {
            _nowMc.scaleX = properties.properties.scaleX;
            _direction = _nowMc.scaleX = properties.properties.scaleX;
         }
         _actionState = 5;
      }
      
      protected function one1(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.removeEventListener("enterFrame",one1);
            buildIdle();
         }
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(_useMan)
         {
            super.updateAnimation(param1);
            return;
         }
         var _loc2_:String = ActionState.getName(_actionState);
         if(!_at)
         {
            return;
         }
         playLink(_loc2_);
      }
      
      public function playLink(param1:String) : void
      {
         if(_useMan)
         {
            return;
         }
         var _loc2_:Class = _at.loaderInfo.applicationDomain.getDefinition(param1) as Class;
         if(_nowMc)
         {
            if(_nowMc.parent && _nowMc.parent.contains(_nowMc))
            {
               _nowMc.stop();
               _nowMc.parent.removeChild(_nowMc);
            }
         }
         _nowMc = new _loc2_();
         _display.addChild(_nowMc);
         if(properties.properties.hasOwnProperty("scaleX"))
         {
            _nowMc.scaleX = properties.properties.scaleX;
            _direction = _nowMc.scaleX = properties.properties.scaleX;
         }
      }
      
      override public function getNeedBody() : Boolean
      {
         return properties.properties.hasOwnProperty("body") && int(properties.properties.body) == 1;
      }
      
      private function check_limitSkillId2() : Boolean
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(properties.properties.hasOwnProperty("or_limitSkillId2"))
         {
            if(!or_limitSkillId2)
            {
               _loc1_ = properties.properties.or_limitSkillId2.split(",");
               _loc2_ = 0;
               while(_loc2_ < _loc1_.length)
               {
                  _loc1_[_loc2_] = Number(_loc1_[_loc2_]);
                  _loc2_++;
               }
               or_limitSkillId2 = _loc1_;
            }
            if(or_limitSkillId2.indexOf(_attackSkillConfigvo.id) > -1)
            {
               return true;
            }
         }
         return false;
      }
      
      override protected function onHurt() : void
      {
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         if(_attackSkillConfigvo.hitRangeType == 2)
         {
            return;
         }
         if(properties.properties.hasOwnProperty("limitSkillId"))
         {
            if(!limitSkillId)
            {
               _loc1_ = properties.properties.limitSkillId.split(",");
               _loc4_ = 0;
               while(_loc4_ < _loc1_.length)
               {
                  _loc1_[_loc4_] = Number(_loc1_[_loc4_]);
                  _loc4_++;
               }
               limitSkillId = _loc1_;
            }
            if(limitSkillId.indexOf(_attackSkillConfigvo.id) < 0)
            {
               return;
            }
         }
         else if(properties.properties.hasOwnProperty("limitAttack"))
         {
            if(!BattleModelManager.isAttack(_attackSkillConfigvo,_attackUserVo))
            {
               return;
            }
         }
         else if(properties.properties.hasOwnProperty("limitAttackRole"))
         {
            if(!BattleModelManager.isAttack(_attackSkillConfigvo,_attackUserVo,true))
            {
               if(!check_limitSkillId2())
               {
                  return;
               }
            }
         }
         if(this._attackSkillConfigvo.alone == 1)
         {
            setAttackedTotalNum(_attackUserVo.entitieId + "_" + attackMan.Id,_attackSkillConfigvo.id,1);
         }
         else if(this._attackSkillConfigvo.alone == 11)
         {
            setAttackedTotalNum("alone11_" + _attackUserVo.entitieId + "_" + attackMan.Id,_attackSkillConfigvo.id,1);
         }
         else
         {
            setAttackedTotalNum(_attackUserVo.entitieId.toString(),_attackSkillConfigvo.id,1);
         }
         var _loc3_:AnimationMovieclip = new AnimationMovieclip(AssetManager.getIns().getClass("mission","hurtEffectAll"),false);
         if(_loc3_ && _nowMc)
         {
            _loc3_.y = -this._nowMc.height / 2;
            _display.addChild(_loc3_);
            _loc3_.name = "hurteff";
         }
         _hurtNum = _hurtNum + 1;
         afterHurtNumAdd();
         var _loc2_:int = int(itemVo.hitNum);
         if(this.properties.properties.hasOwnProperty("hitNum"))
         {
            _loc2_ = int(this.properties.properties.hitNum);
         }
         if(this.properties.properties.hasOwnProperty("isInfiniteHitNum"))
         {
            _hurtNum = 1;
         }
         if(_hurtNum >= _loc2_)
         {
            onDie();
         }
         else
         {
            if(properties.properties.hasOwnProperty("playHurtAni"))
            {
               playHurtAni();
            }
            if(properties.properties.hasOwnProperty("playIdleNum"))
            {
               this.playLink("idle" + _hurtNum);
            }
            if(properties.properties.hasOwnProperty("playFixedIdleNum"))
            {
               _hurtNum = properties.properties.playFixedIdleNum;
               this.playLink("idle" + _hurtNum);
            }
         }
         onHurtAfter();
      }
      
      protected function afterHurtNumAdd() : void
      {
      }
      
      protected function onHurtAfter() : void
      {
      }
      
      override public function Todie() : void
      {
         onDie();
         if(_nowAnimation)
         {
            _nowAnimation.loop = false;
         }
      }
      
      override protected function onDie() : void
      {
         var _loc3_:Object = null;
         var _loc12_:Number = NaN;
         var _loc7_:Vector2D = null;
         var _loc8_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         var _loc11_:Vector.<DropVO> = undefined;
         var _loc9_:Point = null;
         var _loc10_:int = 0;
         var _loc13_:DropVO = null;
         var _loc6_:MonsterConfigVO = null;
         var _loc2_:UserVO = null;
         ApplicationFacade.getInstance().sendNotification("cmdItemDestroy",{
            "entity":this,
            "itemVo":itemVo,
            "objVo":this.properties
         });
         _isDie = true;
         if(properties.properties.hasOwnProperty("dead"))
         {
            canCheck = true;
            if(properties.properties.dead == "1")
            {
               die();
               if(_body && _body.space)
               {
                  _body.space.bodies.remove(_body);
                  _body = null;
               }
               if(this.properties.properties.hasOwnProperty("event_dead_delay"))
               {
                  canCheck = false;
                  this._event_delay = this.properties.properties.event_dead_delay;
                  GameFrame.juggler.add(this);
               }
            }
         }
         if(BattleMap.Ins)
         {
            BattleMap.Ins.OnItemDead(this.properties);
         }
         if(properties.properties.hasOwnProperty("dropItem"))
         {
            _loc3_ = JSON.parse(properties.properties.dropItem);
            _loc12_ = BattleModelManager.getIns().getRandom();
            _loc8_ = 0;
            while(_loc8_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc8_];
               if(_loc12_ <= _loc4_.ratio)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc4_.drops.length)
                  {
                     _loc1_ = _loc4_.drops[_loc5_];
                     if(_loc1_.hasOwnProperty("item"))
                     {
                        _loc11_ = new Vector.<DropVO>();
                        _loc7_ = new Vector2D(this.position.x,this.position.y);
                        _loc9_ = this.display.localToGlobal(new Point());
                        _loc10_ = 0;
                        _loc13_ = new DropVO();
                        _loc13_.id = _loc1_.item;
                        _loc13_.num = _loc1_.num;
                        _loc11_.push(_loc13_);
                        ApplicationFacade.getInstance().sendNotification("cmdDropItem",{
                           "drops":_loc11_,
                           "pos":_loc7_,
                           "gloPoint":_loc9_,
                           "isBoss":_loc10_
                        });
                     }
                     else if(_loc1_.hasOwnProperty("monster"))
                     {
                        _loc6_ = ManModelManager.getIns().getManById(_loc1_.monster,"monster") as MonsterConfigVO;
                        _loc6_.clone();
                        _loc2_ = UserVO.buildFrom(_loc6_);
                        _loc2_.type = _loc6_.getType();
                        _loc2_.charID = _loc6_.id;
                        _loc2_.configVo = _loc6_;
                        _loc2_.campId = 2;
                        _loc7_ = this.position.clone();
                        ApplicationFacade.getInstance().sendNotification("addMonster",{
                           "userVo":_loc2_,
                           "pos":_loc7_,
                           "birthId":-1,
                           "parent":null
                        });
                     }
                     _loc5_++;
                  }
                  break;
               }
               _loc12_ -= _loc4_.ratio;
               _loc8_++;
            }
         }
      }
      
      override protected function die() : void
      {
         if(_actionState != 100)
         {
            _actionState = 100;
            updateAnimation();
         }
      }
      
      override public function getHitBox() : Bitmap
      {
         if(_useMan)
         {
            return super.getHitBox();
         }
         _hb.bitmapData = _bd;
         return _hb;
      }
      
      public function reSetHurtNum() : void
      {
         _hurtNum = 0;
      }
      
      public function SetHurtNum(param1:*) : void
      {
         _hurtNum = param1;
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return null;
      }
      
      override public function changNight(param1:Boolean) : void
      {
         var _loc2_:Class = null;
         if(_isNight == param1)
         {
            return;
         }
         if(!_bd)
         {
            _needCha = true;
            _needNight = param1;
            return;
         }
         if(param1)
         {
            if(!_nowNightMc)
            {
               _loc2_ = _at.loaderInfo.applicationDomain.getDefinition(ActionState.getName(1) + "_night") as Class;
               _nowNightMc = new _loc2_();
               if(properties.properties.hasOwnProperty("scaleX"))
               {
                  _nowNightMc.scaleX = properties.properties.scaleX;
                  _direction = _nowNightMc.scaleX = properties.properties.scaleX;
               }
            }
            _display.addChild(_nowNightMc);
            _nowNightMc.alpha = 0;
            TweenMax.to(_nowNightMc,2,{"alpha":1});
         }
         else
         {
            _display.addChild(_nowMc);
            _nowMc.alpha = 0;
            TweenMax.to(_nowMc,2,{"alpha":1});
         }
         _isNight = param1;
      }
      
      public function close() : void
      {
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         super.updateBodyVelocity(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Array = null;
         var _loc2_:BattleMap = null;
         var _loc5_:Map = null;
         var _loc6_:int = 0;
         var _loc3_:Entity = null;
         super.advanceTime(param1);
         if(isNaN(_event_delay) == false)
         {
            this._event_delay -= param1;
            if(this._event_delay <= 0)
            {
               this._event_delay = NaN;
               this.canCheck = true;
               if(this.properties.properties.hasOwnProperty("dead_activeNames"))
               {
                  _loc4_ = this.properties.properties.dead_activeNames;
                  _loc2_ = BattleMap.Ins as BattleMap;
                  _loc5_ = _loc2_.map;
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     _loc3_ = _loc5_.getEntityByName(_loc4_[_loc6_]) as Entity;
                     if(_loc3_)
                     {
                        _loc3_.active = true;
                     }
                     _loc6_++;
                  }
                  _loc4_.length = 0;
               }
               if(GameFrame.juggler)
               {
                  GameFrame.juggler.remove(this);
               }
            }
         }
      }
   }
}

