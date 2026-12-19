package modules.propExchange
{
   import models.proxys.RequestProxy;
   import models.vo.module.PropExchangeVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class PropExchangeModule extends BasicModule
   {
      
      private var id:Object;
      
      private var num:int;
      
      private var vo:PropExchangeVo;
      
      private var items:Array = [];
      
      public function PropExchangeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel",1);
         super.render();
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Item = null;
         super.setInitData(param1);
         if(param1.paramData is String)
         {
            _loc3_ = Unify.vos("PropExchange.xml");
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               vo = _loc3_[_loc4_];
               if(vo.module == param1.paramData)
               {
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            id = param1.paramData.id;
            num = param1.paramData.num;
            vo = Unify.vo(id,"PropExchange.xml");
         }
         _loc5_ = 1;
         while(_loc5_ <= 3)
         {
            _loc2_ = new Item(this.getMc("item_" + _loc5_));
            _loc2_.newAddEventListener("event-click",onClick);
            _loc2_.setData(vo);
            items.push(_loc2_);
            _loc5_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc5_:Array = param1.data.split("_");
         var _loc4_:String = _loc5_[0];
         var _loc2_:Object = _loc5_[1];
         var _loc3_:RequestProxy = new RequestProxy();
         if(_loc4_ == "propExchange")
         {
            _loc3_.sendNotification("PROP_EXCHANGE",{
               "id":id,
               "total":num
            });
         }
         else
         {
            _loc3_.openModule(_loc4_,_loc2_);
            _loc3_.sendNotification("CLOSE_PROP_EXCHANGE");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.task.model.TaskModelManager;
import modules.utils.IconLoad;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var txtName:TextField;
   
   private var txtButtonName:TextField;
   
   private var way:String;
   
   private var dungeonId:int;
   
   private var open:String;
   
   private var icon:IconLoad;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtTitle = this.createTextField(66,20,60,26,"left",18,0,false);
      txtName = this.createTextField(160,20,115,26,"center",18,0,false);
      txtButtonName = this.createTextField(330,20,72,23,"center",16,16770171,true);
      this.addItem(txtTitle);
      this.addItem(txtName);
      this.addItem(txtButtonName);
      this.addBtnEventByName("btnGo");
      icon = new IconLoad();
      icon.x = 13;
      icon.y = 12;
      this.addItem(icon);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = int(this.mainPanel.name.split("_")[1]);
      txtTitle.text = param1["title_" + _loc2_];
      txtName.text = param1["name_" + _loc2_];
      txtButtonName.text = param1["buttonName_" + _loc2_];
      way = param1["way_" + _loc2_];
      open = param1["open_" + _loc2_];
      dungeonId = param1["dungeonId_" + _loc2_];
      this.mainPanel.visible = way != "-1";
      icon.load(icon.getIconUrlByType("propExchange",param1["icon_" + _loc2_]));
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:String = null;
      var _loc5_:String = null;
      var _loc4_:Array = null;
      var _loc6_:String = null;
      var _loc3_:int = 0;
      if(dungeonId > 0)
      {
         if(!ItemVoManager.getIns().levelIsPassById(dungeonId))
         {
            _loc2_ = ItemVoManager.getIns().getLevelById(dungeonId).name;
            _loc5_ = "通关num后开启";
            this.alert(0,_loc5_.replace("num",_loc2_));
            return;
         }
      }
      if(open != "-1")
      {
         _loc4_ = open.split("_");
         _loc6_ = _loc4_[0];
         _loc3_ = Number(_loc4_[1]);
         if(_loc6_ == "level" && Unify.p1Level < _loc3_)
         {
            _loc5_ = "等级达到num后开启";
            this.alert(0,_loc5_.replace("num",_loc3_));
            return;
         }
         if(_loc6_ == "task" && Unify.taskIsCom(_loc3_) == false)
         {
            _loc5_ = "完成任务num后开启";
            _loc2_ = TaskModelManager.getIns().getTaskConfigVoById(_loc3_).name;
            this.alert(0,_loc5_.replace("num",_loc2_));
            return;
         }
      }
      this.newDispatchEvent("event-click",way);
   }
   
   public function destroy() : void
   {
      this.removeBtnEventByName("btnGo");
   }
}
