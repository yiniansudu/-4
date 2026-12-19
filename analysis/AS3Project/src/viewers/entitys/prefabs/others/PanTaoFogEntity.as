package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.events.AnimationEvent;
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
   
   public class PanTaoFogEntity extends WTrigger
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
      
      public function PanTaoFogEntity(param1:ObjectVO)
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
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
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
         }
      }
      
      override public function OnSensorExit(param1:Object) : void
      {
         super.OnSensorExit(param1);
         var _loc2_:PanTaoRoleEntity = param1.gameObject as PanTaoRoleEntity;
         if(_loc2_)
         {
            _loc2_.OnExit(this);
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
      }
      
      public function ToCatch(param1:PanTaoRoleEntity, param2:Boolean) : void
      {
         SimpleTextLog.getIns().log2("摘过了没有=" + this._hasCatched);
         if(_hasCatched == false)
         {
            _hasCatched = true;
            this.destroy();
         }
      }
   }
}

