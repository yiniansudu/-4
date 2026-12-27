package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.ResourceManager;
   import models.vo.DropVO;
   import models.vo.ResourceVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.SoulVo;
   import modules.utils.MaterialManager;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class DropEntity extends Entity
   {
      
      private var _drovo:DropVO;
      
      public var AllPick:Vector.<DropEntity>;
      
      public var tempallPick:Vector.<DropEntity>;
      
      private var _addSkill:Boolean;
      
      private var _gravity:Number;
      
      public function DropEntity()
      {
         super();
      }
      
      public function set addSkill(param1:Boolean) : void
      {
         _addSkill = param1;
      }
      
      override public function get drovo() : DropVO
      {
         return _drovo;
      }
      
      override protected function getRes() : void
      {
         var _loc4_:EquipmentVo = null;
         var _loc1_:ResourceVO = null;
         var _loc3_:PropVo = null;
         var _loc2_:SoulVo = null;
         _loc1_ = null;
         if(_drovo.getIsEquip())
         {
            _loc4_ = ItemVoManager.getIns().getEquipmentVoById(drovo.id);
            _loc1_ = ResourceManager.getIns().getResourcesByID(_loc4_.resourceId);
            if(!_loc1_)
            {
               throw new Error("ResourceVO=null" + _loc4_.resourceId);
            }
            _normalUrl = _loc1_.getEquipDropURL();
         }
         else if(_drovo.getIsItem() || _drovo.getIsSpirit() || _drovo.getIsFeather())
         {
            _loc3_ = ItemVoManager.getIns().getPropVoById(drovo.id);
            if(!_loc3_)
            {
               throw new Error("PropVo=null__drovo.id=" + drovo.id);
            }
            if(_loc3_.propType == 81)
            {
               _addSkill = true;
            }
            _loc1_ = ResourceManager.getIns().getResourcesByID(_loc3_.resourceId);
            _normalUrl = _loc1_.normal;
            _normalUrl = AssetsURL.getPropUrl(_normalUrl);
         }
         else if(_drovo.getIsSoul())
         {
            _loc2_ = ItemVoManager.getIns().getSoulVoById(drovo.id);
            _loc1_ = ResourceManager.getIns().getResourcesByID(_loc2_.resourceId);
            if(!_loc1_)
            {
               throw new Error("ResourceVO=null" + _loc2_.resourceId);
            }
            _normalUrl = _loc1_.normal;
            _normalUrl = AssetsURL.getPropUrl(_normalUrl);
         }
         else
         {
            _normalUrl = AssetsURL.getPropUrl(_normalUrl);
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Vec2 = null;
         var _loc4_:Material = null;
         super.setPhysicsBody(param1);
         if(this._addSkill)
         {
            _loc3_ = 100;
            _loc2_ = new Vec2(1,0);
            _loc2_.angle = Math.random() * 2 * 3.141592653589793;
            _loc2_ = _loc2_.muleq(_loc3_);
            this.body.velocity = _loc2_;
            _loc4_ = new Material(1,0,0,1,0);
            param1.shapes.at(0).material = _loc4_;
            GameFrame.juggler.delayCall(destory,15000);
         }
         if(isNaN(this._gravity) == false)
         {
            param1.gravMass = this._gravity;
         }
      }
      
      public function drop(param1:DropVO) : void
      {
         _display.addChild(MaterialManager.getIns().getBitmap("load_prop_icon"));
         this._drovo = param1;
         getRes();
         loadNormal();
      }
      
      override protected function loadNormal() : void
      {
         if(!_normalUrl)
         {
            return;
         }
         var _loc1_:String = "pic";
         if(_normalUrl.slice(_normalUrl.length - 3,_normalUrl.length) == "swf")
         {
            _loc1_ = "swf";
         }
         AssetManager.getIns().loadAsset(_normalUrl,_loc1_,onNormalLoadComplete,null,0,0,null,onNormalLoadError);
      }

      private function onNormalLoadError(... rest) : void
      {
         if(this.deleted || isDie)
         {
            return;
         }
         SimpleTextLog.getIns().log("掉落物图标加载失败，显示静态占位：",String(_drovo ? _drovo.id : 0) + "_" + _normalUrl);
         _display.removeChildren();
         var marker:Shape = new Shape();
         marker.graphics.beginFill(0x3E3630,0.95);
         marker.graphics.lineStyle(2,0xD8B868);
         marker.graphics.drawRoundRect(-23,-23,46,46,8,8);
         marker.graphics.endFill();
         _display.addChild(marker);
         var label:TextField = new TextField();
         label.defaultTextFormat = new TextFormat("Arial",24,0xFFFFFF,true,null,null,null,null,"center");
         label.text = "?";
         label.width = 40;
         label.height = 36;
         label.x = -20;
         label.y = -20;
         label.selectable = false;
         label.mouseEnabled = false;
         _display.addChild(label);
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         var _loc2_:Bitmap = null;
         var _loc4_:Class = null;
         var _loc3_:MovieClip = null;
         if(param1.data is Bitmap)
         {
            _loc2_ = new Bitmap(param1.data.bitmapData);
            _loc2_.x = -_loc2_.width / 2;
            _loc2_.y = -_loc2_.height / 2;
            _display.removeChildren();
            _display.addChild(_loc2_);
         }
         else if(param1.data is MovieClip)
         {
            _loc4_ = param1.loaderInfo.applicationDomain.getDefinition("idle") as Class;
            _loc3_ = new _loc4_();
            _display.removeChildren();
            _display.addChild(_loc3_);
         }
      }
      
      override public function updateDisplay() : void
      {
         super.updateDisplay();
         _position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y + _body.bounds.height / 2 + 15;
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(param1.int2.castBody.userData.data && param1.int2.castBody.userData.data.entity)
         {
            if(param1.int2.castBody.userData.data.entity is DeadEntity)
            {
               BattleMap.Ins.removeDrop(this);
            }
         }
      }
      
      public function setGravity(param1:Number) : void
      {
         this._gravity = param1;
      }
   }
}

