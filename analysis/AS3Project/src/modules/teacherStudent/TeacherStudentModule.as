package modules.teacherStudent
{
   import flash.display.SimpleButton;
   import modules.ModuleBasic;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TeacherStudentModule extends ModuleBasic
   {
      
      private var tabbar:McTabBar;
      
      private var myStudentBoo:Boolean;
      
      public function TeacherStudentModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3"],mainContent);
         tabbar.tabbarIndex = 0;
         createTextField(530,68,200,25,"left",16,16777215,true,0,"如果对方上线没有显示在线,请重新开师徒系统");
      }
      
      public function setMyStudentBoo(param1:Boolean) : void
      {
         myStudentBoo = param1;
         setMyStudentBtn();
      }
      
      public function setMyStudentBtn() : void
      {
         var _loc1_:McButton = tabbar.getMcButtonByIndex(1);
         _loc1_.buttonIsEnabled(myStudentBoo);
      }
      
      override public function initialization() : void
      {
         this.moduleName = "teacherStudent";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            this.backFunction(tabbar.tabbarIndex);
            setMyStudentBtn();
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

