package modules.title.view
{
   import models.vo.module.TitleVo;
   import modules.title.model.TitleModelManager;
   import org.moon.sun.McButton;
   
   public class TitleActiveView extends TitleAllView
   {
      
      private var nextVo:TitleVo;
      
      public function TitleActiveView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "title";
         thisName = "title_active";
         mainPanel = getMovieClip(thisName);
         mainPanel.btn_equip.y = 258;
         mainPanel.btn_unequip.x = mainPanel.btn_equip.x;
         mainPanel.btn_unequip.y = mainPanel.btn_equip.y;
         mainPanel.btn_unequip.visible = false;
      }
      
      override public function update() : void
      {
         mainPanel.visible = true;
         removeBtns();
         if(TitleModelManager.getIns().activeTitleVos.length > 0)
         {
            titleVos = TitleModelManager.getIns().activeTitleVos;
            createNumPageBar(titleVos.length,375,455);
         }
         else
         {
            mainPanel.visible = false;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:Vector.<TitleVo> = this.getCurrentPageTitleVos(titleVos,onePageNum,param1);
         createButtonGroup(_loc2_);
      }
      
      override protected function createButtonGroup(param1:Vector.<TitleVo>) : void
      {
         this.addButtonGroup(param1);
      }
      
      protected function getCurrentPageTitleVos(param1:Vector.<TitleVo>, param2:int, param3:int) : Vector.<TitleVo>
      {
         var i:int;
         var index:int;
         var vos:Vector.<TitleVo> = param1;
         var onePageOne:int = param2;
         var currentPage:int = param3;
         var returnArr:Vector.<TitleVo> = new Vector.<TitleVo>();
         titleVos.sort(function(param1:*, param2:*):int
         {
            return param2.lv - param1.lv;
         });
         i = 0;
         while(i < onePageOne)
         {
            index = i + currentPage * onePageOne;
            if(index < vos.length)
            {
               returnArr.push(vos[index]);
            }
            i = i + 1;
         }
         return returnArr;
      }
      
      override public function showP1P2Icon() : void
      {
         for each(var _loc1_:McButton in btns)
         {
            if(_loc1_.buttonmc.pNumMc)
            {
               _loc1_.buttonmc.pNumMc.gotoAndStop(_loc1_.data.status + 1);
            }
         }
      }
      
      override protected function selectBtn(param1:McButton) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Vector.<TitleVo> = undefined;
         setBtn(param1);
         currentBtn = param1;
         nextVo = TitleModelManager.getIns().getTitleVoById(currentVo.nextTitle);
         if(nextVo)
         {
            createTextGroup(nextVo,5,145,false);
            _loc3_ = TitleModelManager.getIns().allTitleVos;
         }
         changeStatus(currentVo.status);
      }
      
      public function changeStatus(param1:int) : void
      {
         mainPanel.btn_equip.visible = false;
         mainPanel.btn_unequip.visible = false;
         if(param1 > 0)
         {
            mainPanel.btn_unequip.visible = true;
         }
         else
         {
            mainPanel.btn_equip.visible = true;
         }
         if(currentBtn)
         {
            currentBtn.buttonmc.pNumMc.gotoAndStop(param1 + 1);
         }
      }
      
      public function get bodyTitle() : TitleVo
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < titleVos.length)
         {
            if(titleVos[_loc1_].status > 0)
            {
               return titleVos[_loc1_];
            }
            _loc1_++;
         }
         return null;
      }
   }
}

