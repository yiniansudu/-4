package modules.teacherStudent.view
{
   import flash.display.MovieClip;
   import flash.events.FocusEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.AccountInfoVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TeacherRewardVo;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class SetStudentView extends BasicView implements IData
   {
      
      private var _noteTxt:TextField;
      
      private var _uidTxt:TextField;
      
      private var _sttjtxt:TextField;
      
      public function SetStudentView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "teacherStudent";
         mainPanel = getMovieClip("wyst_panel");
         this.addChild(mainPanel);
         createText();
      }
      
      private function createText() : void
      {
         _noteTxt = CreateComponent.createInputTextField(159,306,419,25,"left",18,10053171,false);
         _uidTxt = createTextField(241,494,280,25,"left",18,10053171,false);
         _sttjtxt = createTextField(155,220,420,25,"left",18,16763904);
         _noteTxt.maxChars = 20;
         this.addChild(_noteTxt);
         _noteTxt.text = "输入收徒宣言【最多20个字】";
         _uidTxt.text = "输入玩家UID";
         _noteTxt.addEventListener("focusIn",onTextIn);
         _noteTxt.addEventListener("focusOut",onTextOut);
      }
      
      protected function onTextIn(param1:FocusEvent) : void
      {
         var _loc2_:TextField = param1.currentTarget as TextField;
         _loc2_.alpha = 1;
         setText(_loc2_,_noteTxt,"输入收徒宣言【最多20个字】","focusIn");
      }
      
      protected function onTextOut(param1:FocusEvent) : void
      {
         var _loc2_:TextField = param1.currentTarget as TextField;
         setText(_loc2_,_noteTxt,"输入收徒宣言【最多20个字】","focusOut");
      }
      
      private function setText(param1:TextField, param2:TextField, param3:String, param4:String) : void
      {
         if(param4 == "focusIn")
         {
            if(param1 == param2)
            {
               if(param1.text == param3)
               {
                  param1.text = "";
               }
            }
         }
         else if(param1 == param2)
         {
            if(param1.text == "")
            {
               param1.text = param3;
            }
         }
      }
      
      public function get note() : String
      {
         return _noteTxt.text;
      }
      
      public function get uid() : String
      {
         return _uidTxt.text;
      }
      
      public function get curMainPanel() : MovieClip
      {
         return getMainPanel();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:AccountInfoVo = param1 as AccountInfoVo;
         if(_loc3_.masterDesc != null)
         {
            _noteTxt.text = _loc3_.masterDesc;
         }
         _uidTxt.text = "" + UserModelManager.getIns().getCurretPlayerInfo().userId;
         var _loc2_:TeacherRewardVo = Unify.getObjByArray(ItemVoManager.getIns().teacherRewardVos,"id",201) as TeacherRewardVo;
         _sttjtxt.text = "等级达到" + _loc2_.level + "级，战力达到" + _loc2_.powerMin;
      }
      
      override public function dispose() : void
      {
         _noteTxt.removeEventListener("focusIn",onTextIn);
         _noteTxt.removeEventListener("focusOut",onTextOut);
         super.dispose();
      }
   }
}

