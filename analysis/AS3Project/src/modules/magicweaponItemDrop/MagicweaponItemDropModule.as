package modules.magicweaponItemDrop
{
   import flash.text.TextField;
   import models.managers.LevelModelManager;
   import modules.BasicModule;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MagicweaponItemDropModule extends BasicModule
   {
      
      private var vos:Array;
      
      private var items:Array;
      
      private var txtNum:TextField;
      
      public function MagicweaponItemDropModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClip("main_panel");
         super.render();
         txtNum = this.createTextField(313,511,312,22,"center",16,16742400);
         this.createTitleText(120,91,704,"",367,"center",15,16777215);
         this.createTitleText(120,536,704,"",369,"center",15,16769661);
         vos = Unify.vos("MagicweaponItemDrop.xml");
         items = [];
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc1_ = new Item(mainPanel,_loc2_);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.hide(items);
         _loc2_ = 0;
         while(_loc2_ < vos.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.setData(vos[_loc2_]);
            _loc1_.visible = true;
            _loc2_++;
         }
         this.updateNum();
         this.createButtonTime();
      }
      
      public function updateNum() : void
      {
         var _loc2_:Object = LevelModelManager.getIns().getLevelByID(vos[0].dungeonId);
         var _loc1_:int = int(_loc2_.remainNum);
         txtNum.text = Unify.tip(368,_loc1_);
         if(_loc1_ == 0)
         {
            txtNum.text += "  可花费" + _loc2_.ticket + "点券再次挑战";
         }
      }
      
      protected function createButtonTime() : void
      {
         if(Unify.isWeek567)
         {
            CreateComponent.createMcButtonTime(752,34,this,Unify.openTimeBoat);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var index:int;
   
   private var txtName:TextField;
   
   private var titleBg:MovieClip;
   
   private var bossBg:MovieClip;
   
   private var vo:Object;
   
   private var iconLoad:IconLoad;
   
   private var mcBtn:McButton;
   
   public function Item(param1:MovieClip, param2:int)
   {
      super();
      index = param2;
      titleBg = param1["title_" + param2];
      bossBg = param1["bg_" + param2];
      txtName = this.createtTitleTextMultiline(4,6,21,90,"",0,16,16777215,false,0,0);
      titleBg.addChild(txtName);
      iconLoad = new IconLoad();
      bossBg.container.addChild(iconLoad);
      mcBtn = this.createMcButton(bossBg.name,param1);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:int = 0;
      this.vo = param1;
      var _loc2_:String = param1.name;
      txtName.text = "";
      _loc3_ = 0;
      while(_loc3_ < _loc2_.length)
      {
         txtName.text += _loc2_.substr(_loc3_,1) + "\n";
         _loc3_++;
      }
      iconLoad.addCartoon(this.vo.npcId);
   }
   
   override public function set visible(param1:Boolean) : void
   {
      titleBg.visible = param1;
      bossBg.visible = param1;
   }
}
