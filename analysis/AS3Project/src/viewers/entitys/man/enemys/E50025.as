package viewers.entitys.man.enemys
{
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E50025 extends MonsterEntity
   {
      
      private var mc_effect4Mc:MovieClip;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _effect4_1:SkillEntity;
      
      public function E50025()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_actionState == 74)
         {
            if(_nowAnimation)
            {
               if(_nowAnimation.currentFrame >= 18)
               {
                  addEffect4_1();
               }
            }
         }
         if(_effect4_1 && _effect4_1.deleted == false && _effect4_1.body)
         {
            _effect4_1.bodyPosition.setxy(mc_effect4Mc.x + mc_effect4Mc.mc.x * mc_effect4Mc.scaleX,mc_effect4Mc.y + mc_effect4Mc.mc.y);
         }
         if(_effect4_1 && _effect4_1.deleted)
         {
            _effect4_1 = null;
         }
      }
      
      private function addEffect4_1() : void
      {
         if(!_effect4_1)
         {
            _effect4_1 = addSKillEntity("effect4_1",_skillConfigVo4,this.position,true,this.userVo.campId);
            mc_effect4Mc.gotoAndPlay(1);
         }
      }
      
      override protected function skill4() : void
      {
         var _loc1_:Class = null;
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = _skillConfigVo;
         }
         super.skill4();
         if(!mc_effect4Mc)
         {
            if(!_normalUrl)
            {
               getRes();
            }
            _loc1_ = AssetManager.getIns().getAsset(_normalUrl).loaderInfo.applicationDomain.getDefinition("mc_effect4") as Class;
            mc_effect4Mc = new _loc1_();
         }
         var _loc2_:Vector2D = new Vector2D(this.position.x + this.direction * 68,this.position.y - 36);
         mc_effect4Mc.x = _loc2_.x;
         mc_effect4Mc.y = _loc2_.y;
         mc_effect4Mc.gotoAndStop(1);
         mc_effect4Mc.scaleX = this.direction;
      }
   }
}

