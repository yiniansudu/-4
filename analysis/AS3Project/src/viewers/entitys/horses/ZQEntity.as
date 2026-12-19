package viewers.entitys.horses
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import flash.utils.setTimeout;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import utils.Physics;
   import viewers.entitys.horses.skills.ZQAoyi;
   import viewers.entitys.man.SkillEntity;
   
   public class ZQEntity extends HorseEntity
   {
      
      private var _skil1:SkillConfigVO;
      
      private var ar:Array;
      
      private var poss:Array;
      
      private var aoyiSubSkillTime:int = 0;
      
      private var isAoyiSubSkill:Boolean;
      
      private var aoyiSkillConfig:Object;
      
      private var _follow:Body;
      
      public function ZQEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         super.advanceTime(param1);
         if(currentActionState == 756)
         {
            if(_follow)
            {
               _loc2_ = this._follow.position;
               _loc2_.x = this.position.x;
               _loc2_.y = this.position.y;
               this._follow.position = _loc2_;
            }
         }
         if(this.aoyiSubSkillTime > 0)
         {
            this.aoyiSubSkillTime -= param1;
            if(this.aoyiSubSkillTime <= 0)
            {
               toAoyiSubSkill();
            }
         }
      }
      
      public function toAoyiSubSkill() : void
      {
         if(this.isAoyiSubSkill)
         {
            return;
         }
         this.isAoyiSubSkill = true;
         this.releaseSkc(aoyiSkillConfig.subs[0]);
         this.aoyiSubSkillTime = -1;
         if(_follow && _follow.space)
         {
            _follow.space.bodies.remove(_follow);
            _follow = null;
         }
      }
      
      override protected function skill1() : void
      {
         var _loc3_:int = 0;
         super.skill1();
         ar = [14,16,19,24,29,32];
         poss = [new Vector2D(this.position.x + 39,this.position.y - 111),new Vector2D(this.position.x + -147,this.position.y - 101),new Vector2D(this.position.x + -83,this.position.y - 158),new Vector2D(this.position.x + -162,this.position.y - 130),new Vector2D(this.position.x + -12,this.position.y - 104),new Vector2D(this.position.x + 67,this.position.y - 150)];
         var _loc2_:SkillConfigVO = skillConfigVo.clone();
         _loc2_.x = _loc2_.y = 0;
         _loc2_.shootTime = 500;
         _loc2_.arrow = 1;
         _loc2_.shootSpeedX = 100;
         _loc2_.shootSpeedY = 200;
         _loc2_.assetLink = ["effect1_1","effect1_2"];
         _skil1 = _loc2_;
         var _loc1_:int = int(ar.length);
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            setTimeout(addEff1,ar.shift() * 33);
            _loc3_++;
         }
      }
      
      private function addEff1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Vector2D = poss.shift();
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",_skil1,_loc2_,true,userVo.campId);
      }
      
      override protected function aoyiSkill() : void
      {
         super.aoyiSkill();
         this.aoyiSubSkillTime = 1400;
         this.isAoyiSubSkill = false;
         this.aoyiSkillConfig = this.skillConfigVo;
         this._follow = createCircle(this.position.clone(),60);
      }
      
      private function createCircle(param1:Vector2D, param2:int) : Body
      {
         var _loc3_:Body = Physics.Ins.createCircle2(new Rectangle(param1.x,param1.y,param2,param2),new Vec2());
         _loc3_.allowRotation = false;
         _loc3_.gravMass = 0;
         var _loc4_:BodyUserData = new BodyUserData();
         _loc4_.entity = new ZQAoyi(this);
         _loc4_.group = "monster";
         _loc4_.data = {"isFollow":true};
         _loc3_.userData.data = _loc4_;
         _loc3_.velocity = new Vec2(0,0);
         _loc3_.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
         _loc3_.shapes.at(0).filter.fluidGroup = -1;
         _loc3_.shapes.at(0).filter.fluidMask = 0;
         return _loc3_;
      }
      
      override public function destory() : void
      {
         if(_follow && _follow.space)
         {
            _follow.space.bodies.remove(_follow);
            _follow = null;
         }
         super.destory();
      }
   }
}

