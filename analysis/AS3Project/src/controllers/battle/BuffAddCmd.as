package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetsURL;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ResourceManager;
   import models.vo.BuffVO;
   import models.vo.ResourceVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class BuffAddCmd extends SimpleCommand
   {
      
      public function BuffAddCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:BuffEffectEntity = null;
         var _loc3_:int = 0;
         var _loc7_:ResourceVO = null;
         var _loc6_:String = null;
         "cmdBuffAdd";
         var _loc2_:BuffVO = param1.getBody() as BuffVO;
         var _loc5_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(_loc2_.targetId) as PlayerEntity;
         if(_loc5_)
         {
            SimpleTextLog.getIns().log2("BuffAddCmd=" + _loc2_.config.id,_loc2_.id,_loc2_.config.name,"attributeT=" + _loc2_.config.attributeT,_loc5_.userVo.configVo.name);
            if(_loc2_.config.pool)
            {
               _loc4_ = BuffEffectEntity.shift(_loc2_);
               _loc4_.Init(_loc2_);
            }
            else
            {
               _loc4_ = new BuffEffectEntity(_loc2_);
            }
            _loc5_.addBuff(_loc2_,_loc4_);
            if(_loc2_ && _loc2_.config.id == 8013901)
            {
               BuffModelManager.getIns().updateBuffNow(_loc2_,33);
            }
            if(_loc5_.userVo)
            {
               _loc3_ = _loc2_.config.resourcesId;
               _loc7_ = ResourceManager.getIns().getResourcesByID(_loc3_);
               if(_loc7_ && _loc7_.icon1 && _loc7_.icon1 != "")
               {
                  _loc6_ = _loc7_.icon1;
                  _loc6_ = AssetsURL.getBuffUrl(_loc6_);
                  facade.sendNotification("nfAddBuff",{
                     "buff":_loc2_,
                     "user":_loc5_.userVo,
                     "url":_loc6_
                  });
               }
            }
         }
      }
   }
}

