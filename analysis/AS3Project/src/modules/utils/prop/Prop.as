package modules.utils.prop
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.filesystem.File;
   import flash.geom.ColorTransform;
   import models.GameData;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.PropVo;
   import models.vo.module.SoulBeadVo;
   import models.vo.module.SoulVo;
   import models.vo.module.TitleVo;
   import models.vo.module.YiPanVo;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicSprite;
   import modules.utils.AttributeValue;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   
   public class Prop extends BasicSprite
   {
      
      public static const BATTLE_BOX:int = 2;
      
      protected var renewIcon:Bitmap;
      
      protected var icon:Bitmap;

      private var fireworkTint:ColorTransform;
      
      protected var _itemVo:ItemVo;
      
      protected var _propVo:PropVo;
      
      protected var _equipmentVo:EquipmentVo;
      
      protected var _fashionVo:FashionVo;
      
      protected var _magicweaponVo:MagicweaponVo;
      
      protected var _titleVo:TitleVo;
      
      protected var _featherVo:FeatherVo;
      
      protected var _wingVo:WingVo;
      
      protected var _soulVo:SoulVo;
      
      protected var _soulBeadVo:SoulBeadVo;
      
      protected var _yiPanVo:YiPanVo;
      
      protected var _ID:int;
      
      protected var _Name:String = "prop";
      
      protected var _quality:int;
      
      protected var _itemType:String;
      
      protected var _type:int = -1;
      
      protected var _propType:int = -1;
      
      protected var _part:String = "";
      
      public var hasIcon:Boolean;
      
      public var loadComCallBack:Function;
      
      public var data:Object = {};
      
      public function Prop(param1:int)
      {
         super();
         _ID = param1;
         setVo();
         initProp();
      }
      
      protected function initProp() : void
      {
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(ItemVoManager.getIns().getResourceIdById(ID));
         if(!_loc2_)
         {
            throw new Error("找不到 resouce=" + ID);
         }
         var _loc1_:String = _loc2_.normal;
         if(_loc2_.icon50)
         {
            _loc1_ = _loc2_.icon50;
         }
         if(PropList.data[ID] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            this.addChild(icon);
            if((ID == 139300022 || ID == 139300023) && !File.applicationDirectory.resolvePath("assets/icon/prop/" + _loc1_).exists)
            {
               AssetManager.getIns().loadAsset(AssetsURL.PATH + "assets/icon/horseHead/" + (ID == 139300022 ? "1005200.png" : "1005400.png"),"pic",onComplete);
            }
            else if(ID == 162300021 && !File.applicationDirectory.resolvePath("assets/icon/prop/162300021.png").exists)
            {
               AssetManager.getIns().loadAsset(AssetsURL.getPetHeadUrl("2002041.png"),"pic",onComplete);
            }
            else if(String(ID).substr(0,1) == "6")
            {
               AssetManager.getIns().loadAsset(AssetsURL.getWingUrl(_loc1_),"pic",onComplete);
            }
            else
            {
               AssetManager.getIns().loadAsset(AssetsURL.getPropUrl(offlineIcon(_loc1_)),"pic",onComplete);
            }
         }
         else
         {
            addIcon();
         }
      }
      
      private function offlineIcon(fileName:String) : String
      {
         // The offline bundle lacks the character fishing chest. Use the
         // sibling chest artwork only when the original is unavailable.
         if(ID == 197100011 && !File.applicationDirectory.resolvePath("assets/icon/prop/" + fileName).exists)
            return "197100010.png";
         var firework:Boolean = ID == 144100025 || ID == 144200024;
         if(!firework && !(_fashionVo && /^3[0-4][12]0[2-7](19|20|21|22)01$/.test(String(ID))))
         {
            return fileName;
         }
         var folder:File = File.applicationDirectory.resolvePath("assets/icon/prop");
         if(fileName != ID + ".png" || folder.resolvePath(fileName).exists)
         {
            return fileName;
         }
         if(firework)
         {
            fireworkTint = ID == 144100025 ? new ColorTransform(0.35,1,0.42) : new ColorTransform(0.3,0.68,1.15);
            return "144000011.png";
         }
         if(_fashionVo.part == "fashionWeapon")
         {
            for each(var quality:int in [0,4])
            {
               var sameRole:String = "3" + quality + fileName.substr(2);
               if(folder.resolvePath(sameRole).exists)
               {
                  return sameRole;
               }
            }
         }
         return fileName.substr(0,3) + "01" + fileName.substr(5);
      }

      protected function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var loaded:Bitmap = _loc2_.bitmap;
         if(fireworkTint)
         {
            loaded = new Bitmap(loaded.bitmapData.clone());
            loaded.bitmapData.colorTransform(loaded.bitmapData.rect,fireworkTint);
         }
         loaded.smoothing = true;
         if((ID == 162300021 || ID == 139300022 || ID == 139300023) && (loaded.width != 50 || loaded.height != 50))
         {
            var tile:flash.display.BitmapData = new flash.display.BitmapData(50,50,true,0);
            var ratio:Number = Math.min(50 / loaded.width,50 / loaded.height);
            tile.draw(loaded,new flash.geom.Matrix(ratio,0,0,ratio,(50 - loaded.width * ratio) / 2,(50 - loaded.height * ratio) / 2),null,null,null,true);
            loaded = new Bitmap(tile);
         }
         PropList.data[ID] = loaded;
         addIcon();
      }
      
      protected function addIcon() : void
      {
         if(icon)
         {
            if(this.contains(icon))
            {
               this.removeChild(icon);
            }
            icon = null;
         }
         icon = PropList.getClone(ID);
         this.addChildAt(icon,0);
         hasIcon = true;
         loadComCallBack && loadComCallBack();
      }
      
      protected function setVo() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = _ID.toString().substr(0,1);
         if(_loc1_ == "1")
         {
            _propVo = ItemVoManager.getIns().getPropVoById(ID);
            _Name = _propVo.name;
            _quality = _propVo.quality;
            _itemType = "item";
            _type = _propVo.type;
            _propType = _propVo.propType;
         }
         else if(_loc1_ == "2")
         {
            _equipmentVo = ItemVoManager.getIns().getEquipmentVoById(ID).clone;
            _Name = _equipmentVo.name;
            _quality = _equipmentVo.quality;
            _itemType = "equipment";
            _part = _equipmentVo.part;
         }
         else if(_loc1_ == "3")
         {
            _fashionVo = ItemVoManager.getIns().getFashionVoById(ID).cloneFashion;
            _Name = _fashionVo.name;
            _quality = _fashionVo.quality;
            _itemType = "fashion";
            _part = _fashionVo.part;
         }
         else if(_loc1_ == "4")
         {
            _magicweaponVo = ItemVoManager.getIns().getMagicweaponVoById(_ID).clone;
            _Name = _magicweaponVo.name;
            _quality = _magicweaponVo.quality;
            _itemType = "amulet";
            _part = _magicweaponVo.part;
         }
         else if(_loc1_ == "5")
         {
            _titleVo = ItemVoManager.getIns().getTitleVoById(_ID);
            _Name = _titleVo.name;
            _quality = _titleVo.quality;
            _itemType = "amulet";
            _part = _titleVo.part;
         }
         else if(_loc1_ == "6")
         {
            _loc2_ = int(_ID.toString().substr(1,1));
            if(_loc2_ == 0)
            {
               _wingVo = ItemVoManager.getIns().getWingVoById(_ID);
               _Name = _wingVo.name;
               _quality = _wingVo.quality;
               _itemType = "wing";
               _part = _wingVo.part;
            }
            else if(_loc2_ == 9)
            {
               _featherVo = ItemVoManager.getIns().getFeatherVoById(_ID).cloneFeather;
               _Name = _featherVo.name;
               _quality = _featherVo.quality;
               _itemType = "feather";
               _part = _featherVo.part;
            }
         }
         else if(_loc1_ == "7")
         {
            _soulVo = Unify.vo(_ID,"Soul.xml").cloneSoul;
            _Name = _soulVo.name;
            _quality = _soulVo.quality;
            _itemType = "soul";
            _part = _soulVo.part;
         }
         else if(_loc1_ == "8")
         {
            _soulBeadVo = Unify.vo(_ID,"SoulBead.xml").cloneSoulBead;
            _Name = _soulBeadVo.name;
            _quality = _soulBeadVo.quality;
            _itemType = "soulBead";
         }
         else
         {
            _loc1_ = _ID.toString().substr(0,2);
            if(_loc1_ == "91")
            {
               _yiPanVo = Unify.vo(_ID,"YiPan.xml").cloneYiPan;
               _Name = _yiPanVo.name;
               _quality = _yiPanVo.quality;
               _itemType = "yiPan";
            }
            else if(_ID == 900000001 || _ID == 900000019)
            {
               _propVo = ItemVoManager.getIns().getPropVoById(ID);
               _Name = _propVo.name;
               _quality = _propVo.quality;
               _itemType = "item";
               _type = _propVo.type;
               _propType = _propVo.propType;
            }
         }
      }
      
      public function get Quality() : Object
      {
         var _loc1_:Object = PropColor.getColorType(_quality);
         _loc1_.quality = _quality;
         return _loc1_;
      }
      
      public function get ID() : int
      {
         return _ID;
      }
      
      public function get Name() : String
      {
         return _Name;
      }
      
      public function get propVo() : PropVo
      {
         return _propVo;
      }
      
      public function get equipmentVo() : EquipmentVo
      {
         return _equipmentVo;
      }
      
      public function get magicweaponVo() : MagicweaponVo
      {
         return _magicweaponVo;
      }
      
      public function get fashionVo() : FashionVo
      {
         return _fashionVo;
      }
      
      public function get wingVo() : WingVo
      {
         return _wingVo;
      }
      
      public function get featherVo() : FeatherVo
      {
         return _featherVo;
      }
      
      public function get titleVo() : TitleVo
      {
         return _titleVo;
      }
      
      public function get soulVo() : SoulVo
      {
         return _soulVo;
      }
      
      public function get soulBeadVo() : SoulBeadVo
      {
         return _soulBeadVo;
      }
      
      public function get yiPanVo() : YiPanVo
      {
         return _yiPanVo;
      }
      
      public function get itemVo() : ItemVo
      {
         return _itemVo;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         _itemVo = param1;
         if(_propVo)
         {
            _propVo.buildFromObject(param1.cloneToObject());
            addNewIcon();
         }
         else if(_equipmentVo)
         {
            _equipmentVo.buildFromObject(param1.cloneToObject());
            addNewIcon();
         }
         else if(_magicweaponVo)
         {
            if(param1.fiveElementNames != "")
            {
               _magicweaponVo.buildFromObject(param1.cloneToObject());
            }
            addNewIcon();
         }
         else if(_fashionVo)
         {
            _fashionVo.buildFromObject(param1.cloneToObject());
            _loc2_ = Unify.getTimeString(itemVo.startTime + itemVo.time);
            if(itemVo.startTime != 0 && itemVo.time != -1 && _loc2_ == "-1")
            {
               renewIcon = MaterialManager.getIns().getBitmap("renew_icon");
               this.addChild(renewIcon);
            }
            addNewIcon();
         }
         else if(_titleVo)
         {
            _titleVo.buildFromObject(param1.cloneToObject());
         }
         else if(_featherVo)
         {
            if(param1.entityId != null)
            {
               _featherVo.buildFromObject(param1.cloneToObject());
            }
         }
         else if(_soulVo)
         {
            if(param1.entityId != null)
            {
               _loc3_ = param1.cloneToObject();
               if(_loc3_.soulBeadAttr && Unify.objLength(_loc3_.soulBeadAttr) > 0)
               {
                  _loc3_ = Unify.cloneToObject(param1.orgData);
                  for(var _loc4_:String in _loc3_.soulBeadAttr)
                  {
                     _loc3_[_loc4_] -= _loc3_.soulBeadAttr[_loc4_];
                  }
                  for(_loc4_ in _loc3_)
                  {
                     if(AttributeValue.attributeToName(_loc4_) != "")
                     {
                        if(!AttributeValue.isPercent(_loc4_))
                        {
                           _loc3_[_loc4_] = Unify.roundFdInt(_loc3_[_loc4_]);
                        }
                        if(AttributeValue.isPercent(_loc4_))
                        {
                           _loc3_[_loc4_] = Unify.roundFd(Number(_loc3_[_loc4_]));
                        }
                        else
                        {
                           _loc3_[_loc4_] = Unify.roundFdInt(_loc3_[_loc4_]);
                        }
                     }
                  }
               }
               _soulVo.buildFromObject(_loc3_);
            }
         }
         else if(_yiPanVo)
         {
            if(param1.entityId != null)
            {
               _yiPanVo.buildFromObject(param1.cloneToObject());
            }
         }
      }
      
      private function addNewIcon() : void
      {
         if(!GameData.systemData.readSo().hasNew)
         {
            return;
         }
         if(itemVo.isNew == true)
         {
            renewIcon = MaterialManager.getIns().getBitmap("new_icon");
            this.addChild(renewIcon);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         renewIcon = null;
         icon = null;
         _itemVo = null;
         _propVo = null;
         _equipmentVo = null;
         _magicweaponVo = null;
         _titleVo = null;
         _featherVo = null;
         _wingVo = null;
         _soulVo = null;
      }
      
      public function get itemType() : String
      {
         return _itemType;
      }
      
      public function get type() : int
      {
         return _type;
      }
      
      public function set propType(param1:int) : void
      {
         _propType = param1;
      }
      
      public function get propType() : int
      {
         return _propType;
      }
      
      public function get part() : String
      {
         return _part;
      }
   }
}

