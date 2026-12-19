package modules.utils.propskill
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import modules.basic.BasicSprite;
   import modules.pet.model.PetModelManager;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropList;
   
   public class PropSkill extends BasicSprite
   {
      
      private var icon:Bitmap;
      
      private var _ID:int;
      
      private var _skillVo:Object;
      
      private var isSmall:Boolean;
      
      private var isMedium:Boolean;
      
      private var _Name:String = "prop";
      
      public var skillLevel:int = 0;
      
      public var data:Object;
      
      public var closed:Boolean;
      
      public var uvoSkillConfig:SkillConfigVO;
      
      public var consumeMp:Array;
      
      public function PropSkill(param1:int, param2:String = null, param3:Boolean = false, param4:Boolean = false)
      {
         var _loc7_:String = null;
         var _loc6_:ResourceVO = null;
         var _loc5_:Object = null;
         super();
         this.isSmall = param3;
         this.isMedium = param4;
         this._ID = param1;
         _skillVo = SkillModelManager.getIns().getSkillConfigVOByID(param1);
         if(_skillVo == null)
         {
            _skillVo = PetModelManager.getIns().getPetPerksById(param1);
         }
         if(_skillVo)
         {
            _Name = _skillVo.name;
         }
         if(param2 != null)
         {
            if(param2.split(".").length == 1)
            {
               _loc7_ = param2 + ".png";
            }
            else
            {
               _loc7_ = param2;
            }
         }
         else
         {
            _loc6_ = ResourceManager.getIns().getResourcesByID(_skillVo.resourceId);
            _loc7_ = _loc6_.normal;
         }
         if(param3)
         {
            _loc5_ = PropList.dataSkill[ID + "small"];
         }
         else
         {
            _loc5_ = PropList.dataSkill[ID];
         }
         if(_loc5_ == null || _loc7_ != null)
         {
            icon = MaterialManager.getIns().getBitmap("load_skill_icon");
            this.addChild(icon);
            if(param3)
            {
               icon.width = icon.height = 34;
            }
            else if(param4)
            {
               icon.width = icon.height = 53;
            }
            AssetManager.getIns().loadAsset(AssetsURL.getSkillUrl(_loc7_,param3),"pic",onComplete);
         }
         else
         {
            addIcon();
         }
      }
      
      private function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         if(isSmall)
         {
            PropList.dataSkill[ID + "small"] = _loc2_.bitmap;
         }
         else
         {
            PropList.dataSkill[ID] = _loc2_.bitmap;
         }
         addIcon();
      }
      
      private function addIcon() : void
      {
         if(icon)
         {
            if(this.contains(icon))
            {
               this.removeChild(icon);
            }
            icon = null;
         }
         if(isSmall)
         {
            icon = PropList.getCloneSkill(ID + "small");
         }
         else
         {
            icon = PropList.getCloneSkill(ID);
         }
         this.addChildAt(icon,0);
      }
      
      public function get ID() : int
      {
         return _ID;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         icon = null;
      }
      
      public function get skillVo() : Object
      {
         return _skillVo;
      }
      
      public function get Name() : String
      {
         return _Name;
      }
   }
}

