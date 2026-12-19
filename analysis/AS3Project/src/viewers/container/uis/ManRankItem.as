package viewers.container.uis
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import modules.utils.MenuManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class ManRankItem extends Sprite
   {
      
      private var _data:Object;
      
      private var _starTxt:TextField;
      
      private var manInfo:Object;
      
      private var clickSp:Sprite;
      
      private var _containerStar:Sprite;
      
      public function ManRankItem(param1:Object, param2:Object)
      {
         super();
         this.manInfo = param2;
         this._data = param1;
         this.onCreate(this);
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      private function onCreate(param1:Sprite) : void
      {
         var _loc7_:Sprite = null;
         var _loc5_:MovieClip = null;
         var _loc4_:Number = NaN;
         var _loc8_:String = AssetsURL.getMapURL(BattleModelManager.getIns().levelInfo.mapURL + ".swf");
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(_loc8_);
         var _loc6_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition("mc_heart") as Class;
         if(_loc6_)
         {
            _loc7_ = new Sprite();
            param1.addChild(_loc7_);
            _loc7_.y -= 170;
            this._containerStar = _loc7_;
            _loc5_ = new _loc6_();
            _loc5_.useHandCursor = true;
            _loc5_.x = _loc5_.width / 2;
            _loc5_.y += _loc5_.height / 2;
            _loc7_.addChild(_loc5_);
            _loc4_ = 0;
            if(this.manInfo && this.manInfo.hasOwnProperty("criticism"))
            {
               _loc4_ = Number(this.manInfo.criticism.top1Like);
            }
            if(isNaN(_loc4_) || _loc4_ < 0)
            {
               _loc4_ = 0;
            }
            this._starTxt = this.creatLikeTxt(16755603,TextManager.fonts[TextManager.fontName],_loc5_.width,0,_loc4_ + "");
            this._starTxt.y += this._starTxt.height / 2;
            _loc7_.addChild(this._starTxt);
            _loc7_.addEventListener("mouseOver",onMouseOver);
            _loc7_.addEventListener("click",onClickLike);
            _loc7_.graphics.beginFill(16711680,0);
            _loc7_.graphics.drawRect(0,0,_loc7_.width,40);
            _loc7_.graphics.endFill();
            _loc7_.x = -_loc7_.width / 2;
         }
         var _loc3_:Sprite = new Sprite();
         this.addChild(_loc3_);
         _loc3_.x -= 50;
         _loc3_.y -= 100;
         _loc3_.addEventListener("click",this.onClick);
         _loc3_.graphics.beginFill(0,0);
         _loc3_.graphics.drawRect(0,0,100,120);
         _loc3_.graphics.endFill();
         this.clickSp = _loc3_;
      }
      
      protected function onClickLike(param1:MouseEvent) : void
      {
         this.like(null);
      }
      
      private function creatLikeTxt(param1:uint, param2:String, param3:int, param4:int = -120, param5:String = null) : TextField
      {
         var _loc6_:TextField = new TextField();
         _loc6_.embedFonts = true;
         var _loc7_:TextFormat = new TextFormat(param2,16,param1);
         _loc6_.defaultTextFormat = _loc7_;
         _loc6_.autoSize = "left";
         _loc6_.selectable = false;
         _loc6_.mouseEnabled = false;
         _loc6_.text = param5;
         _loc6_.x = param3;
         _loc6_.y = param4;
         _loc6_.filters = [new GlowFilter(0,1,2,2,4)];
         _loc6_.cacheAsBitmap = true;
         _loc6_.y = -_loc6_.height / 2;
         return _loc6_;
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(186);
         _loc2_ = _loc2_.replace("num",CommonConfig.loveGiftFreeNum - RecordNewManager.getIns().criticiseTop1);
         _loc2_ = TipsManager.white(_loc2_);
         TipsManager.getIns().showSimple(_loc2_,param1.currentTarget as DisplayObject);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(this._data.uid != UserModelManager.getIns().getCurretPlayerInfo().userId)
         {
            this.createMenu();
         }
      }
      
      private function like(param1:Object) : void
      {
         param1 = this._data;
         var _loc4_:Boolean = CommonConfig.loveGiftFreeNum - RecordNewManager.getIns().criticiseTop1 <= 0;
         if(_loc4_)
         {
            CreateComponent.createAutoWarnBar("今日次数已用完");
            return;
         }
         var _loc2_:Number = Number(param1.uid);
         var _loc5_:String = param1._index;
         var _loc3_:RequestVO = new RequestVO("scene.roleRankHandler.criticiseTop1Like",{"uid":_loc2_},this.onLikeBack);
         _loc3_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onLikeBack(param1:*) : void
      {
         var _loc2_:Number = NaN;
         SimpleTextLog.getIns().log("onLikeBack------",JSON.stringify(param1));
         if(param1 && param1.code == 200)
         {
            RecordNewManager.getIns().criticiseTop1Add();
            Unify.sendNotification("CMD_GET_REWARD",param1);
            _loc2_ = 0;
            if(this.manInfo && this.manInfo.hasOwnProperty("criticism"))
            {
               _loc2_ = Number(this.manInfo.criticism.top1Like);
            }
            if(isNaN(_loc2_) || _loc2_ < 0)
            {
               _loc2_ = 0;
            }
            _loc2_++;
            this._starTxt.text = _loc2_ + "";
         }
      }
      
      protected function createMenu() : void
      {
         var uid:*;
         var rid:*;
         var index:int;
         var self:*;
         MenuManager.getIns().lookPersonMenu(clickSp,["个人资料","给TA点赞"]);
         uid = this._data.uid;
         rid = Unify.getRidById(this._data.id);
         index = int(this._data.id.split("_p")[1]);
         self = this;
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               if(param1 == 0)
               {
                  Unify.sendNotification("CMD_CREATE_PERSON",{
                     "uid":uid,
                     "rid":rid,
                     "index":index
                  });
               }
               else if(param1 == 1)
               {
                  self.like({
                     "uid":uid,
                     "rid":rid
                  });
               }
            };
         })();
         TipsManager.getIns().removeTips();
         TipsManager.getIns().removeTips();
      }
   }
}

