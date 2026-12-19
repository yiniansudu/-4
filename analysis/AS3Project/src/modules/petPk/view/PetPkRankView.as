package modules.petPk.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McTabBar;
   
   public class PetPkRankView extends BasicView
   {
      
      private var txt_djj:TextField;
      
      private var mcNumberBar:McNumberBar;
      
      private var numPagebar:McTabBar;
      
      private var onePageNum:int = 10;
      
      private var rankItems:Vector.<RankItem> = new Vector.<RankItem>();
      
      private var datas:Array;
      
      public function PetPkRankView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "petPk";
         mainPanel = getMovieClip("rank_panel");
         txt_djj = CreateComponent.createInputTextField(663,114,36,25.1,"center",18,0,false);
         mainPanel.addChild(txt_djj);
         mcNumberBar = getMcNumberBar();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new RankItem(getMovieClip("level_mc"));
            _loc1_.x = 258;
            _loc1_.y = 180 + 34.4 * _loc2_;
            mainPanel.addChild(_loc1_);
            rankItems.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function getMcNumberBar() : McNumberBar
      {
         var _loc3_:McNumberBar = new McNumberBar();
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = mainPanel.btn_1;
         var _loc1_:McButton = new McButton();
         _loc1_.buttonmc = mainPanel.btn_2;
         _loc3_.addMcItem(_loc2_,"remove");
         _loc3_.addMcItem(_loc1_,"add");
         _loc3_.addTextItem(txt_djj);
         _loc3_.maxValue = 3;
         _loc3_.totalPage = 999;
         txt_djj.text = "1";
         return _loc3_;
      }
      
      public function showView(param1:Object) : void
      {
         this.datas = param1.rankInfo;
         txt_djj.text = "" + param1.arenaNum;
         mcNumberBar.currentPage = param1.arenaNum;
         createNumPageBar();
      }
      
      private function createNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc1_:int = Math.ceil(datas.length / onePageNum);
         numPagebar = getNumMcTabBar(590,526,_loc1_);
         numPagebar.tabbarIndex = 0;
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:RankItem = null;
         removeRankItems();
         var _loc6_:Array = [];
         var _loc4_:int = numPagebar.tabbarIndex;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = _loc5_ + _loc4_ * onePageNum;
            if(_loc2_ < datas.length)
            {
               _loc6_.push(datas[_loc2_]);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = rankItems[_loc5_];
            _loc3_.addData(_loc6_[_loc5_]);
            _loc5_++;
         }
      }
      
      private function removeRankItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         _loc2_ = 0;
         while(_loc2_ < rankItems.length)
         {
            _loc1_ = rankItems[_loc2_];
            _loc1_.removeData();
            _loc2_++;
         }
      }
      
      public function get number() : int
      {
         return mcNumberBar.currentPage;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         _loc2_ = 0;
         while(_loc2_ < rankItems.length)
         {
            _loc1_ = rankItems[_loc2_];
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         rankItems.length = 0;
         rankItems = null;
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         mcNumberBar.dispose();
         mcNumberBar = null;
         datas = null;
      }
   }
}

import com.game.utils.StringUtils;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.filters.GlowFilter;
import flash.text.TextField;
import models.vo.PetConfigVO;
import modules.basic.BasicView;
import modules.pet.model.PetModelManager;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import org.moon.TipsManager;

class RankItem extends BasicView
{
   
   private var txt_pm:TextField;
   
   private var txt_nc:TextField;
   
   private var txt_petName:TextField;
   
   private var txt_zg:TextField;
   
   private var txt_zdl:TextField;
   
   private var txt_gx:TextField;
   
   private var rank:int;
   
   private var levelMc:MovieClip;
   
   private var data:Object;
   
   public function RankItem(param1:MovieClip)
   {
      super();
      this.levelMc = param1;
      this.addChild(param1);
      param1.visible = false;
      param1.stop();
      param1.x = 5;
      param1.y = 2;
      createText();
   }
   
   private function createText() : void
   {
      txt_pm = CreateComponent.createTextField(4,7,47,22.75,"center",16,0,false);
      this.addChild(txt_pm);
      txt_nc = CreateComponent.createTextField(55,7,114,22.75,"center",16,0,false);
      this.addChild(txt_nc);
      txt_petName = CreateComponent.createTextField(179,7,262,22.75,"center",16,0,false);
      this.addChild(txt_petName);
      txt_zg = CreateComponent.createTextField(442,7,66,22.75,"center",16,0,false);
      this.addChild(txt_zg);
      txt_zdl = CreateComponent.createTextField(510,7,70,22.75,"center",16,0,false);
      this.addChild(txt_zdl);
      txt_gx = CreateComponent.createTextField(587,7,64,22.75,"center",16,0,false);
      this.addChild(txt_gx);
      txt_nc.mouseEnabled = true;
      txt_nc.addEventListener("click",onCopy);
   }
   
   private function onCopy(param1:MouseEvent) : void
   {
      Unify.copyString("uid:" + data.uid);
   }
   
   public function addData(param1:Object) : void
   {
      this.data = param1;
      rank = param1.rank;
      var _loc2_:int = int(param1.chardId);
      txt_pm.htmlText = changeColor(param1.rank);
      txt_nc.htmlText = changeColor(Unify.getSimpleString(param1.name,6));
      txt_petName.htmlText = changeColor(getPetName(param1.petList));
      txt_zg.htmlText = changeColor(param1.exploitPoint + param1.atkPoint);
      txt_zdl.htmlText = changeColor(param1.atkPoint);
      txt_gx.htmlText = changeColor(param1.exploitPoint);
      if(rank <= 3)
      {
         isGlowFilter(txt_pm,true);
         isGlowFilter(txt_nc,true);
         isGlowFilter(txt_petName,true);
         isGlowFilter(txt_zg,true);
         isGlowFilter(txt_zdl,true);
         isGlowFilter(txt_gx,true);
         txt_pm.text = "";
         levelMc.visible = true;
         levelMc.gotoAndStop(rank);
      }
      else
      {
         isGlowFilter(txt_pm,false);
         isGlowFilter(txt_nc,false);
         isGlowFilter(txt_petName,false);
         isGlowFilter(txt_zg,false);
         isGlowFilter(txt_zdl,false);
         isGlowFilter(txt_gx,false);
         levelMc.visible = false;
      }
   }
   
   private function getPetName(param1:Array) : String
   {
      var _loc8_:int = 0;
      var _loc5_:Object = null;
      var _loc7_:String = null;
      var _loc2_:PetConfigVO = null;
      var _loc4_:String = null;
      var _loc6_:String = null;
      var _loc3_:String = "";
      _loc8_ = 0;
      while(_loc8_ < param1.length)
      {
         _loc5_ = param1[_loc8_];
         _loc7_ = _loc5_.eId;
         _loc2_ = PetModelManager.getIns().getPetConfigById(_loc5_.id);
         _loc4_ = _loc2_.name;
         if(_loc5_.hasOwnProperty("newName"))
         {
            _loc6_ = _loc5_.newName;
            _loc4_ = _loc6_ != "" ? StringUtils.filterChatContent(_loc6_) : _loc4_;
         }
         _loc3_ += _loc4_;
         if(_loc8_ < 2)
         {
            _loc3_ += "/";
         }
         _loc8_++;
      }
      return _loc3_;
   }
   
   private function changeColor(param1:String) : String
   {
      var _loc2_:String = null;
      if(rank == 1)
      {
         _loc2_ = TipsManager.rank1(param1);
      }
      else if(rank == 2)
      {
         _loc2_ = TipsManager.rank2(param1);
      }
      else if(rank == 3)
      {
         _loc2_ = TipsManager.rank3(param1);
      }
      else
      {
         _loc2_ = TipsManager.black(param1);
      }
      return _loc2_;
   }
   
   private function isGlowFilter(param1:TextField, param2:Boolean) : void
   {
      var _loc3_:GlowFilter = null;
      param1.filters = [];
      if(param2)
      {
         _loc3_ = new GlowFilter(0,1,3,3,4);
         param1.filters = [_loc3_];
      }
   }
   
   public function removeData() : void
   {
      txt_pm.text = "";
      txt_nc.text = "";
      txt_petName.text = "";
      txt_zg.text = "";
      txt_zdl.text = "";
      txt_gx.text = "";
   }
}
