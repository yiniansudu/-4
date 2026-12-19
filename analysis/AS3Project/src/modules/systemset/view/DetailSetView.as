package modules.systemset.view
{
   import models.GameData;
   import modules.basic.BasicView;
   import modules.systemset.model.SystemVo;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McSliderBar;
   import org.moon.sun.McTabBar;
   
   public class DetailSetView extends BasicView
   {
      
      private var btnSound:McMoreButton;
      
      private var tabbarSound:McTabBar;
      
      private var effect:McSliderBar;
      
      private var background:McSliderBar;
      
      private var tabQuality:McTabBar;
      
      private var tabNew:McTabBar;
      
      private var reHP:McMoreButton;
      
      private var reMP:McMoreButton;
      
      private var reduceMp:McMoreButton;
      
      private var didan:McMoreButton;
      
      public function DetailSetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "systemset";
         mainPanel = getMovieClip("detailSet");
         tabQuality = this.getMcTabBar(["btn_qua_1","btn_qua_2","btn_qua_3"],mainPanel);
         tabNew = this.getMcTabBar(["btn_new_1","btn_new_0"],mainPanel);
         reHP = createMcMoreButton("reHP");
         reMP = createMcMoreButton("reMP");
         reduceMp = createMcMoreButton("reduceMp");
         didan = createMcMoreButton("didan");
         var _loc1_:SystemVo = GameData.systemData.readSo();
         tabQuality.tabbarIndex = _loc1_.gameQuality - 1;
         tabNew.tabbarIndex = 1 - _loc1_.hasNew;
         reHP.setCurrentFame(1 - _loc1_.reHP);
         reMP.setCurrentFame(1 - _loc1_.reMP);
         reduceMp.setCurrentFame(1 - _loc1_.reduceMp);
         didan.setCurrentFame(1 - _loc1_.didan);
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:McTabBar = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         if(this.parent)
         {
            _loc2_ = param1.currentTarget as McTabBar;
            _loc3_ = _loc2_.tabbarIndex + 1;
            _loc4_ = "";
            if(_loc2_ == tabQuality)
            {
               _loc4_ = "setQuality";
            }
            else if(_loc2_ == tabNew)
            {
               _loc4_ = "setNew";
               _loc3_ = 1 - _loc2_.tabbarIndex;
            }
            this.newDispatchEvent("change",{
               "type":_loc4_,
               "value":_loc3_
            });
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         var _loc3_:int = 1 - _loc2_.currentPage;
         _loc2_.setCurrentFame(_loc3_);
         this.newDispatchEvent("change",{
            "type":_loc2_.buttonmc.name,
            "value":_loc3_
         });
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

