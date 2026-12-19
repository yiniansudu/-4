package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.events.AnimationEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.vo.BodyUserData;
   import models.vo.MonsterConfigVO;
   import models.vo.ResourceVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PanTaoRoleEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class PanTaoTreeItemEntity extends WTrigger
   {
      
      private var stay:Number;
      
      private var currstay:Number;
      
      private var _bodyRec:Rectangle;
      
      private var _monster:MonsterEntity;
      
      private var _monsterId:int;
      
      private var _moveUpSpeed:Number;
      
      private var moveDir:int;
      
      private var _upDownRange:Array;
      
      private var _hasCatched:Boolean;
      
      private var _time:int = 0;
      
      public function PanTaoTreeItemEntity(param1:ObjectVO)
      {
         super(param1);
         this.stay = param1.properties.stayTime;
         this.rigid.setSensor(true,1,-1);
      }
      
      public function get hasCatched() : Boolean
      {
         return _hasCatched;
      }
      
      override protected function getAssetUrl() : String
      {
         var _loc1_:MonsterConfigVO = null;
         var _loc2_:ResourceVO = null;
         if(this.objvo.properties.cfg && this.objvo.properties.cfg.monsterId > 0)
         {
            _monsterId = this.objvo.properties.cfg.monsterId;
            _loc1_ = ManModelManager.getIns().getManById(this._monsterId,"monster") as MonsterConfigVO;
            _loc2_ = ResourceManager.getIns().getResourcesByID(_loc1_.resourcesId);
            return _loc2_.getManBattleURL();
         }
         return super.getAssetUrl();
      }
      
      override protected function getBoxOffset() : Point
      {
         var _loc1_:Array = null;
         if(!_bodyRec)
         {
            if(this.objvo.properties.cfg && this.objvo.properties.cfg.bodyRec)
            {
               _loc1_ = this.objvo.properties.cfg.bodyRec.split(",");
               _bodyRec = new Rectangle(_loc1_[0],_loc1_[1],_loc1_[2],_loc1_[3]);
            }
            else
            {
               _bodyRec = new Rectangle();
            }
         }
         return new Point(_bodyRec.x,_bodyRec.y);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Bone = null;
         var _loc5_:Armature = null;
         var _loc4_:PanTaoGameTrigger = null;
         var _loc2_:int = 0;
         super.advanceTime(param1);
         _time += param1;
         if(_time >= 1000)
         {
            _time -= 1000;
            if(_armature && _armature.getBone("progress"))
            {
               _loc3_ = _armature.getBone("progress");
               _loc5_ = _loc3_.childArmature;
               if(_loc5_)
               {
                  _loc4_ = Prefab.getObjByName("gameControl");
                  _loc2_ = int(_loc4_.bags[3] || 0);
                  _loc5_.animation.gotoAndStop(_loc2_ + "",0);
               }
            }
         }
      }
      
      public function step(param1:Number, param2:Number) : void
      {
         if(deleted)
         {
            return;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this.display && this.display.parent && this.display.parent.contains(this.display))
         {
            this.display.parent.removeChild(this.display);
         }
      }
      
      protected function onC(param1:AnimationEvent) : void
      {
         this.destroy();
      }
      
      override public function OnSensorEnter(param1:BodyUserData) : void
      {
         super.OnSensorEnter(param1);
         var _loc2_:PanTaoRoleEntity = param1.gameObject as PanTaoRoleEntity;
         if(_loc2_)
         {
            _loc2_.OnEnter(this);
            if(_armature.getBone("w"))
            {
               _armature.getBone("w").visible = true;
            }
         }
      }
      
      override public function OnSensorExit(param1:Object) : void
      {
         super.OnSensorExit(param1);
         var _loc2_:PanTaoRoleEntity = param1.gameObject as PanTaoRoleEntity;
         if(_loc2_)
         {
            _loc2_.OnExit(this);
            if(_armature.getBone("w"))
            {
               _armature.getBone("w").visible = false;
            }
         }
      }
      
      public function giveItem(param1:PanTaoRoleEntity, param2:Boolean) : Boolean
      {
         var _loc3_:PanTaoGameTrigger = Prefab.getObjByName("gameControl");
         _loc3_.ToCatch(param1,this,param2);
         return false;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         step(0,0);
      }
      
      override protected function onFacComplete() : void
      {
         super.onFacComplete();
         if(_armature.getBone("w"))
         {
            _armature.getBone("w").visible = false;
         }
      }
      
      public function ToCatch(param1:PanTaoRoleEntity, param2:Boolean) : void
      {
         SimpleTextLog.getIns().log2("摘过了没有=" + this._hasCatched);
         if(_hasCatched == false)
         {
            _armature.animation.gotoAndPlay("dead");
            _hasCatched = true;
            giveItem(param1,param2);
            this.rigid.active = false;
         }
      }
   }
}

