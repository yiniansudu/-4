package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import modules.skywars.RigidBody;
   import nape.phys.Material;
   import utils.CBTypes;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3902 extends MonsterEntity
   {
      
      private var wall:Object;
      
      private var _centerWall:RigidBody;
      
      private var _effect2_4s:Array = [];
      
      private var devLocal_addBuffs:Array;
      
      private var hasBuffs:Array;
      
      private var _childs:Array = [];
      
      public function E3902()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.wall = this.userVo.configVo.param2.wall;
            this.devLocal_addBuffs = this.userVo.configVo.param2.skill5.addBuffs;
            this.hasBuffs = this.userVo.configVo.param2.skill5.hasBuffs;
         }
         else
         {
            this.wall = {
               "x":-200,
               "y":0,
               "w":10,
               "h":200,
               "vel":[0,-200],
               "moveTime":500
            };
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc9_:int = 0;
         var _loc2_:RigidBody = null;
         var _loc3_:SkillEntity = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc8_:int = 0;
         super.advanceTime(param1);
         _loc9_ = 0;
         while(_loc9_ < this._effect2_4s.length)
         {
            _loc2_ = this._effect2_4s[_loc9_ + 1];
            _loc3_ = this._effect2_4s[_loc9_];
            if(_loc2_)
            {
               if(_loc2_.body.userData.data.data.time > 0)
               {
                  _loc2_.body.userData.data.data.time -= param1;
                  if(_loc2_.body.userData.data.data.time <= 0)
                  {
                     _loc2_.Velocity = Vector2D.zero;
                  }
               }
               if(_loc3_ && _loc3_.deleted)
               {
                  if(_loc2_)
                  {
                     _loc2_.Destroy();
                     _loc2_ = null;
                     this._effect2_4s[_loc9_] = this._effect2_4s[_loc9_ + 1] = null;
                  }
               }
            }
            _loc9_ += 2;
         }
         if(this._effect2_4s[0] == null)
         {
            this._effect2_4s.shift();
            this._effect2_4s.shift();
         }
         _loc5_ = 0;
         while(_loc5_ < this.hasBuffs.length)
         {
            _loc7_ = 1;
            while(_loc7_ <= 10)
            {
               _loc6_ = this.hasBuffs[_loc5_] * 100 + _loc7_;
               _loc4_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,_loc6_);
               if(_loc4_)
               {
                  _loc8_ = 0;
                  while(_loc8_ < this.devLocal_addBuffs.length)
                  {
                     BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,this.devLocal_addBuffs[_loc8_]);
                     _loc8_++;
                  }
               }
               _loc7_++;
            }
            _loc5_++;
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect2_4")
         {
            _centerWall = buildWall(this.wall,param3,false);
            this._effect2_4s.push(_loc14_,_centerWall);
         }
         return _loc14_;
      }
      
      private function buildWall(param1:*, param2:Vector2D, param3:Boolean) : RigidBody
      {
         if(!param1)
         {
            return null;
         }
         param2.x += param1.x;
         param2.y += param1.y;
         param2.y += param1.h / 2;
         var _loc4_:RigidBody = new RigidBody("kc",param2);
         if(!param3)
         {
            param2.y -= param1.h / 2;
            _loc4_.addBoxCollider(0,0,param1.w,param1.h,Material.ice());
         }
         else if(param1.x < 0)
         {
            _loc4_.addPolygon([new Point(-param1.w / 2,-param1.h / 2),new Point(param1.w / 2,param1.h / 2),new Point(param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h)],Material.ice());
         }
         else if(param1.x > 0)
         {
            _loc4_.addPolygon([new Point(param1.w / 2,-param1.h / 2),new Point(param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h / 2)],Material.ice());
         }
         _loc4_.addCbTypes(CBTypes.groundType);
         _loc4_.Awake();
         _loc4_.body.userData.data.group = "ground";
         _loc4_.collisionGroup = 2048;
         _loc4_.body.userData.data.data = {
            "time":param1.moveTime,
            "campId":this.userVo.campId
         };
         _loc4_.Velocity = GameFrame.normalToBodyVelocity(param1.vel[0],param1.vel[1]);
         return _loc4_;
      }
      
      override public function addSon(param1:Entity) : void
      {
         if(_childs.length > 0)
         {
            _childs.shift().goToDie();
         }
         _childs.push(param1);
         super.addSon(param1);
         param1.setLayerIndex(this.layerIndex - 20);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override public function destory() : void
      {
         var _loc3_:int = 0;
         var _loc1_:RigidBody = null;
         var _loc2_:SkillEntity = null;
         super.destory();
         _loc3_ = 0;
         while(_loc3_ < this._effect2_4s.length)
         {
            _loc1_ = this._effect2_4s[_loc3_ + 1];
            _loc2_ = this._effect2_4s[_loc3_];
            if(_loc1_)
            {
               _loc1_.Destroy();
               _loc1_ = null;
            }
            if(_loc2_)
            {
               _loc2_.destory();
            }
            this._effect2_4s[_loc3_] = null;
            this._effect2_4s[_loc3_ + 1] = null;
            _loc3_ += 2;
         }
      }
   }
}

