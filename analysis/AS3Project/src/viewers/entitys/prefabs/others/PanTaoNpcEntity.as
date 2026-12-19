package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.AnimationEvent;
   import flash.geom.Rectangle;
   import models.managers.ManModelManager;
   import models.vo.BodyUserData;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PanTaoRoleEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class PanTaoNpcEntity extends WTrigger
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
      
      public function PanTaoNpcEntity(param1:ObjectVO)
      {
         var _loc3_:MonsterConfigVO = null;
         var _loc2_:UserVO = null;
         var _loc4_:Vector2D = null;
         super(param1);
         this.stay = param1.properties.stayTime;
         this.rigid.setSensor(true,1,-1);
         if(this.objvo.properties.cfg && this.objvo.properties.cfg.monsterId > 0)
         {
            _monsterId = this.objvo.properties.cfg.monsterId;
            _loc3_ = ManModelManager.getIns().getManById(this.objvo.properties.cfg.monsterId,"monster") as MonsterConfigVO;
            _loc3_ = _loc3_.clone() as MonsterConfigVO;
            _loc2_ = UserVO.buildFrom(_loc3_);
            _loc2_.type = _loc3_.getType();
            _loc2_.charID = _loc3_.id;
            _loc2_.configVo = _loc3_;
            _loc2_.campId = 2;
            _loc4_ = new Vector2D(this.objvo.x,this.objvo.y);
            ApplicationFacade.getInstance().sendNotification("addMonster",{
               "userVo":_loc2_,
               "pos":_loc4_,
               "scaleX":1,
               "birthId":1,
               "parent":null
            });
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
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
            _armature.getBone("w").visible = true;
         }
      }
      
      override public function OnSensorExit(param1:Object) : void
      {
         super.OnSensorExit(param1);
         var _loc2_:PanTaoRoleEntity = param1.gameObject as PanTaoRoleEntity;
         if(_loc2_)
         {
            _loc2_.OnExit(this);
            _armature.getBone("w").visible = false;
         }
      }
      
      public function giveItem(param1:PanTaoRoleEntity) : Boolean
      {
         var _loc2_:PanTaoGameTrigger = Prefab.getObjByName("gameControl");
         _loc2_.ToCatch(param1,this);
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
      
      public function ToCatch(param1:PanTaoRoleEntity) : void
      {
         SimpleTextLog.getIns().log2("解救过了没有=" + this._hasCatched);
         if(_hasCatched == false)
         {
            _armature.animation.gotoAndPlay("dead");
            _hasCatched = true;
            giveItem(param1);
            this.rigid.active = false;
         }
      }
   }
}

