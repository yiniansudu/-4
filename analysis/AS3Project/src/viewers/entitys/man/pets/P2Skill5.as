package viewers.entitys.man.pets
{
   import com.game.engine.textures.Texture;
   import flash.display.MovieClip;
   import models.managers.ManResourceManager;
   import models.vo.SkillConfigVO;
   import modules.skywars.RigidBody;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.NeZha2Entity;
   import viewers.entitys.man.SkillEntity;
   
   public class P2Skill5 extends SkillEntity
   {
      
      private var shootNum:int;
      
      private var stime:int;
      
      private var rigid:RigidBody;
      
      private var man:NeZha2Entity;
      
      private var index:int;
      
      public function P2Skill5(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
         this.updateByDir(false);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         super.updateBodyVelocity(param1);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override protected function getABTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc3_:MovieClip = null;
         var _loc4_:* = undefined;
         if(this.skp && this.skp.angle != 0)
         {
            if(!_assetDict["ab"][effName][this.skp.angle])
            {
               _loc3_ = ManResourceManager.getIns().getMcByCharId(this.userVo.charID,"ab_" + this._effName);
               _loc3_.rotation = this.skp.angle;
               _loc3_.scaleY = this.skp.cfg.scaleY || 1;
               _loc4_ = Texture.drawMcToTextures(_loc3_,false,1,1);
               _assetDict["ab"][effName][this.skp.angle] = _loc4_;
            }
            return _assetDict["ab"][effName][this.skp.angle];
         }
         var _loc5_:int = 0;
         if(_direction == -1)
         {
            _loc5_ = 1;
         }
         if(!_assetDict["ab"][effName])
         {
            throw new Error("找不到ab." + effName,this.userVo.name);
         }
         return _assetDict["ab"][effName][_loc5_];
      }
      
      override public function updateDisplay() : void
      {
         if(display.rotation != skp.cfg.startAngle)
         {
            display.rotation = skp.cfg.startAngle;
            if(this.skp.cfg.hasOwnProperty("scaleY"))
            {
               display.scaleY = this.skp.cfg.scaleY;
            }
         }
      }
   }
}

