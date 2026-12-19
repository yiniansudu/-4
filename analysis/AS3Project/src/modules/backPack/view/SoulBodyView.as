package modules.backPack.view
{
   import models.managers.ClickRoleHead;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.prop.ItemPart;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   
   public class SoulBodyView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      public function SoulBodyView()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override protected function initialization() : void
      {
         propMessage = this.createPropBodyMessage(358,186,4,2,17.5,26.5);
         this.addText(propMessage);
         this.update();
      }
      
      protected function addText(param1:PropMessage) : void
      {
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc2_:PropBody = null;
         var _loc4_:Array = ["soulArmour","soulWeapon","soulHelmet","soulOrnamen"];
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc6_];
            _loc3_ = ItemPart.getPartName(_loc5_);
            _loc2_ = param1.propBodys[_loc6_];
            _loc2_.data = _loc5_;
            _loc2_.addEquipName(_loc3_);
            _loc6_++;
         }
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc1_:PropBody = null;
         this.removePropBodyAll(propMessage);
         trace(ClickRoleHead.pNum);
         var _loc2_:Array = ClickRoleHead.userVo.equipments.souls;
         var _loc4_:Array = ["soulArmour","soulWeapon","soulHelmet","soulOrnamen"];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc1_ = propMessage.propBodys[_loc5_];
            _loc1_.icon.visible = true;
            if(_loc3_)
            {
               _loc3_.data = {
                  "pNum":ClickRoleHead.pNum,
                  "part":_loc4_[_loc5_]
               };
               _loc1_.addPropByItemVo(_loc3_);
               _loc1_.icon.visible = false;
            }
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            _loc3_ = {
               "part":_loc2_.prop.soulVo.part,
               "itemId":_loc2_.prop.ID
            };
            this.newDispatchEvent("event-click",_loc3_);
         }
      }
   }
}

