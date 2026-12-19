package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import dragonBones.events.AnimationEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.vo.BodyUserData;
   import models.vo.MonsterConfigVO;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.shape.Shape;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SummerRoleEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class SummerItemEntity extends WTrigger
   {
      
      private var incomeTime:Number;
      
      private var stay:Number;
      
      private var currstay:Number;
      
      private var _bodyRec:Rectangle;
      
      private var _monster:MonsterEntity;
      
      private var _monsterId:int;
      
      private var _moveUpSpeed:Number;
      
      private var moveDir:int;
      
      private var _upDownRange:Array;
      
      public function SummerItemEntity(param1:ObjectVO)
      {
         var _loc4_:MonsterConfigVO = null;
         var _loc2_:UserVO = null;
         var _loc6_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         super(param1);
         this.incomeTime = param1.properties.incomeTime;
         this.stay = param1.properties.stayTime;
         this.rigid.setSensor(true,1,-1);
         if(this.objvo.properties.cfg && this.objvo.properties.cfg.monsterId > 0)
         {
            _monsterId = this.objvo.properties.cfg.monsterId;
            _loc4_ = ManModelManager.getIns().getManById(this.objvo.properties.cfg.monsterId,"monster") as MonsterConfigVO;
            _loc4_ = _loc4_.clone() as MonsterConfigVO;
            _loc2_ = UserVO.buildFrom(_loc4_);
            _loc2_.type = _loc4_.getType();
            _loc2_.charID = _loc4_.id;
            _loc2_.configVo = _loc4_;
            _loc2_.campId = 2;
            _loc6_ = new Vector2D(this.objvo.x,this.objvo.y);
            ApplicationFacade.getInstance().sendNotification("addMonster",{
               "userVo":_loc2_,
               "pos":_loc6_,
               "scaleX":1,
               "birthId":1,
               "parent":null
            });
         }
         if(this.moveUpSpeed > 0)
         {
            _loc3_ = Math.abs(this.objvo.y - this.moveUpRange[0]);
            _loc5_ = Math.abs(this.objvo.y - this.moveUpRange[1]);
            if(_loc3_ > _loc5_)
            {
               moveDir = -1;
            }
            else
            {
               moveDir = 1;
            }
         }
      }
      
      public function get moveUpSpeed() : Number
      {
         if(this.objvo.properties.cfg)
         {
            return this.objvo.properties.cfg.upDownSpeed || 0;
         }
         return 0;
      }
      
      public function get moveUpRange() : Array
      {
         if(this.objvo.properties.cfg && this.objvo.properties.upDownRange && !_upDownRange)
         {
            _upDownRange = this.objvo.properties.cfg.upDownRange.split(",");
         }
         if(!_upDownRange)
         {
            _upDownRange = [230,520];
         }
         return _upDownRange;
      }
      
      public function get effectType() : int
      {
         return this.objvo.properties.cfg.effectType || 1;
      }
      
      public function get effectTime() : int
      {
         return this.objvo.properties.cfg.effectTime || 2000;
      }
      
      public function get effectValue() : Number
      {
         return this.objvo.properties.cfg.effectValue || 2;
      }
      
      public function get hurtStand2Time() : Number
      {
         return this.objvo.properties.cfg.hurtStand2Time || 2000;
      }
      
      public function get hurtStand3Time() : Number
      {
         return this.objvo.properties.cfg.hurtStand3Time || 2000;
      }
      
      public function get hurtStand4Time() : Number
      {
         return this.objvo.properties.cfg.hurtStand4Time || 2000;
      }
      
      override protected function getAssetUrl() : String
      {
         var _loc1_:MonsterConfigVO = null;
         var _loc2_:ResourceVO = null;
         if(this.objvo.properties.cfg && this.objvo.properties.cfg.monsterId > 0)
         {
            _monsterId = this.objvo.properties.cfg.monsterId;
            _loc1_ = ManModelManager.getIns().getManById(this._monsterId,"monster") as MonsterConfigVO;
            _loc2_ = ResourceManager.getIns().getResourcesByID(_loc1_.resourcesId);
            return _loc2_.getManBattleURL();
         }
         return super.getAssetUrl();
      }
      
      override protected function getBoxOffset() : Point
      {
         var _loc1_:Array = null;
         if(!_bodyRec)
         {
            if(this.objvo.properties.cfg && this.objvo.properties.cfg.bodyRec)
            {
               _loc1_ = this.objvo.properties.cfg.bodyRec.split(",");
               _bodyRec = new Rectangle(_loc1_[0],_loc1_[1],_loc1_[2],_loc1_[3]);
            }
            else
            {
               _bodyRec = new Rectangle();
            }
         }
         return new Point(_bodyRec.x,_bodyRec.y);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      public function step(param1:Number, param2:Number) : void
      {
         if(deleted)
         {
            return;
         }
         this.objvo.x += param2;
         var _loc3_:Vector2D = this.rigid.position;
         if(moveDir != 0)
         {
            this.objvo.y += moveUpSpeed * (param1 / 1000) * moveDir;
            if(this.objvo.y >= this.moveUpRange[1])
            {
               this.moveDir = -1;
            }
            else if(this.objvo.y <= this.moveUpRange[0])
            {
               this.moveDir = 1;
            }
            _loc3_.y = this.objvo.y + this.objvo.height / 2;
         }
         if(this.rigid && this.display)
         {
            _loc3_.x = objvo.x;
            this.rigid.position = _loc3_;
            this.display.x = this.rigid.position.x;
            this.display.y = this.rigid.position.y;
         }
         if(_monsterId > 0 && !_monster)
         {
            _monster = BattleModelManager.getIns().getPlayerByEntityChar(this._monsterId) as MonsterEntity;
            if(_monster)
            {
               _monster.display.visible = false;
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this.display && this.display.parent && this.display.parent.contains(this.display))
         {
            this.display.parent.removeChild(this.display);
         }
         if(_monster)
         {
            _monster.destory();
            _monster = null;
            _monsterId = -1;
         }
      }
      
      protected function onC(param1:AnimationEvent) : void
      {
         this.destroy();
      }
      
      override public function OnSensorEnter(param1:BodyUserData) : void
      {
         var _loc3_:SummerGameTrigger = null;
         super.OnSensorEnter(param1);
         var _loc2_:SummerRoleEntity = param1.gameObject as SummerRoleEntity;
         if(_loc2_)
         {
            _loc3_ = Prefab.getObjByName("gameControl");
            _loc3_.ToCatch(_loc2_,this);
         }
      }
      
      override public function OnSensorExit(param1:Object) : void
      {
         var _loc4_:SummerGameTrigger = null;
         var _loc3_:Vector2D = null;
         super.OnSensorExit(param1);
         var _loc2_:SummerRoleEntity = param1.gameObject as SummerRoleEntity;
         if(_loc2_)
         {
            _loc4_ = Prefab.getObjByName("gameControl");
            _loc4_.ToExit(_loc2_,this);
            if(_monster)
            {
               _loc3_ = _monster.position;
               _loc3_.x = this.objvo.x;
               _monster.position = _loc3_;
               _monster.goToDie();
            }
         }
      }
      
      public function giveItem() : Boolean
      {
         if(_monster)
         {
            if(_monster && _monster.body)
            {
               _monster.body.position.setxy(this.rigid.body.position.x,this.rigid.body.position.y);
            }
            _monster.display.visible = false;
            _monster.toDie();
            _monster = null;
            return true;
         }
         return false;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         step(0,0);
      }
      
      public function checkScale(param1:Number) : void
      {
         var _loc2_:Shape = null;
         this.display.scaleX = this.display.scaleY = param1;
         if(rigid)
         {
            _loc2_ = rigid.body.shapes.at(0);
            param1 = param1 * this.objvo.properties.cfg.width / _loc2_.bounds.width;
            _loc2_.scale(param1,param1);
         }
      }
   }
}

