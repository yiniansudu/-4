package viewers.entitys.man.skills.szs
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SZ_DY_ZZ
   {
      
      private var eff1:SkillEntity;
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      private var assi:AssetItem;
      
      private var mc:MovieClip;
      
      public function SZ_DY_ZZ(param1:PlayerEntity, param2:SkillConfigVO)
      {
         super();
         this.parent = param1;
         this.skillConfigVo = param2;
         var _loc3_:Dictionary = ManResourceManager.getIns().getResourceByManId(param2.id);
         if(!_loc3_)
         {
            load();
            return;
         }
         start();
      }
      
      private function start() : void
      {
         addEffect1_1();
      }
      
      private function load() : void
      {
         var _loc2_:ResourceVO = null;
         var _loc1_:int = SkillModelManager.getIns().getSkillConfigVOByID(skillConfigVo.id).resourceId;
         if(_loc1_ > 0)
         {
            _loc2_ = ResourceManager.getIns().getResourcesByID(_loc1_);
            if(_loc2_ && _loc2_.battle)
            {
               AssetManager.getIns().loadAsset(AssetsURL.getAssetsUrl("skill/" + _loc2_.battle),"swf",onC);
            }
         }
      }
      
      private function onC(... rest) : void
      {
         assi = rest[0];
         ManResourceManager.getIns().buildResourceByMan(skillConfigVo.id,assi,false,1,false);
         start();
      }
      
      private function addEffect1_1() : void
      {
         var u11:int;
         var resvo:ResourceVO;
         var c:Class;
         var ps:Vector2D = this.parent.position.clone();
         var tar:Entity = BattleModelManager.getIns().getManInNearView(this.parent,[]);
         if(tar)
         {
            ps.x = tar.position.x;
            ps.y = tar.position.y;
         }
         u11 = SkillModelManager.getIns().getSkillConfigVOByID(skillConfigVo.id).resourceId;
         if(u11 > 0)
         {
            resvo = ResourceManager.getIns().getResourcesByID(u11);
            if(resvo && resvo.battle)
            {
            }
         }
         c = AssetManager.getIns().getClass(AssetsURL.getAssetsUrl("skill/" + resvo.battle),"mc_eff1");
         mc = new c();
         mc.addFrameScript(mc.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               remove();
            };
         })());
         BattleMap.Ins.addChild1(mc);
         mc.x = ps.x;
         mc.y = ps.y;
         GameFrame.juggler.delayCall(addeff2,330);
      }
      
      private function remove() : void
      {
         if(mc && mc.parent && mc.parent.contains(mc))
         {
            mc.parent.removeChild(mc);
            mc = null;
         }
      }
      
      private function addeff2() : void
      {
         var _loc3_:SkillConfigVO = skillConfigVo;
         _loc3_ = _loc3_.clone();
         var _loc4_:Vector2D = this.parent.position.clone();
         var _loc2_:Entity = BattleModelManager.getIns().getManInNearView(this.parent,[]);
         if(_loc2_)
         {
            _loc4_.x = _loc2_.position.x;
            _loc4_.y = _loc2_.position.y;
         }
         _loc4_.y -= 450;
         var _loc1_:SkillEntity = parent.addSKillEntity("effect1_2",_loc3_,_loc4_,false,this.parent.userVo.campId,1,2,2,1000,SZSkill);
         if(_loc1_)
         {
            _loc1_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc1_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
         }
         BattleMap.Ins.swapManLayerChild();
      }
   }
}

