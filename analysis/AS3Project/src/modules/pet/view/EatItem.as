package modules.pet.view
{
   import flash.geom.Point;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class EatItem extends BasicView
   {
      
      private var items:Array = [];
      
      private var itemVos:Array = [];
      
      public function EatItem()
      {
         super();
      }
      
      public function setData(param1:int) : void
      {
         var _loc4_:Item = null;
         var _loc3_:Array = [166200001,167300001,167300002,167300003];
         for each(var _loc2_:int in _loc3_)
         {
            _loc4_ = new Item();
            _loc4_.setData(_loc2_);
            _loc4_.newAddEventListener("event-click",onClick);
            this.addChild(_loc4_);
            items.push(_loc4_);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      public function displayRank(param1:Number, param2:Number, param3:Number) : void
      {
         Unify.displayRank(items,items.length,param3,0,param1,param2);
      }
      
      public function update() : void
      {
         for each(var _loc1_:Item in items)
         {
            _loc1_.update();
         }
      }
      
      public function getBtnPos(param1:int) : Point
      {
         var _loc3_:Point = null;
         for each(var _loc2_:Item in items)
         {
            _loc3_ = _loc2_.getBtnPos(param1);
            if(_loc3_)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.geom.Point;
import models.managers.UserModelManager;
import models.proxys.RequestProxy;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;

class Item extends BasicView
{
   
   private var propBody:PropBody;
   
   private var btnMore:SimpleButton;
   
   private var propMessage:PropMessage;
   
   private var cvo:Object;
   
   private var id:Number = 0;
   
   private var num:Number = 0;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "pet";
      this.mainPanel = this.addMovieClip("eatItem");
      btnMore = this.getBtn("btnMore");
      getBtn("btn").addEventListener("click",onClick);
      propMessage = createPropBodyMessage();
      propBody = propMessage.propBodys[0];
   }
   
   public function setData(param1:Number) : void
   {
      this.id = param1;
      this.update();
   }
   
   public function update() : void
   {
      this.removePropBodyAll(propMessage);
      num = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(id);
      propBody.addPropByItemVo(new ItemVo(id,0));
      propBody.addFenShu(String(num));
      this.addPropBodyEvent(propMessage);
      btnMore.addEventListener("click",onClickMore);
   }
   
   public function hideBtnMore() : void
   {
      this.hide("btnMore");
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:RequestProxy = null;
      if(num > 0)
      {
         this.newDispatchEvent("event-click",propBody);
      }
      else
      {
         _loc2_ = new RequestProxy();
         _loc2_.fastBuyItem({
            "itemId":id,
            "backFun":update
         });
      }
   }
   
   protected function onClickMore(param1:MouseEvent) : void
   {
      if(num > 0)
      {
         this.newDispatchEvent("event-click",propBody,"more");
      }
      else
      {
         this.alert(0,"道具不足");
      }
   }
   
   public function getBtnPos(param1:int) : Point
   {
      var _loc2_:* = null;
      if(param1 === propBody.prop.ID)
      {
         return this.localToGlobal(new Point(btnMore.x,btnMore.y));
      }
      return null;
   }
   
   override public function dispose() : void
   {
      getBtn("btn").removeEventListener("click",onClick);
      btnMore.removeEventListener("click",onClickMore);
      super.dispose();
   }
}
