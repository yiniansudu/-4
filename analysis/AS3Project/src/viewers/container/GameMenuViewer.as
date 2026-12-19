package viewers.container
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.view.component.Component;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.RecordVO;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import platforms.PlatformModelManager;
   
   public class GameMenuViewer extends Component
   {
      
      private var _bgm:MovieClip;
      
      private var savePanel:MovieClip;
      
      private var activatePanel:MovieClip;
      
      private var year12:MovieClip;
      
      private var cdkeyTxt:TextField;
      
      private var verTxt:TextField;
      
      public var total:int = 8;
      
      public function GameMenuViewer(param1:MovieClip)
      {
         this._bgm = param1;
         this._bgm.module2.visible = false;
         savePanel = param1["savePanel"];
         activatePanel = param1["activatePanel"];
         year12 = param1["year12"];
         savePanel.visible = false;
         activatePanel.visible = false;
         year12.visible = false;
         setActivatePanel();
         super();
         verTxt = CreateComponent.createTextField(5,560,80,30,"left",20);
         verTxt.text = Unify.version;
         _bgm.addChild(verTxt);
         this.addNotice();
         this.addBackground();
         if(PlatformModelManager.air)
         {
            this._bgm.addChild(new ZmOnlineBtnBack());
         }
      }
      
      private function addBackground() : void
      {
         var _loc1_:MovieClip = null;
         var _loc4_:AssetManager = AssetManager.getIns();
         var _loc3_:AssetItem = _loc4_.getAssetByName("gameEnterBg");
         var _loc2_:Bitmap = _loc3_.bitmap;
         Unify.imageGray(this);
         if(_loc2_)
         {
            this._bgm.gameEnterBg.addChild(_loc2_);
         }
         else
         {
            _loc1_ = _loc3_.loaderInfo.loader.content as MovieClip;
            this._bgm.gameEnterBg.addChild(_loc1_);
         }
      }
      
      private function addNotice() : void
      {
         var _loc1_:ResourceVO = ResourceManager.getIns().getResourcesByID(CommonConfig.noticeIcon);
         AssetManager.getIns().loadAsset(AssetsURL.getNoticeUrl(_loc1_.normal),"pic",onComplete);
      }
      
      private function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _loc2_.bitmap.y = 590 - _loc2_.bitmap.height >> 1;
         _loc2_.bitmap.x = 10;
         _bgm.addChildAt(_loc2_.bitmap,1);
      }
      
      private function setActivatePanel() : void
      {
         cdkeyTxt = activatePanel["cdkeyTxt"];
         cdkeyTxt.maxChars = 15;
         cdkeyTxt.restrict = "a-zA-Z0-9";
      }
      
      public function setSavePanel() : void
      {
         var _loc7_:int = 0;
         var _loc4_:TextField = null;
         var _loc5_:RecordVO = null;
         var _loc1_:Number = NaN;
         var _loc6_:UserVO = null;
         var _loc3_:String = null;
         if(!UserModelManager.getIns().getRootPlayInfo())
         {
            Unify.alert(0,"服务器无响应，请刷新游戏重新进入。");
            return;
         }
         var _loc2_:Vector.<MovieClip> = new Vector.<MovieClip>();
         _loc7_ = 1;
         while(_loc7_ <= total)
         {
            _loc4_ = TextManager.createTextMultiline(91,6,140,55,20,16777062,true);
            savePanel["save_" + _loc7_].addChild(_loc4_);
            savePanel["save_" + _loc7_].removeChild(savePanel["save_" + _loc7_]["name_txt"]);
            savePanel["save_" + _loc7_]["name_txt"] = _loc4_;
            savePanel["save_" + _loc7_]["mc_num"].gotoAndStop(_loc7_);
            savePanel["save_" + _loc7_]["name_txt"].text = "";
            savePanel["save_" + _loc7_]["time_txt"].text = "";
            savePanel["save_" + _loc7_]["newPlayer"].visible = true;
            savePanel["save_" + _loc7_]["clear_save_btn"].visible = false;
            _loc2_.push(savePanel["save_" + _loc7_]);
            savePanel["save_" + _loc7_]["mc_num"].mouseEnabled = false;
            savePanel["save_" + _loc7_]["name_txt"].mouseEnabled = false;
            savePanel["save_" + _loc7_]["time_txt"].mouseEnabled = false;
            savePanel["save_" + _loc7_]["newPlayer"].mouseEnabled = false;
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < UserModelManager.getIns().getRecord().length)
         {
            _loc5_ = UserModelManager.getIns().getRecord()[_loc7_];
            if(_loc5_.active != 0)
            {
               _loc1_ = _loc5_.logoutTime;
               _loc6_ = _loc5_.p1;
               _loc3_ = " " + Unify.getLevelFormat(_loc6_.level);
               _loc2_[_loc7_]["name_txt"].text = _loc6_.kindName + _loc3_ + "\n";
               if(_loc5_.p2 != null)
               {
                  _loc6_ = _loc5_.p2;
                  _loc3_ = " " + Unify.getLevelFormat(_loc6_.level);
                  _loc2_[_loc7_]["name_txt"].text += _loc6_.kindName + _loc3_;
               }
               _loc2_[_loc7_]["time_txt"].text = DateModelManager.getIns().getFullDatetime(_loc1_ * 1000);
               _loc2_[_loc7_]["clear_save_btn"].visible = true;
               _loc2_[_loc7_]["newPlayer"].visible = false;
            }
            if(_loc5_.active == 3)
            {
               _loc2_[_loc7_]["mc_num"].mouseEnabled = true;
               _loc2_[_loc7_]["mc_num"].gotoAndStop(total - 1 + _loc5_.active);
               if(_loc5_.active == 3)
               {
                  _loc2_[_loc7_]["clear_save_btn"].visible = false;
               }
            }
            _loc7_++;
         }
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         this.addChild(_bgm);
      }
      
      public function getButton1(param1:String) : SimpleButton
      {
         return _bgm.module1[param1] as SimpleButton;
      }
      
      public function getButton2(param1:String) : SimpleButton
      {
         return _bgm.module2[param1] as SimpleButton;
      }
      
      public function getModule1() : MovieClip
      {
         return _bgm.module1;
      }
      
      public function getYear12() : MovieClip
      {
         return _bgm.year12;
      }
      
      public function showButton(param1:int) : void
      {
         this._bgm.module2.visible = false;
         _bgm["module" + param1].visible = true;
      }
      
      public function getSavePanel() : MovieClip
      {
         return savePanel;
      }
      
      public function openSavePanel() : void
      {
         if(UserModelManager.getIns().getRootPlayInfo())
         {
            savePanel.visible = true;
         }
      }
      
      public function closeSavePanel() : void
      {
         savePanel.visible = false;
      }
      
      public function getActivatePanel() : MovieClip
      {
         return activatePanel;
      }
      
      public function openActivatePanel() : void
      {
         activatePanel.cdkeyTxt.text = "";
         activatePanel.visible = true;
      }
      
      public function closeActivatePanel() : void
      {
         activatePanel.visible = false;
      }
      
      public function get cdkey() : String
      {
         return cdkeyTxt.text;
      }
   }
}

