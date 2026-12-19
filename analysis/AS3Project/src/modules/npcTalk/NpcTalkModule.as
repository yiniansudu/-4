package modules.npcTalk
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.LevelModelManager;
   import models.managers.ManModelManager;
   import models.vo.NpcConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.npcTalk.utils.NpcTalkConst;
   import modules.task.model.TaskModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropList;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class NpcTalkModule extends ModuleBasic
   {
      
      private var _npcId:int;
      
      private var _npcVo:NpcConfigVO;
      
      private var txt:TextField;
      
      private var mcBtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var icon:Bitmap;
      
      private var url:String;
      
      private var propMessage:PropMessage;
      
      public function NpcTalkModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "npcTalk";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         txt = CreateComponent.createTextMultiline(365,220,340,120,"center",16);
         mainContent.addChild(txt);
      }
      
      private function setButton() : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = 355;
         var _loc13_:int = 402;
         var _loc15_:int = 577;
         var _loc14_:int = 752;
         var _loc10_:MovieClip = getMovieClip("btn_bg");
         var _loc9_:MovieClip = getMovieClip("btn_bg");
         var _loc8_:MovieClip = getMovieClip("btn_bg");
         var _loc7_:MovieClip = getMovieClip("btn_bg");
         var _loc1_:MovieClip = getMovieClip("label");
         var _loc2_:MovieClip = getMovieClip("label");
         var _loc3_:MovieClip = getMovieClip("label");
         var _loc12_:MovieClip = getMovieClip("label");
         _loc8_.visible = false;
         _loc7_.visible = false;
         if(_npcId >= 2030 && _npcId <= 2050)
         {
            _loc5_ = _npcVo.labelName.split(";");
            if(_loc5_.length == 1)
            {
               _loc1_.gotoAndStop(_loc5_[0]);
               _loc9_.visible = false;
            }
            else if(_loc5_.length == 2)
            {
               _loc1_.gotoAndStop(_loc5_[0]);
               _loc2_.gotoAndStop(_loc5_[1]);
            }
            else if(_loc5_.length == 3)
            {
               _loc1_.gotoAndStop(_loc5_[0]);
               _loc2_.gotoAndStop(_loc5_[1]);
               _loc3_.gotoAndStop(_loc5_[2]);
            }
         }
         else if(_npcId == 2051)
         {
            _loc1_.gotoAndStop("un_red_my");
            _loc2_.gotoAndStop("un_red_total");
         }
         else if(_npcId == 2081)
         {
            _loc1_.gotoAndStop("n_2081");
            _loc9_.visible = false;
         }
         else if(_npcId == 2085)
         {
            _loc1_.gotoAndStop("n_2085");
            _loc9_.visible = false;
         }
         else if(_npcId == 2101)
         {
            _loc1_.gotoAndStop("n_2101");
            _loc2_.gotoAndStop("n_2101_2");
            _loc3_.gotoAndStop("n_2101_3");
            _loc12_.gotoAndStop("n_2101_4");
            this.openBtn2(_loc9_);
            this.openBtn3(_loc8_);
            this.openBtn4(_loc7_);
         }
         else if(_npcId == 2083)
         {
            _loc1_.gotoAndStop("n_2083");
            _loc9_.visible = false;
         }
         else if(isCopyShop(_npcId))
         {
            _loc1_.gotoAndStop("n_2052");
            _loc9_.visible = false;
         }
         else
         {
            if(_npcId == 2086)
            {
               _loc10_.visible = false;
               _loc9_.visible = false;
               return;
            }
            _loc1_.gotoAndStop("n_" + _npcId + "_1");
            _loc2_.gotoAndStop("n_" + _npcId + "_2");
         }
         _loc10_.addChild(_loc1_);
         _loc9_.addChild(_loc2_);
         _loc8_.addChild(_loc3_);
         _loc7_.addChild(_loc12_);
         _loc10_.x = _loc13_;
         _loc10_.y = _loc4_;
         _loc9_.x = _loc15_;
         _loc9_.y = _loc4_;
         _loc8_.x = _loc14_;
         _loc8_.y = _loc4_;
         mainContent.addChild(_loc10_);
         mainContent.addChild(_loc9_);
         mainContent.addChild(_loc8_);
         mainContent.addChild(_loc7_);
         addMcBtn(_loc10_,"1");
         addMcBtn(_loc9_,"2");
         addMcBtn(_loc8_,"3");
         addMcBtn(_loc7_,"4");
         var _loc6_:int = int(_npcVo.itemIds.length);
         if(_loc6_ == 3 || _loc8_.visible)
         {
            _loc10_.x -= 170;
            _loc9_.x -= 170;
            _loc8_.x -= 170;
            _loc8_.visible = true;
         }
         else
         {
            _loc8_.visible = false;
         }
         if(_npcVo.isShowBtn == 0)
         {
            _loc10_.visible = false;
            _loc9_.visible = false;
            _loc8_.visible = false;
            _loc7_.visible = false;
         }
         var _loc11_:Array = [_loc10_,_loc9_,_loc8_,_loc7_];
         if(_loc7_.visible)
         {
            Unify.displayRank(_loc11_,2,77,9,365,349);
            this.getMc("bg").gotoAndStop(2);
         }
         else
         {
            this.getMc("bg").gotoAndStop(1);
         }
      }
      
      private function openBtn2(param1:MovieClip) : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         param1.visible = false;
         if(Unify.checkRoleLevel(_npcVo.btn2RoleLevel))
         {
            _loc4_ = _npcVo.btn2dungeonId.split(";");
            _loc3_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc2_ = int(_loc4_[_loc5_]);
               _loc3_ += ItemVoManager.getIns().levelIsPassById(_loc2_) ? 1 : 0;
               _loc5_++;
            }
            if(_loc3_ == _loc4_.length)
            {
               param1.visible = true;
            }
         }
      }
      
      private function openBtn3(param1:MovieClip) : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         param1.visible = false;
         if(Unify.checkRoleLevel(_npcVo.btn3RoleLevel))
         {
            _loc4_ = _npcVo.btn3dungeonId.split(";");
            _loc3_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc2_ = int(_loc4_[_loc5_]);
               _loc3_ += LevelModelManager.getIns().getCopyHistoryById(_loc2_) ? 1 : 0;
               _loc5_++;
            }
            if(_loc3_ == _loc4_.length)
            {
               param1.visible = true;
            }
         }
      }
      
      private function openBtn4(param1:MovieClip) : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         param1.visible = false;
         if(Unify.checkRoleLevel(_npcVo.btn4RoleLevel))
         {
            _loc4_ = _npcVo.btn4dungeonId.split(";");
            _loc3_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc2_ = int(_loc4_[_loc5_]);
               _loc3_ += LevelModelManager.getIns().getCopyHistoryById(_loc2_) ? 1 : 0;
               _loc5_++;
            }
            if(_loc3_ == _loc4_.length)
            {
               param1.visible = true;
            }
         }
      }
      
      private function isCopyShop(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < NpcTalkConst.NPC_SHOPS.length)
         {
            if(param1 == NpcTalkConst.NPC_SHOPS[_loc2_])
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function addMcBtn(param1:MovieClip, param2:String = "") : void
      {
         var _loc3_:McButton = new McButton();
         _loc3_.buttonmc = param1;
         _loc3_.name = param2;
         _loc3_.addEvent();
         _loc3_.isButtonModel = true;
         _loc3_.newAddEventListener("event-down",onClick);
         mcBtns.push(_loc3_);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         trace(_loc2_.name);
         this.backFunction(_loc2_.name);
      }
      
      private function startLoadIcon() : void
      {
         removeIcon();
         if(PropList.dataNpc[url] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            icon.x = 250 - icon.width >> 1;
            icon.y = 250 - icon.height >> 1;
            mainContent.container.addChild(icon);
            AssetManager.getIns().loadAsset(AssetsURL.getNpcUrl(url),"pic",onComplete);
         }
         else
         {
            addIcon();
         }
      }
      
      private function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         PropList.dataNpc[url] = _loc2_.bitmap;
         addIcon();
      }
      
      private function removeIcon() : void
      {
         if(icon)
         {
            if(mainContent.container.contains(icon))
            {
               mainContent.container.removeChild(icon);
            }
            icon = null;
         }
      }
      
      private function addIcon() : void
      {
         removeIcon();
         icon = PropList.getCloneNpc(url);
         if(mainContent.container && icon)
         {
            mainContent.container.addChild(icon);
         }
      }
      
      private function checkItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemVo = null;
         var _loc2_:int = int(npcVo.itemIds.length);
         if(_loc2_ > 0)
         {
            propMessage = createPropBodyMessage(578,278,_loc2_,2,5);
            mainContent.addChild(propMessage);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc1_ = new ItemVo();
               _loc1_.id = npcVo.itemIds[_loc3_];
               propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_);
               _loc3_++;
            }
            addPropBodyEvent(propMessage);
         }
         if(_loc2_ == 3)
         {
            propMessage.y -= 60;
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         npcId = param1.paramData;
      }
      
      public function set npcId(param1:int) : void
      {
         _npcId = param1;
         _npcVo = ManModelManager.getIns().getNPCById(_npcId);
         url = _npcVo.iconId;
         var _loc2_:String = npcVo.describe;
         txt.htmlText = _loc2_;
         setButton();
         startLoadIcon();
         checkItem();
         if(npcVo.id == 2085)
         {
            if(!TaskModelManager.getIns().getTaskHasPass1(npcVo.taskId))
            {
               txt.htmlText = npcVo.describe2;
            }
         }
      }
      
      public function get npcVo() : NpcConfigVO
      {
         return _npcVo;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McButton = null;
         super.destroy();
         _loc2_ = 0;
         while(_loc2_ < mcBtns.length)
         {
            _loc1_ = mcBtns[_loc2_];
            _loc1_.name = name;
            _loc1_.removeEvent();
            _loc1_.isButtonModel = false;
            _loc1_.newRemoveEventListener("event-down",onClick);
            _loc1_ = null;
            _loc2_++;
         }
         mcBtns.length = 0;
         mcBtns = null;
      }
   }
}

