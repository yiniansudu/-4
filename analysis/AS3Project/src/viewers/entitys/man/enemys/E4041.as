package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BuffModelManager;
   import models.skills.SkillBulletAngle;
   import models.skills.SkillParam;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import utils.Physics;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4041 extends MonsterEntity
   {
      
      private var fixedPoint:Array;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var buffIds:Array;
      
      private var addBuffFrame:int;
      
      public function E4041()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.fixedPoint = this.userVo.configVo.param2.skill3.fixedPoint;
               this.buffIds = this.userVo.configVo.param2.skill3.buffIds;
               this.addBuffFrame = this.userVo.configVo.param2.skill3.addBuffFrame;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!fixedPoint)
         {
            fixedPoint = [[0,1090],[480,1110],[1200,1110]];
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         var _loc6_:int = param1.shapes.at(0).filter.collisionGroup;
         var _loc5_:int = param1.shapes.at(0).filter.collisionMask;
         while(param1.shapes.length > 0)
         {
            param1.shapes.remove(param1.shapes.at(0));
         }
         var _loc2_:int = 238;
         var _loc4_:Polygon = Physics.Ins.createPoly(new Rectangle(-_loc2_ / 2,-91.5,_loc2_,183));
         param1.shapes.add(_loc4_);
         var _loc3_:Circle = new Circle(_loc2_ / 2,Vec2.weak(0,0));
         param1.shapes.add(_loc3_);
         _loc4_.filter.collisionGroup = _loc6_;
         _loc4_.filter.collisionMask = _loc5_;
         _loc3_.filter.collisionGroup = _loc6_;
         _loc3_.filter.collisionMask = _loc5_;
      }
      
      override protected function skill3() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 495;
         var _loc2_:int = 0;
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = _skillConfigVo;
         }
         _loc2_ = 0;
         while(_loc2_ < fixedPoint.length)
         {
            GameFrame.juggler.delayCall(addeff2,495,fixedPoint[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addeff2(param1:Array) : void
      {
         var _loc2_:* = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc6_:Vector2D = this.position.clone();
         var _loc4_:Vector2D = new Vector2D(param1[0],param1[1]);
         var _loc5_:Number = _loc4_.subtract(_loc6_).angle2;
         var _loc3_:SkillParam = new SkillParam({
            "type":"bulletAngle",
            "x":10,
            "y":-55,
            "angle":_loc5_,
            "arrow":0,
            "alone":1,
            "shootTime":2508,
            "shootFrame":0,
            "assetLink":["effect3_1"],
            "layerIndex":this.layerIndex + 1,
            "dir":0
         });
         new SkillBulletAngle(this,_loc3_,_skillConfigVo3.clone());
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect4_1" || param1 == "effect4_2")
         {
            param3.x = param2.x;
            param3.y = param2.y;
            param2.x = 0;
            param2.y = 0;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
      
      override public function attacked3(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null, param4:PlayerEntity = null) : void
      {
         super.attacked3(param1,param2,param3,param4);
         if(param1 && param1.userVo && param3 && param3.assetLink && param3.assetLink[0] == "effect3_1" && param4 && param4.nowAnimation.currentFrame >= this.addBuffFrame)
         {
            BuffModelManager.getIns().createBuff(this.buffIds,null,1,param1.userVo,this.userVo);
         }
      }
   }
}

