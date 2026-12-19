package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3071 extends MonsterEntity
   {
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var url:String;
      
      private var mc_dead:MovieClip;
      
      public function E3071()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         var _loc1_:int = _manConfigVo.resourcesId;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         url = _loc2_.getManNormalURL();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = true;
         _loc3_ = 0;
         while(_loc3_ < _sons.length)
         {
            if(_sons[_loc3_].userVo.isDie == false)
            {
               _loc2_ = false;
               break;
            }
            _loc3_++;
         }
         if(_loc2_ && isDie == false)
         {
            this.userVo.updateHP(-this.userVo.hpMax,false);
            this.setToDie();
            return;
         }
         super.advanceTime(param1);
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:SkillConfigVO = SkillModelManager.getIns().getSkillConfigVOByID(MonsterConfigVO(this._manConfigVo).appearSkill);
         _loc1_ = _loc1_.clone();
         _loc1_.summonCoord = new Point(-325,-100);
         checkZhaoHuan(_loc1_);
         _loc1_ = _loc1_.clone();
         _loc1_.summonCoord = new Point(325,-100);
         checkZhaoHuan(_loc1_);
      }
      
      override public function addSon(param1:Entity) : void
      {
         _sons.push(param1);
      }
      
      override protected function die() : void
      {
         ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this.userVo);
         if(_nowAnimation)
         {
            _nowAnimation.destroy();
            _nowAnimation = null;
         }
         GameFrame.juggler.remove(this);
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_dead");
         mc_dead = new _loc1_();
         Sprite(this._display.getChildAt(0)).addChild(mc_dead);
         mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
      }
   }
}

