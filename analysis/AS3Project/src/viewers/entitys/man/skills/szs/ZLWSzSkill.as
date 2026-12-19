package viewers.entitys.man.skills.szs
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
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
   
   public class ZLWSzSkill
   {
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      private var ps:Vector2D;
      
      public function ZLWSzSkill(param1:PlayerEntity, param2:SkillConfigVO)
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
         var _loc1_:Dictionary = ManResourceManager.getIns().getResourceByManId(skillConfigVo.id);
         var _loc2_:Vector.<Texture> = _loc1_["ac"]["effect2_1"];
         var _loc3_:BitmapSprite = new BitmapSprite(_loc2_);
         _loc3_.x = parent.position.x;
         _loc3_.y = parent.position.y;
         GameFrame.juggler.add(_loc3_);
         _loc3_.loop = false;
         _loc3_.playCompleteRemove = true;
         BattleMap.Ins.addChild(_loc3_);
         GameFrame.juggler.delayCall(addEff1,330);
      }
      
      private function addEff1() : void
      {
         var _loc2_:SkillConfigVO = skillConfigVo.clone();
         ps = this.parent.position.clone();
         var _loc1_:SkillEntity = parent.addSKillEntity("effect1_1",_loc2_,ps,true,this.parent.userVo.campId,1,2,2,1000,SZSkill,1);
         BattleMap.Ins.swapManLayerChild();
         GameFrame.juggler.delayCall(addeffect2_2,_loc2_.shootTime,_loc1_);
         _loc2_ = skillConfigVo.clone();
         _loc2_.shootSpeedX *= -1;
         _loc1_ = parent.addSKillEntity("effect1_1",_loc2_,ps,true,this.parent.userVo.campId,1,2,2,1000,SZSkill,1);
         BattleMap.Ins.swapManLayerChild();
         GameFrame.juggler.delayCall(addeffect2_2,_loc2_.shootTime,_loc1_);
      }
      
      private function addeffect2_2(param1:SkillEntity) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:SkillConfigVO = param1.skillConfigVo;
         _loc2_.shootSpeedX *= -1;
         var _loc3_:Vector2D = param1.position;
         _loc3_.y = this.ps.y;
         param1 = parent.addSKillEntity("effect1_1",_loc2_,_loc3_,true,this.parent.userVo.campId,1,2,2,1000,SZSkill,1);
         BattleMap.Ins.swapManLayerChild();
      }
   }
}

