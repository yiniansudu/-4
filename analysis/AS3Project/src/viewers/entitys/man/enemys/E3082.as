package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.ai.acs.WalkAI3082;
   import models.constants.GroupType;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3082 extends MonsterEntity
   {
      
      private var _bms:Array = [];
      
      private var _arrs:Array;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var wall1:Body;
      
      private var _par:Entity;
      
      public function E3082()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         buildArrow();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         wall1 = BattleMap.Ins.map.createItem(new Rectangle(0,500,70,1000),GroupType.EDGE_ROLE,BodyType.DYNAMIC);
         wall1.gravMass = 0;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(wall1 && this._body)
         {
            wall1.velocity.setxy(0,0);
            wall1.position.x = this._body.position.x;
            wall1.position.y = 500;
         }
         if(!_AI)
         {
            _AI = new WalkAI3082(this,this.direction,200);
         }
         if(_par)
         {
            if(_par.isDie || _par.deleted)
            {
               if(_AI)
               {
                  _AI.destroy();
               }
               _AI = null;
               setToDie();
               goToDie();
               _par = null;
            }
         }
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         _par = param1;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         _AI = new WalkAI3082(this,this.direction,220);
         startShoot();
      }
      
      override public function setToDie() : void
      {
         if(wall1)
         {
            if(wall1.space)
            {
               wall1.space.bodies.remove(wall1);
            }
         }
         wall1 = null;
         super.setToDie();
      }
      
      override protected function walk() : void
      {
         super.walk();
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
      }
      
      override public function updateDirection(param1:int) : void
      {
         var _loc2_:int = 0;
         super.updateDirection(param1);
         _loc2_ = 0;
         while(_loc2_ < _bms.length)
         {
            _bms[_loc2_].scaleX = this.direction;
            _bms[_loc2_].x = this.direction * 77;
            _loc2_++;
         }
      }
      
      private function buildArrow() : void
      {
         var _loc2_:Vector.<Texture> = undefined;
         var _loc4_:int = 0;
         var _loc3_:BitmapSprite = null;
         _loc2_ = _assetDict["ac"]["attack_1"];
         var _loc1_:Array = [-86,-180,-264,-354];
         _bms = [];
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc3_ = new BitmapSprite(_loc2_);
            _loc3_.play();
            display.addChild(_loc3_);
            _loc3_.y = _loc1_[_loc4_];
            _loc3_.x = 77 * direction;
            _bms.push(_loc3_);
            _loc4_++;
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:int = 0;
         if(!_assetDict || isDie || deleted)
         {
            return;
         }
         super.toAttack(param1);
         _skillConfigVo1 = skillConfigVo;
         _loc2_ = 0;
         while(_loc2_ < _bms.length)
         {
            _bms[_loc2_].visible = true;
            _loc2_++;
         }
         _arrs = _bms.concat();
         GameFrame.juggler.delayCall(shootArrow,100);
         startShoot();
      }
      
      private function startShoot() : void
      {
         var _loc1_:Number = MathUtil.random(6000,12000);
         GameFrame.juggler.delayCall(toAttack,_loc1_,41);
      }
      
      private function shootArrow() : void
      {
         if(_arrs.length == 0)
         {
            return;
         }
         var _loc1_:BitmapSprite = _arrs.shift();
         _loc1_.visible = false;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += _loc1_.x;
         _loc3_.y += _loc1_.y;
         var _loc2_:SkillConfigVO = _skillConfigVo1.clone();
         addSKillEntity("attack_1",_loc2_,_loc3_,true,this.userVo.campId);
         GameFrame.juggler.delayCall(onShootC,_loc2_.shootTime,_loc1_);
         GameFrame.juggler.delayCall(shootArrow,1000);
      }
      
      private function onShootC(param1:BitmapSprite) : void
      {
         param1.visible = true;
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.y = 0;
         if(this.direction == 1)
         {
            if(param1.x > 0)
            {
               param1.x = 0;
            }
         }
         else if(this.direction == -1)
         {
            if(param1.x < 0)
            {
               param1.x = 0;
            }
         }
         super.onHurtVelocity(param1);
      }
      
      override protected function removeAI() : void
      {
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         if(_AI)
         {
            _AI.start();
         }
      }
   }
}

