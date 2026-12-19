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
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SZ_XuanYu
   {
      
      private var eff1:SkillEntity;
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      private var assi:AssetItem;
      
      private var mc:MovieClip;
      
      private var targetPos:Vector2D;
      
      public function SZ_XuanYu(param1:PlayerEntity, param2:SkillConfigVO)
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
         addEffect1();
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
      
      private function addEffect1() : void
      {
         var _loc5_:int = 0;
         var _loc6_:Vector2D = this.parent.position.clone();
         var _loc3_:Entity = BattleModelManager.getIns().getManInNearView(this.parent,[]);
         if(_loc3_)
         {
            _loc6_.x = _loc3_.position.x;
            _loc6_.y = _loc3_.position.y;
         }
         if(_loc6_.y < 100)
         {
            _loc6_.y = 100;
         }
         var _loc4_:SkillConfigVO = skillConfigVo;
         _loc4_ = _loc4_.clone();
         _loc4_.shootSpeedX = _loc4_.shootSpeedY = 0;
         var _loc1_:SkillEntity = parent.addSZSKillEntity("effect1",_loc4_,_loc6_,false,this.parent.userVo.campId,1,2,2,1100,SZSkill,0,false);
         this.targetPos = _loc6_;
         var _loc2_:Array = [new Vector2D(0,-430),new Vector2D(-116,-430),new Vector2D(116,-430)];
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            GameFrame.juggler.delayCall(addEffect1_1,(_loc5_ * 3 + 5) * 33,_loc2_[_loc5_]);
            _loc5_++;
         }
      }
      
      private function addEffect1_1(param1:Vector2D) : void
      {
         var _loc4_:Vector2D = this.targetPos.clone();
         _loc4_.x = _loc4_.x + param1.x;
         _loc4_.y += param1.y;
         if(_loc4_.y < 100)
         {
            _loc4_.y = 100;
         }
         var _loc3_:SkillConfigVO = skillConfigVo;
         _loc3_ = _loc3_.clone();
         _loc3_.assetLink = ["effect1_1","effect1_2"];
         var _loc2_:SkillEntity = parent.addSKillEntity("effect1_1",_loc3_,_loc4_,false,this.parent.userVo.campId,1,2,2,1000,SZSkill_xianyu);
      }
   }
}

