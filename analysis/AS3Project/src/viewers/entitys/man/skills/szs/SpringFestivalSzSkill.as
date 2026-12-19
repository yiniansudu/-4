package viewers.entitys.man.skills.szs
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.utils.Dictionary;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SpringFestivalSzSkill
   {
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      private var ps:Vector2D;
      
      private var _speed:int = 0;
      
      public function SpringFestivalSzSkill(param1:PlayerEntity, param2:SkillConfigVO)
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
      
      private function start() : void
      {
         addEff1();
      }
      
      private function addEff1() : void
      {
         if(_speed == 0)
         {
            _speed = skillConfigVo.shootSpeedX;
         }
         var _loc2_:SkillConfigVO = skillConfigVo.clone();
         ps = this.parent.position.clone();
         var _loc1_:SkillEntity = parent.addSKillEntity("effect1",_loc2_,ps,false,this.parent.userVo.campId,1,2,2,1000,SZSkill,1);
         BattleMap.Ins.swapManLayerChild();
      }
   }
}

