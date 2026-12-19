package modules.personList
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import models.managers.BattleModelManager;
   import modules.ModuleBasic;
   import modules.basic.IData;
   import modules.personList.view.PersonListView;
   import modules.personList.view.PersonSearchView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabButton;
   import org.moon.utils.Scale9Image;
   
   public class PersonListModule extends ModuleBasic implements IData
   {
      
      private var container:Sprite;
      
      private var btnMc:McTabButton;
      
      private var top:MovieClip;
      
      private var center:Scale9Image;
      
      private var bottom:PersonSearchView;
      
      private var list:PersonListView;
      
      public function PersonListModule()
      {
         super(false);
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         Unify.noShow(this);
         this.moduleName = "material";
         mainContent = getMovieClip("player_panel");
         this.addChild(mainContent);
         container = new Sprite();
         this.addChild(container);
         btnMc = new McTabButton();
         btnMc.buttonmc = MaterialManager.getIns().getMovieClip("task_copy_btn");
         btnMc.buttonmc.x = 164;
         btnMc.buttonmc.y = 7;
         btnMc.isButtonModel = true;
         btnMc.addEvent();
         btnMc.newAddEventListener("event-up",onClick);
         addChild(btnMc.buttonmc);
         top = mainContent.mc_title;
         center = MaterialManager.getIns().getScale9Image("task_copy_center");
         center.x = 6;
         center.y = 35;
         center.height = 300;
         bottom = new PersonSearchView(mainContent.mc_search);
         bottom.view.y = center.y + center.height;
         container.addChild(top);
         container.addChild(center);
         container.addChild(bottom.view);
         list = new PersonListView();
         list.x = 8;
         list.y = 42;
         list.newAddEventListener("change",onChange);
         container.addChild(list);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         this.backFunction(param1.data);
      }
      
      public function update() : void
      {
         isShow();
      }
      
      protected function isShow() : void
      {
         this.visible = false;
         if(BattleModelManager.getIns().levelInfo.id == 1004)
         {
            this.visible = true;
         }
      }
      
      public function setData(param1:Object) : void
      {
         trace(param1);
         list.setData(param1);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(btnMc.currentPage == 1)
         {
            container.visible = false;
         }
         else
         {
            container.visible = true;
         }
      }
      
      public function get btnSearch() : SimpleButton
      {
         return bottom.btnSearch;
      }
      
      public function get btnReturn() : SimpleButton
      {
         return bottom.btnReturn;
      }
      
      override public function get name() : String
      {
         return bottom.name;
      }
      
      override public function destroy() : void
      {
         btnMc.newRemoveEventListener("event-up",onClick);
         super.destroy();
      }
   }
}

