package modules.soul.view
{
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   
   public class SoulBasicView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var currPropBody:PropBody;
      
      protected var currItemVo:ItemVo;
      
      protected var consumeTicket:int = 0;
      
      protected var stoneItemVo:ItemVo;
      
      public function SoulBasicView()
      {
         super();
      }
      
      public function addPropBody(param1:ItemVo) : void
      {
         if(!param1.entityId)
         {
            stoneItemVo = param1;
            this.addSoulBead(param1);
            return;
         }
         if(this is SoulFenJieView)
         {
            if(param1.level > 0)
            {
               this.alert(927,"等级不能大于0");
               return;
            }
         }
         else if(this is SoulChaiJieView)
         {
            if(param1.level == 0)
            {
               this.alert(928,"等级必须大于0");
               return;
            }
         }
         else
         {
            if(this is SoulComposeView)
            {
               return;
            }
            if(this is SoulChangeView)
            {
               return;
            }
         }
         this.initCurrPropBody(param1);
      }
      
      protected function initCurrPropBody(param1:ItemVo) : void
      {
         var _loc3_:* = null;
         currPropBody = propMessage.propBodys[0];
         var _loc2_:String = ItemVoManager.getIns().getPropItemType(param1.id);
         if(this.currItemVo != null && this.currItemVo.entityId != param1.entityId)
         {
            this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",this.currItemVo);
         }
         this.currItemVo = param1;
         this.newDispatchEvent("DELETE_BAG_PROP",{
            "itemVo":_loc3_,
            "id":param1.id,
            "entityId":param1.entityId
         });
         this.removePropBodyAll(propMessage);
         currPropBody.addPropByItemVo(param1);
         currPropBody.icon.visible = false;
         this.update();
         this.addPropBodyEvent(propMessage);
      }
      
      protected function addSoulBead(param1:ItemVo) : void
      {
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            if(_loc2_ == propMessage.propBodys[0])
            {
               this.clear();
            }
         }
      }
      
      public function updateItem(param1:Object) : void
      {
         if(currItemVo)
         {
            currItemVo.buildFromObject(param1);
            currPropBody.prop.itemVo = currItemVo;
            this.update();
         }
      }
      
      public function update() : void
      {
      }
      
      public function playEffect(param1:Object) : void
      {
      }
      
      public function clear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = propMessage.propBodys[0];
         if(_loc1_.prop)
         {
            if(_loc1_.prop.soulVo)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",this.currItemVo);
               this.currItemVo = null;
            }
            _loc2_ = 0;
            while(_loc2_ < propMessage.propBodys.length)
            {
               _loc1_ = propMessage.propBodys[_loc2_];
               _loc1_.icon.visible = true;
               _loc2_++;
            }
         }
         this.removePropBodyAll(propMessage);
         this.update();
      }
      
      public function get entityId() : String
      {
         return this.currItemVo.entityId;
      }
      
      public function get isCanSend() : Boolean
      {
         return propMessage.propBodys[0].prop != null;
      }
      
      public function setFristPropBody() : void
      {
         var _loc1_:PropBody = propMessage.propBodys[0];
         _loc1_.x = 280;
         _loc1_.y = 165;
      }
      
      public function get param() : Object
      {
         var _loc1_:Object = {"entityId":entityId};
         if(currItemVo.data)
         {
            _loc1_["part"] = currItemVo.data.part;
            _loc1_["pNum"] = currItemVo.data.pNum || 1;
         }
         return _loc1_;
      }
      
      public function get ticket() : int
      {
         return consumeTicket;
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         super.removeFromParent(param1);
         this.clear();
      }
   }
}

