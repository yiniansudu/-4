package viewers.entitys.man.enemys
{
   import com.game.engine.animation.Tween;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3652_4;
   
   public class E3652 extends MonsterEntity
   {
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_1_mc:MovieClip;
      
      private var mc_hulu:MovieClip;
      
      public function E3652()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_effect4_1)
         {
            if(_effect4_1.isDie || _effect4_1.deleted)
            {
               if(_effect4_1_mc && _effect4_1_mc.parent.contains(_effect4_1_mc))
               {
                  _effect4_1_mc.parent.removeChild(_effect4_1_mc);
                  _effect4_1_mc = null;
               }
               if(mc_hulu && mc_hulu.parent.contains(mc_hulu))
               {
                  mc_hulu.parent.removeChild(mc_hulu);
               }
               mc_hulu = null;
               _effect4_1 = null;
            }
            else if(_effect4_1_mc)
            {
               _effect4_1_mc.gotoAndStop(_effect4_1.nowAnimation.currentFrame);
            }
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = this.skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff_hulu,495);
         GameFrame.juggler.delayCall(addeff41,1320);
      }
      
      private function addeff_hulu() : void
      {
         var t:Tween;
         var resourcesId:int = _manConfigVo.resourcesId;
         var rvo:ResourceVO = ResourceManager.getIns().getResourcesByID(resourcesId);
         var url:String = rvo.getManNormalURL();
         var ca:Class = AssetManager.getIns().getClass(url,"mc_hulu");
         this.mc_hulu = new ca();
         BattleMap.Ins.addChild1(mc_hulu);
         mc_hulu.scaleX = 0.2;
         mc_hulu.scaleY = 0.2;
         mc_hulu.x = this.position.x;
         mc_hulu.y = this.position.y;
         t = new Tween(this.mc_hulu,690);
         t.animate("rotation",360);
         t.animate("x",this.screenRange.width / 2);
         t.animate("y",130);
         t.scaleToX(1);
         t.scaleToY(1);
         t.onComplete = function():void
         {
            mc_hulu.rotation = 0;
         };
         GameFrame.juggler.add(t);
      }
      
      private function addeff41() : void
      {
         var _loc3_:SkillConfigVO = _skillConfigVo4.subs[0];
         var _loc6_:Vector2D = new Vector2D(this.screenRange.width / 2,200);
         _effect4_1 = addSKillEntity("effect4_1",_loc3_,_loc6_,true,this.userVo.campId,1,2,2,-1,Skill3652_4);
         var _loc2_:int = _manConfigVo.resourcesId;
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         var _loc4_:String = _loc5_.getManNormalURL();
         var _loc1_:Class = AssetManager.getIns().getClass(_loc4_,"mc_effect4_1");
         _effect4_1_mc = new _loc1_();
         _effect4_1_mc.cacheAsBitmap = true;
         _effect4_1_mc.mouseChildren = _effect4_1_mc.mouseEnabled = false;
         _effect4_1_mc.x = _loc6_.x;
         _effect4_1_mc.y = _loc6_.y;
         BattleMap.Ins.addChildManTop(_effect4_1_mc);
         BattleMap.Ins.addChildManTop(mc_hulu);
      }
   }
}

