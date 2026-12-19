package viewers.entitys.man.skills.szs
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.managers.BuffModelManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SZ_Midautumn
   {
      
      private var eff1:SkillEntity;
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      private var assi:AssetItem;
      
      private var mc:MovieClip;
      
      public function SZ_Midautumn(param1:PlayerEntity, param2:SkillConfigVO)
      {
         super();
         this.parent = param1;
         this.skillConfigVo = param2;
         var _loc3_:Vector2D = this.parent.position.clone();
         if(this.parent.body)
         {
            _loc3_ = new Vector2D(this.parent.bodyPosition.x,this.parent.bodyPosition.y);
         }
         this.createSonMonster(param2,_loc3_);
      }
      
      protected function createSonMonster(param1:SkillConfigVO, param2:Vector2D) : void
      {
         var _loc6_:MonsterConfigVO = null;
         var _loc4_:UserVO = null;
         var _loc5_:Object = null;
         var _loc3_:int = 0;
         if(param1)
         {
            if(param1.summonMonster > 0)
            {
               _loc6_ = ManModelManager.getIns().getManById(param1.summonMonster,"monster") as MonsterConfigVO;
               _loc6_ = _loc6_.clone() as MonsterConfigVO;
               _loc4_ = UserVO.buildFrom(_loc6_);
               _loc4_.type = _loc6_.getType();
               _loc4_.charID = _loc6_.id;
               _loc4_.configVo = _loc6_;
               _loc4_.campId = this.parent.userVo.campId;
               _loc4_.isRole = false;
               _loc4_.isLuoHan_ChenShi = this.parent.userVo.isLuoHan_ChenShi;
               _loc4_.oldAtk = _loc4_.atk;
               _loc4_.father = this.parent.userVo;
               _loc4_.atk = this.parent.userVo.allatk;
               _loc4_.critical = this.parent.userVo.allcritical;
               _loc4_.lucky = this.parent.userVo.alllucky;
               _loc4_.hit = this.parent.userVo.allhit;
               _loc4_.protectedData.build(_loc4_.cloneToObject());
               if(param1.summonCoord == null)
               {
                  param1.summonCoord = new Point();
               }
               param2.x += param1.summonCoord.x * this.parent.direction;
               param2.y += param1.summonCoord.y;
               _loc5_ = {"scaleX":1};
               _loc5_.parent = this.parent;
               _loc3_ = -1;
               if(param1.summonMonsterInherit == 1)
               {
                  _loc3_ = 1;
               }
               ApplicationFacade.getInstance().sendNotification("addMonster",{
                  "userVo":_loc4_,
                  "pos":param2,
                  "birthId":_loc3_,
                  "parent":_loc5_.parent,
                  "buff":param1.summonBuff,
                  "scaleX":_loc5_.scaleX,
                  "obj":_loc5_
               });
               BuffModelManager.getIns().createSummonBuf(_loc4_,param1.summonBuff);
            }
         }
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
         var _loc2_:SkillConfigVO = skillConfigVo;
         _loc2_ = _loc2_.clone();
         var _loc3_:Vector2D = this.parent.position.clone();
         var _loc1_:SkillEntity = parent.addSKillEntity("effect1",_loc2_,_loc3_,false,this.parent.userVo.campId,1,2,2,1000,SZSkill);
      }
   }
}

