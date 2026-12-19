package viewers.container.uis
{
   import com.game.engine.core.GameFrame;
   import models.GameData;
   import models.vo.AttackInfoVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class DebugWindowMediator extends Mediator
   {
      
      private var wins:Object = {};
      
      public function DebugWindowMediator(param1:Object = null)
      {
         super("DebugWindowMediator",param1);
      }
      
      override public function onRemove() : void
      {
         for each(var _loc1_:DamageDebugWindow in wins)
         {
            if(GameFrame.juggler)
            {
               GameFrame.juggler.remove(_loc1_);
            }
            _loc1_.removeChildren();
            _loc1_.parent.removeChild(_loc1_);
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:AttackInfoVO = null;
         _loc2_ = null;
         switch(param1.getName())
         {
            case "NF_DEBUG_DAMAGE":
               _loc2_ = param1.getBody() as AttackInfoVO;
               this.showAtt(_loc2_);
               break;
            case "NF_DEBUG_MP":
               _loc2_ = param1.getBody() as AttackInfoVO;
               this.showMp(_loc2_);
         }
      }
      
      private function showMp(param1:AttackInfoVO) : void
      {
         var _loc2_:DamageDebugWindow = null;
         if(!this.wins[param1.attUserVo.entitieId])
         {
            _loc2_ = new DamageDebugWindow(GameData.stage);
            _loc2_.hasMinimizeButton = true;
            _loc2_.title = param1.attUserVo.name;
            this.wins[param1.attUserVo.entitieId] = _loc2_;
         }
         if(this.wins[param1.attUserVo.entitieId])
         {
            this.wins[param1.attUserVo.entitieId].showMp(param1);
         }
      }
      
      private function showAtt(param1:AttackInfoVO) : void
      {
         var _loc2_:DamageDebugWindow = null;
         if(!this.wins[param1.attUserVo.entitieId])
         {
            _loc2_ = new DamageDebugWindow(GameData.stage);
            _loc2_.hasMinimizeButton = true;
            _loc2_.title = param1.attUserVo.name;
            this.wins[param1.attUserVo.entitieId] = _loc2_;
         }
         this.wins[param1.attUserVo.entitieId].showAtt(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_DEBUG_DAMAGE","NF_DEBUG_MP"];
      }
      
      public function removeAtt(param1:*) : void
      {
         var _loc2_:DamageDebugWindow = this.wins[param1];
         if(_loc2_)
         {
            _loc2_.parent.removeChild(_loc2_);
            delete this.wins[param1];
         }
      }
   }
}

