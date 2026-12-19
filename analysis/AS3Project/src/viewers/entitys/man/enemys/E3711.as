package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3711 extends MonsterEntity
   {
      
      private static const STATE_1:uint = 1;
      
      private static const STATE_2:uint = 2;
      
      private static const STATE_3:uint = 3;
      
      private static const STATE_4:uint = 4;
      
      private var nodes:Object = {};
      
      private var paths:Object = {};
      
      private var currPath:Array;
      
      private var state:int = 1;
      
      private var startNode:int = 1;
      
      private var typeNode:int = 1;
      
      private var endNode:int = 2;
      
      private var _lavo:Vec2 = new Vec2();
      
      private var currPathName:String;
      
      private var currPathInd:int;
      
      private var escapeArr:Array;
      
      private var _speed:int = 1;
      
      private var currSeekPos:Vec2;
      
      private var currVel:Vec2;
      
      private var waitTime:Number = -1;
      
      private var currBackPos:Vec2;
      
      private var speed_back:int = 420;
      
      private var speed_escape:int = 280;
      
      private var escapeHpPers:Array = [0.75,0.5,0.25];
      
      public function E3711()
      {
         super();
         escapeArr = [new Vec2(-120,900),new Vec2(-120,300),new Vec2(400,-90),new Vec2(1130,-90),new Vec2(1880,300),new Vec2(1880,900)];
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.shapes.at(0).filter.collisionMask = 524288;
         param1.shapes.at(1).filter.collisionMask = 524288;
         param1;
         this.toSwing();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         super.onNormalTextureReady();
         getRes();
         var _loc4_:Array = resourceVo.jsonCfgs.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            _loc3_ = _loc1_.split("_");
            _loc2_ = int(_loc3_[1].slice(0,1));
            if(!this.nodes)
            {
               this.nodes = {};
            }
            if(!this.nodes[_loc2_])
            {
               this.nodes[_loc2_] = [];
            }
            this.nodes[_loc2_].push(_loc1_);
            _loc5_++;
         }
         this.nodes;
         checkpath();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.waitTime > 0)
         {
            this.waitTime -= param1;
            if(this.waitTime <= 0)
            {
               this.toBack();
            }
         }
      }
      
      private function toBack() : void
      {
         var _loc6_:int = 0;
         var _loc5_:Vec2 = null;
         var _loc4_:int = int(BattleModelManager.getIns().getRandom() * 4) + 1;
         this.endNode = _loc4_;
         checkpath();
         this.endNode = _loc4_;
         var _loc2_:Array = this.currPath[0];
         this.currPath = null;
         var _loc7_:Vec2 = new Vec2(_loc2_[0],_loc2_[1]);
         this.currBackPos = _loc7_;
         var _loc3_:Vec2 = _loc7_.copy();
         var _loc1_:int = 999999;
         _loc6_ = 0;
         while(_loc6_ < escapeArr.length)
         {
            _loc5_ = _loc3_.sub(escapeArr[_loc6_]);
            if(_loc5_.length <= _loc1_)
            {
               _loc1_ = _loc5_.length;
               _loc7_ = escapeArr[_loc6_];
               this.currVel = _loc5_.normalise();
            }
            _loc6_++;
         }
         if(this.body)
         {
            this.body.position = _loc7_;
         }
         this.toAttack(71);
         this.onShootOrMoveing();
         this.state = 4;
         this._speed = 1;
      }
      
      private function checkpath() : void
      {
         startNode = this.endNode;
         var _loc1_:Array = this.nodes[startNode];
         this.currPathName = _loc1_[int(_loc1_.length * Math.random())];
         var _loc2_:Array = this.currPathName.split("-");
         this.endNode = _loc2_[_loc2_.length - 1];
         SimpleTextLog.getIns().log2("startNode=" + startNode,"this.endNode=" + this.endNode,"this.currPathName=" + currPathName);
         currPathInd = 0;
         var _loc3_:String = this.currPathName + ".json";
         _loc3_ = AssetsURL.getAssetsUrl("man/" + _loc3_);
         AssetManager.getIns().loadAsset(_loc3_,"bytes",ont1);
      }
      
      private function ont1(... rest) : void
      {
         var _loc2_:AssetItem = null;
         var _loc3_:Object = null;
         if(!this.paths[this.currPathName])
         {
            _loc2_ = rest[0];
            _loc3_ = JSON.parse(_loc2_.data);
            this.paths[this.currPathName] = _loc3_.pos;
         }
         this.currPath = this.paths[this.currPathName];
      }
      
      private function toSwing() : void
      {
         this.toAttack(71);
         this.onShootOrMoveing();
         this.state = 1;
         this._speed = 1;
      }
      
      private function toEscape() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Vec2 = null;
         this.currPath = null;
         var _loc2_:Vec2 = this.body.position;
         var _loc1_:int = 999999;
         var _loc4_:Vec2 = escapeArr[_loc5_];
         _loc5_ = 0;
         while(_loc5_ < escapeArr.length)
         {
            _loc3_ = escapeArr[_loc5_].sub(_loc2_);
            if(_loc3_.length <= _loc1_)
            {
               _loc1_ = _loc3_.length;
               _loc4_ = escapeArr[_loc5_];
               this.currVel = _loc3_.normalise();
            }
            _loc5_++;
         }
         this.currSeekPos = _loc4_;
         this.toAttack(73);
         this.onShootOrMoveing();
         this.state = 3;
         this._speed = 1;
      }
      
      private function toSpeedUp() : void
      {
         this.toIdle();
         this.toAttack(72);
         this._speed = 3;
         this.state = 2;
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
         if(this.nowAnimation && currentActionState == 71)
         {
            this.nowAnimation.loop = true;
         }
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         var _loc3_:Boolean = false;
         if(this.escapeHpPers.length > 0)
         {
            if(this.userVo.hp / this.userVo.allhpMax <= this.escapeHpPers[0])
            {
               _loc3_ = true;
               this.escapeHpPers.shift();
            }
         }
         if(!_loc3_)
         {
            toSpeedUp();
         }
         else
         {
            toEscape();
         }
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         return false;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 72)
         {
            this.toSwing();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Vec2 = null;
         var _loc4_:Number = NaN;
         var _loc5_:Boolean = false;
         _loc5_ = false;
         if(this.body && this.currPath)
         {
            if(this.currPathInd < this.currPath.length)
            {
               _loc2_ = this.currPath[currPathInd];
               param1 = new Vec2(_loc2_[0],_loc2_[1]);
               _loc3_ = this.body.position;
               _loc4_ = Number(_loc2_[2]);
               this.body.position = param1;
               this.body.rotation = _loc4_;
               _lavo = param1;
               currPathInd += this._speed;
            }
            else
            {
               SimpleTextLog.getIns().log2("到路径尾巴了");
               this.checkpath();
            }
         }
         else if(this.body && this.currSeekPos)
         {
            param1 = this.currVel.mul(this.speed_escape);
            this.body.rotation = this.currVel.angle;
            trace("this.body.position.sub(this.currSeekPos).length",this.body.position.sub(this.currSeekPos).length);
            _loc5_ = false;
            if(this.currVel.x < 0 && this.body.position.x < this.currSeekPos.x)
            {
               _loc5_ = true;
            }
            else if(this.currVel.x > 0 && this.body.position.x > this.currSeekPos.x)
            {
               _loc5_ = true;
            }
            if(this.currVel.y < 0 && this.body.position.y < this.currSeekPos.y)
            {
               _loc5_ = true;
            }
            else if(this.currVel.y > 0 && this.body.position.y > this.currSeekPos.y)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               this.body.position = this.currSeekPos;
               this.currSeekPos = null;
               this.waitTime = 5000;
               param1.setxy(0,0);
            }
            super.updateBodyVelocity(param1);
         }
         else if(this.body && this.currBackPos)
         {
            param1 = this.currVel.mul(this.speed_back);
            this.body.rotation = this.currVel.angle;
            _loc5_ = false;
            if(this.currVel.x < 0 && this.body.position.x < this.currBackPos.x)
            {
               _loc5_ = true;
            }
            else if(this.currVel.x > 0 && this.body.position.x > this.currBackPos.x)
            {
               _loc5_ = true;
            }
            if(this.currVel.y < 0 && this.body.position.y < this.currBackPos.y)
            {
               _loc5_ = true;
            }
            else if(this.currVel.y > 0 && this.body.position.y > this.currBackPos.y)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               this.body.position = this.currBackPos;
               this.currBackPos = null;
               param1.setxy(0,0);
               this.toSwing();
               this.checkpath();
            }
            super.updateBodyVelocity(param1);
         }
      }
   }
}

