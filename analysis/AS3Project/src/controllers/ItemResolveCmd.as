package controllers
{
   import com.game.net.AssetManager;
   import models.managers.ResourceManager;
   import models.proxys.RequestProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ItemResolveCmd extends UICommnd
   {
      
      public static const feather:String = "feather";
      
      protected var view:ItemResolveView;
      
      protected var data:Object;
      
      protected var isLoad:Boolean;
      
      protected var proxy:RequestProxy;
      
      protected var moduleName:String;
      
      public function ItemResolveCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_ITEM_RESOLVE";
         data = param1.getBody();
         if(isLoad == false)
         {
            addLoad();
            moduleName = "itemResolve";
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName(moduleName),"swf",onLoadC,onProgree);
         }
         else
         {
            createView();
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         isLoad = true;
         this.removeChild(load);
         load = null;
         createView();
         proxy = new RequestProxy();
      }
      
      private function createView() : void
      {
         view = new ItemResolveView(moduleName);
         view.newAddEventListener("event-click",onClick);
         view.setData(data);
         this.addChild(view);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.data == "btnStart")
         {
            proxy.sendMessage("scene.itemHandler.resolveItem",callBack,view.param);
         }
         else
         {
            dispose();
         }
      }
      
      private function callBack(param1:Object) : void
      {
         param1 = {
            "items":[{
               "id":param1.item.id,
               "count":param1.count
            }],
            "removeItems":[{
               "id":param1.itemId,
               "num":param1.num
            }]
         };
         proxy.updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM_BAG");
         dispose();
      }
      
      private function dispose() : void
      {
         view.removeFromParent(true);
         view = null;
      }
   }
}

import flash.text.TextField;
import models.vo.module.ItemResolveVo;
import models.vo.players.ItemVo;
import modules.basic.BasicBatchView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;

class ItemResolveView extends BasicBatchView
{
   
   private var txtTitle:TextField;
   
   private var txtNum:TextField;
   
   private var vo:ItemResolveVo;
   
   public function ItemResolveView(param1:String)
   {
      super();
      super.ItemResolveView(param1);
      txtTitle = this.createTextField(317,162,291,25,"center",18,0,false);
      txtNum = this.createTextField(414,325,44,25,"center",18,0,false);
      propMessage = this.createPropBodyMessage(337,218,2,2,152);
   }
   
   override protected function setPropMessage() : void
   {
      var _loc6_:int = 0;
      var _loc2_:PropBody = null;
      var _loc5_:int = Number(data);
      vo = Unify.vo(_loc5_,"ItemResolve.xml");
      var _loc1_:Array = [vo.id,vo.resolveId];
      var _loc4_:Array = [1,vo.num];
      var _loc3_:Number = Unify.getItemNumById(vo.id);
      this.removePropBodyAll(propMessage);
      _loc6_ = 0;
      while(_loc6_ < _loc1_.length)
      {
         _loc2_ = propMessage.propBodys[_loc6_];
         _loc2_.addPropByItemVo(new ItemVo(_loc1_[_loc6_],_loc4_[_loc6_]));
         _loc6_++;
      }
      this.addPropBodyEvent(propMessage);
      totalPage = _loc3_;
      this.setTotalPage(totalPage);
      txtTitle.text = Unify.tip(297,[propMessage.propBodys[0].prop.Name,propMessage.propBodys[1].prop.Name]);
      txtNum.text = String(_loc3_);
   }
   
   override protected function onUpdatePage(param1:MoonEvent) : void
   {
      var _loc5_:int = 0;
      var _loc2_:PropBody = null;
      var _loc3_:int = Number(param1.data);
      var _loc4_:Array = [_loc3_,_loc3_ * vo.num];
      _loc5_ = 0;
      while(_loc5_ < _loc4_.length)
      {
         _loc2_ = propMessage.propBodys[_loc5_];
         _loc2_.addFenShu(_loc4_[_loc5_]);
         _loc5_++;
      }
   }
   
   override public function get param() : Object
   {
      return {
         "itemId":Number(data),
         "num":getTotalPage()
      };
   }
}
