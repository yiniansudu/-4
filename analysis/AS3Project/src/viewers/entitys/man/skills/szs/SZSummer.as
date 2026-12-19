package viewers.entitys.man.skills.szs
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.net.BundleLoader;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import models.managers.DragonResourceManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SZSummer
   {
      
      private var resvo:ResourceVO;
      
      private var parent:PlayerEntity;
      
      private var skillConfigVo:SkillConfigVO;
      
      public function SZSummer(param1:PlayerEntity, param2:SkillConfigVO)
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
         var self:SZSummer;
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
         var _loc3_:String = AssetsURL.getAssetsUrl("skill/" + resvo.normal);
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(_loc3_);
         ManResourceManager.getIns().buildResourceByMan(skillConfigVo.id,_loc2_,false,1,false,false,false,null,this.resvo);
         start();
      }
      
      private function onC(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().buildResourceByMan(skillConfigVo.id,_loc2_,false,1,false);
         start();
      }
      
      private function addEffect1_1() : void
      {
         var _loc3_:SkillConfigVO = skillConfigVo;
         var _loc4_:Vector2D = this.parent.position.clone();
         _loc3_.shootThrough = 1;
         _loc3_.shootFrame = -1;
         _loc3_.shootSpeedY = 0;
         var _loc1_:String = "ef_" + this.parent.userVo.get1CharID();
         var _loc2_:Object = [{
            "x":0,
            "alone":1,
            "y":0,
            "arrow":0,
            "type":"bulletFollwSelf",
            "shootFrame":1,
            "shootSpeedX":0,
            "assetLink":[_loc1_],
            "shootSpeedY":0,
            "layerIndex":-1,
            "shootTime":_loc3_.shootTime,
            "isSzSkill":1,
            "deleteShowRole":1
         },{
            "targetFixedPos":[""],
            "shootFrame":1,
            "shootSpeedX":_loc3_.shootSpeedX,
            "type":"move",
            "shootTime":_loc3_.shootTime,
            "shootSpeedY":0
         }];
         skillConfigVo.param = JSON.stringify(_loc2_);
         parent.toIdle();
         parent.releaseSkc(skillConfigVo);
         parent.display.visible = false;
      }
   }
}

