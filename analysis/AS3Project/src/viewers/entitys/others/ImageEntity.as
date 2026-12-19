package viewers.entitys.others
{
   import com.game.engine.animation.IArmature;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import models.DragonParamLoader;
   import models.PropertyName;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.DragonResourceManager;
   import nape.phys.Body;
   import viewers.component.AnimationMovieclip;
   import viewers.entitys.Entity;
   
   public class ImageEntity extends Entity
   {
      
      private var mani:AnimationMovieclip;
      
      private var _aniPath:Array;
      
      private var iar:IArmature;
      
      public function ImageEntity()
      {
         super();
      }
      
      public function draw() : void
      {
         var _loc6_:String = null;
         var _loc5_:String = null;
         var _loc7_:LevelConfigVO = null;
         var _loc3_:String = null;
         var _loc4_:AssetItem = null;
         var _loc1_:Class = null;
         var _loc2_:Boolean = false;
         var _loc8_:ObjectVO = this.properties;
         if(_loc8_.properties.hasOwnProperty("mcRender"))
         {
            _loc6_ = _loc8_.properties.mcRender.split(".")[0];
            _loc5_ = _loc8_.properties.mcRender.split(".")[1];
            if(_loc6_ == "map")
            {
               _loc7_ = BattleModelManager.getIns().levelInfo;
               _loc3_ = _loc7_.mapURL;
               _loc3_ = AssetsURL.getMapURL(_loc3_) + ".swf";
               _loc4_ = AssetManager.getIns().getAsset(_loc3_);
               _loc1_ = _loc4_.loaderInfo.applicationDomain.getDefinition(_loc5_) as Class;
               _loc2_ = true;
               if(_loc8_.properties.hasOwnProperty("mcLoop"))
               {
                  if(_loc8_.properties.mcLoop == "false")
                  {
                     _loc2_ = false;
                  }
               }
               mani = new AnimationMovieclip(_loc1_,_loc2_);
               this.getDisplayLayer(1).addChild(mani.mc);
            }
         }
         if(this.properties.properties.hasOwnProperty(PropertyName.aniPath))
         {
            _aniPath = this.properties.properties.aniPath.split(",");
            buildDragon(_aniPath[0]);
         }
         GameFrame.juggler.add(this);
         if(this.properties.properties.hasOwnProperty("active"))
         {
            if(typeof this.properties.properties["active"] == "string")
            {
               this.properties.properties["active"] = this.properties.properties["active"] == "true";
            }
            this.active = this.properties.properties["active"];
         }
         if(this.properties.properties.hasOwnProperty("layerIndex"))
         {
            this.setLayerIndex(this.properties.properties["layerIndex"]);
            BattleModelManager.getIns().addEntity(this,0);
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         if(this.properties.properties.hasOwnProperty("active"))
         {
            if(typeof this.properties.properties["active"] == "string")
            {
               this.properties.properties["active"] = this.properties.properties["active"] == "true";
            }
            this.active = this.properties.properties["active"];
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(mani)
         {
            mani.advanceTime(param1);
         }
      }
      
      private function buildDragon(param1:String) : void
      {
         new DragonParamLoader(AssetsURL.getMapURL(param1),this.onccc1,3);
         param1;
      }
      
      private function onccc1(param1:Object) : void
      {
         var _loc2_:Armature = null;
         if(_deleted)
         {
            return;
         }
         var _loc3_:String = param1[0];
         if(_loc3_ == AssetsURL.getMapURL(this._aniPath[0]))
         {
            DragonResourceManager.getIns().addBattleDisposeUrl(AssetsURL.getMapURL(this._aniPath[0]));
            _loc2_ = DragonResourceManager.getIns().getArmature(_loc3_,this._aniPath[1]);
            if(_loc2_)
            {
               this.getDisplayLayer(1).addChild(_loc2_.display as DisplayObject);
               _loc2_.animation.gotoAndPlay("idle");
               this.iar = new IArmature(_loc2_);
            }
         }
      }
      
      override public function destory() : void
      {
         if(this.iar)
         {
            if(GameFrame.juggler)
            {
               GameFrame.juggler.remove(this.iar);
            }
            this.iar.destroy();
         }
         super.destory();
      }
   }
}

