package modules.horse.view
{
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class HorsePropertyMediator extends Mediator
   {
      
      private var _viewer:HorsePropertyView;
      
      private var container:Sprite;
      
      public function HorsePropertyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new HorsePropertyView();
         _viewer.newAddEventListener("LEARN_HORSE_SKILL",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var name:String;
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         trace(e.data);
         name = _viewer.consumeData.propNum + "个" + ItemVoManager.getIns().getPropName(_viewer.consumeData.propId);
         warnBar = CreateComponent.createWarnBar("你确定消耗" + name + "立即解锁该技能吗？");
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarnBar:Function;
            return onWarnBar = function():void
            {
               var _loc1_:RequestProxy = new RequestProxy();
               if(_viewer.skillIsAoyi)
               {
                  _loc1_.sendMessage("scene.animalHandler.learnHorseSpecialSkill",learnBacFun,e.data);
               }
               else
               {
                  _loc1_.sendMessage("scene.animalHandler.learnHorseSkill",learnBacFun,e.data);
               }
            };
         })());
      }
      
      private function learnBacFun(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("学习技能成功");
         var _loc3_:int = 2;
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = _loc3_;
         _loc2_.data.entityId = param1.entityId;
         if(param1.hasOwnProperty("skillId"))
         {
            _loc2_.data.skillId = param1.skillId;
         }
         else if(param1.hasOwnProperty("skill"))
         {
            _loc2_.data.skillId = param1.skill.skillId;
         }
         facade.sendNotification("CMD_UPDATE_HORSELIST",_loc2_);
         _viewer.update();
         _loc2_ = null;
         _loc2_ = new UpdateVo();
         _loc2_.type = 2;
         _loc2_.itemId = _viewer.consumeData.propId;
         _loc2_.num = _viewer.consumeData.propNum;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HORSE_PROPERTY","CLOSE_VIEW","CHANGE_HORSE","UPDATE_PROPERTY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "OPEN_HORSE_PROPERTY":
               container.addChild(_viewer);
               _viewer.x = 487;
               _viewer.y = 250;
               break;
            case "CHANGE_HORSE":
               if(_viewer.parent)
               {
                  _viewer.update();
               }
               break;
            case "UPDATE_PROPERTY":
               if(_viewer.parent)
               {
                  _viewer.updateProperty();
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

