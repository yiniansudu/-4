package modules.achieve.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.UserModelManager;
   import modules.achieve.model.AchieveModelManager;
   import modules.basic.BasicHelp;
   import modules.jobRank.view.JobRankListView;
   import modules.utils.Unify;
   
   public class AchieveRankView extends JobRankListView
   {
      
      protected var help:BasicHelp;
      
      protected var txtName:TextField;
      
      public function AchieveRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         createItem();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(259);
         txtName = this.createTextField(218,115,341,23,"left",16);
      }
      
      override protected function initialization() : void
      {
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:AchieveRankItem = null;
         datas[type] = {};
         this.moduleName = "achieve";
         this.mainPanel = this.addMovieClip("rankPanel");
         onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new AchieveRankItem(mainPanel,this.moduleName);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,177,184);
         Unify.hide(items);
      }
      
      override protected function showList() : void
      {
         total = datas[type]["total"];
         total = Math.ceil(total / onePageNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(482,492,total);
               mcPageBar.newAddEventListener("change",onPageChange);
               this.addChild(mcPageBar);
            }
         }
         updateNextPage();
      }
      
      public function updateMyInfo(param1:Object) : void
      {
         var _loc7_:MovieClip = mainPanel["head"];
         var _loc2_:Object = param1.achievementPointRank || {
            "rank":-1,
            "score":0
         };
         var _loc3_:String = _loc2_.rank >= 0 ? "排名 " + (int(_loc2_.rank + 1)) : "未上榜";
         var _loc6_:int = Math.max(AchieveModelManager.getIns().point,_loc2_.score);
         var _loc5_:String = "成就点 " + _loc6_;
         txtName.text = Unify.getSimpleString(GameData.playName);
         txtName.appendText("                         " + _loc3_);
         txtName.appendText("                         " + _loc5_);
         var _loc4_:int = Unify.getRoleIndex(UserModelManager.getIns().playerUserVo1.charID) + 1;
         _loc7_.head.gotoAndStop(_loc4_);
      }
   }
}

