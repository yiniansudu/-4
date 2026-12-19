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
   
   public class SZTongTian
   {
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      public function SZTongTian(param1:PlayerEntity, param2:SkillConfigVO)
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
         var _loc1_:Dictionary = ManResourceManager.getIns().getResourceByManId(skillConfigVo.id);
         var _loc2_:Vector.<Texture> = _loc1_["ac"]["effect2_1"];
         var _loc3_:BitmapSprite = new BitmapSprite(_loc2_);
         _loc3_.x = parent.position.x;
         _loc3_.y = parent.position.y;
         GameFrame.juggler.add(_loc3_);
         _loc3_.loop = false;
         _loc3_.playCompleteRemove = true;
         BattleMap.Ins.addChild(_loc3_);
         GameFrame.juggler.delayCall(addEff1,495);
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
      
      private function addEff1() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [{
            "x":80,
            "y":-56,
            "sx":100,
            "sy":0
         },{
            "x":85,
            "y":-126,
            "sx":100,
            "sy":-40
         },{
            "x":87,
            "y":-38,
            "sx":100,
            "sy":40
         },{
            "x":110,
            "y":-67,
            "sx":100,
            "sy":0
         },{
            "x":102,
            "y":-47,
            "sx":100,
            "sy":20
         }];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addEffect1_1,_loc2_ * 33 * 3,_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addEffect1_1(param1:Object) : void
      {
         var _loc2_:SkillConfigVO = skillConfigVo;
         var _loc3_:Vector2D = this.parent.position.clone();
         _loc3_.x += param1.x * this.parent.direction;
         _loc3_.y += param1.y;
         _loc2_.shootThrough = 1;
         _loc2_.shootSpeedY = param1.sy;
         _loc2_.arrow = 1;
         parent.addSKillEntity("effect1_1",_loc2_,_loc3_,true,this.parent.userVo.campId,1,2,2,1000,SZSkill);
         BattleMap.Ins.swapManLayerChild();
      }
   }
}

