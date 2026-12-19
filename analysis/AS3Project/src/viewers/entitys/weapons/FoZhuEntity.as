package viewers.entitys.weapons
{
   import com.game.net.AssetItem;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillFoz_3;
   
   public class FoZhuEntity extends MagicWeaponEntity
   {
      
      private var releaseMc:MovieClip;
      
      private var _ready:Boolean;
      
      private var _ind:int;
      
      private var ca:Class;
      
      public function FoZhuEntity()
      {
         super();
      }
      
      override public function skill(param1:int) : void
      {
         if(_ready)
         {
            onSkill();
            return;
         }
         if(skillConfigVo.nowCD != 0)
         {
            return;
         }
         super.skill(param1);
         skillConfigVo.nowCD = skillConfigVo.cd;
         _ind = 0;
      }
      
      override protected function onSkill() : void
      {
         var _loc1_:SkillEntity = null;
         var _loc2_:Body = null;
         var _loc4_:BodyUserData = null;
         var _loc3_:Material = null;
         if(_ready == false)
         {
            return;
         }
         _ind = _ind + 1;
         var _loc5_:MovieClip = releaseMc["m" + _ind];
         releaseMc.removeChild(_loc5_);
         var _loc6_:Vector2D = this.position.clone();
         _loc6_.x = _loc6_.x + _loc5_.x;
         _loc6_.y += _loc5_.y;
         if(this.userVo.charID == 439000006)
         {
            _loc1_ = addSKillEntity("effect1_1",skillConfigVo,_loc6_,true,this.userVo.campId,1,2,2,-1,SkillFoz_3);
            _loc1_.updateDirection(1);
            _loc2_ = Physics.Ins.createCircle2(new Rectangle(_loc6_.x,_loc6_.y,10,10),new Vec2());
            _loc2_.gravMass = 0;
            _loc4_ = new BodyUserData();
            _loc4_.entity = null;
            _loc4_.group = "monster";
            _loc2_.userData.data = _loc4_;
            _loc2_.velocity = new Vec2(skillConfigVo.shootSpeedX * this.direction,skillConfigVo.shootSpeedY);
            _loc3_ = new Material(1,0,0,1,0);
            _loc2_.shapes.at(0).material = _loc3_;
            _loc2_.shapes.at(0).filter.collisionGroup = 1;
            _loc2_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            _loc2_.shapes.at(0).filter.fluidGroup = -1;
            _loc2_.shapes.at(0).filter.fluidMask = 0;
            SkillFoz_3(_loc1_).add(_loc2_);
         }
         else
         {
            _loc1_ = addSKillEntity("effect1_1",skillConfigVo,_loc6_,true,this.userVo.campId);
         }
         if(_ind >= 5)
         {
            display.visible = false;
            toIdle();
            _ready = false;
            _ind = 0;
            releaseMc.parent.removeChild(releaseMc);
            releaseMc = null;
            releaseMc = new ca();
            releaseMc.mouseEnabled = releaseMc.mouseChildren = false;
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         _display.addChild(releaseMc);
         _ready = true;
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         super.onNormalLoadedAfter(param1);
         ca = param1.loaderInfo.applicationDomain.getDefinition("mc_effect1") as Class;
         releaseMc = new ca();
         releaseMc.mouseEnabled = releaseMc.mouseChildren = false;
      }
   }
}

