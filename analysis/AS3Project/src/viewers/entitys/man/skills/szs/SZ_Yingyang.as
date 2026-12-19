package viewers.entitys.man.skills.szs
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.net.BundleLoader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import models.managers.DragonResourceManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SZ_Yingyang
   {
      
      private var eff1:SkillEntity;
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      private var assi:AssetItem;
      
      private var mc:MovieClip;
      
      private var resvo:ResourceVO;
      
      public function SZ_Yingyang(param1:PlayerEntity, param2:SkillConfigVO)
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
         parent.releaseSkc(skillConfigVo);
      }
      
      private function load() : void
      {
         var _loc2_:BundleLoader = null;
         var _loc3_:Object = null;
         var _loc1_:int = SkillModelManager.getIns().getSkillConfigVOByID(skillConfigVo.id).resourceId;
         if(_loc1_ > 0)
         {
            resvo = ResourceManager.getIns().getResourcesByID(_loc1_);
            if(resvo.resourceType == 13)
            {
               _loc2_ = new BundleLoader();
               _loc2_.add(AssetsURL.getAssetsUrl("skill/" + resvo.normal),"swf");
               _loc3_ = resvo.getSkillBattle2URL();
               if(_loc3_)
               {
                  for each(var _loc4_:String in _loc3_)
                  {
                     _loc2_.add(_loc4_ + ".swf","bytes");
                  }
               }
               _loc2_.addEventListener("loadcomplete",onLoadC);
               _loc2_.start();
            }
         }
      }
      
      protected function onLoadC(param1:Event) : void
      {
         var self:SZ_Yingyang;
         var event:Event = param1;
         var url:String = AssetsURL.getAssetsUrl("skill/" + resvo.normal);
         var bar2:Object = this.resvo.getSkillBattle2URL();
         var t:* = 0;
         if(bar2)
         {
            t += bar2.length;
         }
         self = this;
         if(bar2)
         {
            for each(url in bar2)
            {
               DragonResourceManager.getIns().build13(url,function():void
               {
                  t = Number(t) - 1;
                  SimpleTextLog.getIns().log2("t2=",t);
                  if(t == 0)
                  {
                     self.onFacComplete(null);
                  }
               });
            }
         }
      }
      
      private function onFacComplete(param1:Event = null) : void
      {
         var _loc2_:String = AssetsURL.getAssetsUrl("skill/" + resvo.normal);
         assi = AssetManager.getIns().getAsset(_loc2_);
         ManResourceManager.getIns().buildResourceByMan(skillConfigVo.id,assi,false,1,false,false,false,null,this.resvo);
         start();
      }
   }
}

