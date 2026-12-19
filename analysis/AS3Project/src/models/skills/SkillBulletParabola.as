package models.skills
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillBulletParabola extends SkillBullet
   {
      
      private var _bod:Body;
      
      private var v_x_1:Number = 0;
      
      private var v_y_1:Number = 0;
      
      private var G:Number;
      
      public function SkillBulletParabola(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override protected function onShoot() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc8_:Number = NaN;
         skc.shootSpeedX = 0;
         skc.shootSpeedY = 0;
         super.onShoot();
         var _loc11_:Vector2D = getLocalPosition();
         var _loc15_:Vector2D = _loc11_.subtract(new Vector2D(pos.x + skc.x * this.man.direction,pos.y + skc.y));
         G = cfg.shootSpeedY;
         var _loc12_:Number = cfg.shootSpeedX;
         var _loc13_:Number = _loc15_.x;
         var _loc9_:Number = _loc15_.y * -1;
         var _loc6_:Number = G * _loc13_ / (2 * _loc12_ * _loc12_);
         var _loc3_:Number = 1;
         var _loc4_:Number = _loc6_ - _loc9_ / _loc13_;
         var _loc7_:Number = _loc3_ * _loc3_ - 4 * _loc6_ * _loc4_;
         trace("s,h,a,b,c",_loc13_,_loc9_,"a=" + _loc6_,"b=" + _loc3_,_loc4_,"delta=" + _loc7_);
         if(_loc7_ >= 0)
         {
            _loc2_ = (-_loc3_ + Math.sqrt(_loc7_)) / (2 * _loc6_);
            _loc1_ = (-_loc3_ - Math.sqrt(_loc7_)) / (2 * _loc6_);
            _loc14_ = Math.atan(_loc2_) + (_loc13_ < 0 ? 3.141592653589793 : 0);
            _loc10_ = Math.atan(_loc1_) + (_loc13_ < 0 ? 3.141592653589793 : 0);
            v_x_1 = Math.cos(_loc14_) * _loc12_;
            v_y_1 = Math.sin(_loc14_) * _loc12_;
            _loc5_ = Math.cos(_loc10_) * _loc12_;
            _loc8_ = Math.sin(_loc10_) * _loc12_;
            trace("v_x_1=" + v_x_1,"v_y_1=" + v_y_1);
         }
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         super.doAdvanceTime(param1);
         if(this._skillEntity && this._skillEntity.body)
         {
            _loc2_ = this._skillEntity.body.position;
            _loc2_.x += v_x_1 * 0.0333;
            _loc2_.y += -(v_y_1 * 0.0333);
            this._skillEntity.body.position = _loc2_;
            v_y_1 += G * 0.0333;
         }
      }
   }
}

