package modules.personList.view
{
   import flash.display.Sprite;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   
   public class PersonListView extends BasicView implements IData
   {
      
      private var items:Vector.<Item> = new Vector.<Item>();
      
      private var curItem:Item;
      
      private var scrollBar:ScrollBar;
      
      private var container:Sprite;
      
      public function PersonListView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         container = new Sprite();
         container.graphics.drawRect(0,0,172,290);
         container.graphics.beginFill(0,0);
         this.addChild(container);
      }
      
      public function setData(param1:Object) : void
      {
         removeItems();
         addItems(param1);
         createScroll();
      }
      
      private function createScroll() : void
      {
         scrollBar = CreateComponent.createScroll(container,173,0,170,290);
         this.addChild(scrollBar);
      }
      
      private function addItems(param1:Object) : void
      {
         var _loc2_:Item = null;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            _loc2_ = new Item();
            _loc2_.setData(_loc3_);
            _loc2_.y = _loc4_ * (_loc2_.height + 4);
            _loc2_.newAddEventListener("event-click",onClick);
            items.push(_loc2_);
            container.addChild(_loc2_);
            _loc4_++;
         }
      }
      
      private function removeItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
         }
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         if(this.stage)
         {
            curItem = param1.currentTarget as Item;
            _loc2_ = [11,10,9];
            MenuManager.getIns().commonMenu(curItem,MaterialManager.getIns().getClass("menu_button_text"),_loc2_);
            MenuManager.getIns().backFunction = menuBackFunction;
         }
      }
      
      private function menuBackFunction(param1:String) : void
      {
         var _loc2_:int = int(param1);
         this.newDispatchEvent("change",{
            "type":_loc2_,
            "vo":curItem.vo
         });
      }
      
      override public function dispose() : void
      {
         removeItems();
         items = null;
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.SameMapRelationVo;
import models.vo.UserVO;
import models.vo.module.FriendVo;
import modules.basic.BasicView;
import modules.basic.IData;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var txt:TextField;
   
   private var icon:MovieClip;
   
   private var _vo:FriendVo;
   
   private var userVo:UserVO;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "material";
      mainPanel = getMovieClip("player_item");
      this.addChild(mainPanel);
      txt = createTextField(28,2,140,20,"left",14);
      icon = getMc("mc_icon");
      getBtn("mc_btn").addEventListener("click",onClick);
      icon.addEventListener("mouseOver",showTip);
   }
   
   protected function showTip(param1:MouseEvent) : void
   {
      var _loc2_:Array = ["同联盟","同师徒","同联盟与师徒"];
      TipsManager.getIns().showSimple(TipsManager.white(_loc2_[icon.currentFrame - 1]),icon);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"vo":vo});
   }
   
   public function setData(param1:Object) : void
   {
      userVo = param1 as UserVO;
      _vo = new FriendVo();
      _vo.uid = param1.userId;
      _vo.name = param1.name;
      _vo.rid = param1.rid;
      txt.text = Unify.getSimpleString(param1.name,8);
      setRelation();
   }
   
   private function setRelation() : void
   {
      var _loc2_:SameMapRelationVo = UserModelManager.getIns().getCurretPlayerInfo().p1.sameMapRelation;
      var _loc3_:SameMapRelationVo = userVo.sameMapRelation;
      var _loc1_:int = 0;
      if(_loc2_ != null)
      {
         if(_loc2_.leagueId != "NONE")
         {
            if(_loc2_.leagueId == _loc3_.leagueId)
            {
               _loc1_ += 1;
            }
         }
         if(_loc2_.masterId != 0)
         {
            if(_loc2_.masterId == _loc3_.masterId || _loc2_.masterId == _loc3_.uid || _loc2_.uid == _loc3_.masterId)
            {
               _loc1_ += 2;
            }
         }
         icon.gotoAndStop(_loc1_);
      }
   }
   
   public function get vo() : FriendVo
   {
      return _vo;
   }
   
   override public function dispose() : void
   {
      getBtn("mc_btn").removeEventListener("click",onClick);
      txt = null;
      icon = null;
      super.dispose();
   }
}
