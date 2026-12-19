package viewers.entitys.man.skills.szs
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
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
   
   public class SZ_DY_Taisan
   {
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      private var eff1:SkillEntity;
      
      public function SZ_DY_Taisan(param1:PlayerEntity, param2:SkillConfigVO)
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
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().buildResourceByMan(skillConfigVo.id,_loc2_,false,1,false);
         start();
      }
      
      private function addEffect1_1() : void
      {
         var _loc1_:SkillConfigVO = skillConfigVo.clone();
         var _loc2_:Vector2D = this.parent.position.clone();
         _loc1_.shootThrough = 1;
         _loc1_.shootSpeedX = 0;
         _loc1_.shootSpeedY = -600;
         _loc1_.shootTime = 500;
         eff1 = parent.addSZSKillEntity("eff1",_loc1_,_loc2_,true,this.parent.userVo.campId,1,2,2,1000,SZSkill,0,false,null,1);
         BattleMap.Ins.swapManLayerChild();
         GameFrame.juggler.delayCall(addeff2,825);
      }
      
      private function addeff2() : void
      {
         var _loc2_:SkillConfigVO = skillConfigVo;
         var _loc3_:Vector2D = this.parent.position.clone();
         var _loc1_:Entity = BattleModelManager.getIns().getManInNearView(this.parent,[]);
         if(_loc1_)
         {
            _loc3_.x = _loc1_.position.x;
         }
         parent.addSZSKillEntity("eff2",_loc2_,_loc3_,false,this.parent.userVo.campId,1,2,2,1000,SZSkill,0,false,null,1);
         BattleMap.Ins.swapManLayerChild();
         GameFrame.juggler.delayCall(addeff3,198);
      }
      
      private function addeff3() : void
      {
         var _loc1_:SkillConfigVO = skillConfigVo.clone();
         _loc1_.hitRangeType = 21;
         var _loc2_:Vector2D = this.parent.position.clone();
         parent.addSZSKillEntity("eff3",_loc1_,_loc2_,false,this.parent.userVo.campId,1,2,2,1000,SZSkill,0,false,null,1);
      }
   }
}

