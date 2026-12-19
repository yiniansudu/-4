package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.StringUtil;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BodyUserData;
   import viewers.entitys.Entity;
   import viewers.entitys.prefabs.WTrigger;
   
   public class WanshengluTrigger extends WTrigger
   {
      
      private var buff_add:Array;
      
      private var buff_del:Array;
      
      private var isAdded:Boolean;
      
      private var _currMan:Object;
      
      private var isDeled:Boolean;
      
      public function WanshengluTrigger(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         buff_add = StringUtil.getSepArray(this.objvo.properties.buff_add);
         buff_del = StringUtil.getSepArray(this.objvo.properties.buff_del);
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Entity = null;
         _loc2_ = null;
         super.advanceTime(param1);
         if(!isAdded && _isEnter)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(buff_add[0]);
            if(_loc2_)
            {
               BuffModelManager.getIns().createBuff([buff_add[1]],null,1,_loc2_.userVo);
               isAdded = true;
               _loc2_.isHide = true;
            }
         }
         if(!isDeled && _isEnter)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(buff_del[0]);
            if(_loc2_)
            {
               BuffModelManager.getIns().delByconfigId(_loc2_.userVo.entitieId,buff_del[1]);
               isDeled = true;
               _loc2_.isHide = false;
            }
         }
      }
      
      override protected function onExit() : void
      {
         super.onExit();
         isDeled = false;
         isAdded = false;
      }
   }
}

