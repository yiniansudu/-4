package viewers.container.uis
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import viewers.container.BattleMap;
   import viewers.entitys.man.RoleDisplay;
   
   public class ManRank extends Sprite
   {
      
      private var datas:Array;
      
      private var _isWait:Boolean;
      
      private var _data:*;
      
      private var source:Object;
      
      private var _starMc:MovieClip;
      
      private var _starTxt:TextField;
      
      private var manConfig:RoleConfigVO;
      
      private var temp:Array;
      
      private var rankVos:Array;
      
      private var map:BattleMap;
      
      public function ManRank(param1:Array, param2:BattleMap)
      {
         super();
         this.map = param2;
         this.rankVos = param1;
         var _loc4_:String = "scene.roleRankHandler.getAllTop1";
         var _loc3_:RequestVO = new RequestVO(_loc4_,null,this.onBack);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onBack(param1:*) : void
      {
         var _loc2_:String = null;
         this.datas = [null,null,null,null,null,null,null,null,null,null,null,null];
         for(var _loc3_:String in param1.data)
         {
            _loc2_ = _loc3_.split("_")[1];
            if(param1.data[_loc3_])
            {
               param1.data[_loc3_]._index = _loc3_;
               this.datas[int(_loc2_)] = param1.data[_loc3_];
            }
         }
         this.datas;
         this.temp = this.datas.concat();
         this.loadNex();
      }
      
      public function load(param1:*) : void
      {
         this.manConfig = ManModelManager.getIns().getManById(param1.charId,"role");
         var _loc2_:Number = Number(param1.uid);
         var _loc4_:String = Unify.getRidById(param1.id);
         Unify.log(_loc4_);
         this._data = param1;
         var _loc3_:RequestVO = new RequestVO("scene.socialHandler.getUserShowFigure",{
            "targetId":_loc2_,
            "rid":_loc4_,
            "charId":param1.charId
         },this.onLoadBack);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onLoadBack(param1:*) : void
      {
         var _loc5_:UserVO = null;
         var _loc13_:ManRankItem = null;
         var _loc8_:int = 0;
         var _loc11_:ObjectVO = null;
         var _loc15_:Object = null;
         var _loc9_:RoleDisplay = null;
         var _loc14_:* = 0;
         var _loc12_:TextField = null;
         var _loc7_:TextFormat = null;
         var _loc3_:String = null;
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         _loc12_ = null;
         _loc7_ = null;
         var _loc16_:String = null;
         var _loc10_:AssetItem = null;
         var _loc4_:Class = null;
         var _loc17_:MovieClip = null;
         if(!map || map.isDeleted)
         {
            return;
         }
         if(param1.code == 200 && param1.hasOwnProperty("info"))
         {
            _loc13_ = new ManRankItem(this._data,param1.info);
            this.addChild(_loc13_);
            _loc8_ = 0;
            while(_loc8_ < this.rankVos.length)
            {
               _loc11_ = this.rankVos[_loc8_];
               if("m" + this.datas.indexOf(this._data) == _loc11_.name)
               {
                  _loc13_.x = _loc11_.x + _loc11_.width / 2;
                  _loc13_.y = _loc11_.y + _loc11_.height;
                  break;
               }
               _loc8_++;
            }
            _loc5_ = new UserVO();
            _loc5_.children = new UserVO();
            _loc5_.children.parent = _loc5_;
            _loc15_ = param1.info.p1 || param1.info.p2;
            _loc5_.buildFromObject(_loc15_);
            _loc5_.children.buildFromObject(_loc15_);
            if(_loc15_.professionType == 2)
            {
               _loc5_.currentChildern = _loc5_.children;
            }
            _loc5_.name = param1.info.name;
            _loc5_.userId = this._data.uid;
            _loc9_ = new RoleDisplay();
            _loc9_.showRoleId(_loc5_.charID,_loc5_);
            _loc13_.addChild(_loc9_.display);
            _loc14_ = 16776960;
            if(_loc5_.userId == UserModelManager.getIns().playerUserVo1.userId)
            {
               _loc14_ = 16777215;
            }
            _loc12_ = new TextField();
            _loc12_.embedFonts = true;
            _loc7_ = new TextFormat(TextManager.fonts[TextManager.fontName],16,_loc14_);
            _loc12_.defaultTextFormat = _loc7_;
            _loc12_.autoSize = "left";
            _loc12_.selectable = false;
            _loc12_.mouseEnabled = false;
            _loc13_.addChild(_loc12_);
            _loc12_.text = Unify.getSimpleString(_loc5_.name);
            _loc12_.x = -_loc12_.textWidth / 2;
            _loc12_.y = -140;
            _loc12_.filters = [new GlowFilter(0,1,2,2,4)];
            _loc12_.cacheAsBitmap = true;
            _loc3_ = this._data.leagueName || "无";
            _loc2_ = ["盟主","副盟主","护法","精英","成员"];
            _loc6_ = [65280,65520,65520,65520,65520];
            if(this._data.leagueName)
            {
               _loc14_ = uint(_loc6_[1]);
            }
            else
            {
               _loc14_ = uint(_loc6_[0]);
            }
            _loc12_ = new TextField();
            _loc12_.embedFonts = true;
            _loc7_ = new TextFormat(TextManager.fonts[TextManager.fontName],12,_loc14_);
            _loc12_.defaultTextFormat = _loc7_;
            _loc12_.autoSize = "left";
            _loc12_.selectable = false;
            _loc12_.mouseEnabled = false;
            _loc13_.addChild(_loc12_);
            _loc12_.text = _loc3_;
            _loc12_.x = -_loc12_.textWidth / 2;
            _loc12_.y = -116;
            _loc12_.filters = [new GlowFilter(0,1,2,2,4)];
            _loc12_.cacheAsBitmap = true;
            _loc16_ = AssetsURL.getMapURL(BattleModelManager.getIns().levelInfo.mapURL + ".swf");
            _loc10_ = AssetManager.getIns().getAsset(_loc16_);
            _loc4_ = _loc10_.loaderInfo.applicationDomain.getDefinition("manshade") as Class;
            if(_loc4_)
            {
               _loc17_ = new _loc4_();
               _loc13_.addChildAt(_loc17_,0);
            }
         }
         loadNex();
      }
      
      private function loadNex() : void
      {
         var _loc1_:Object = this.temp.shift();
         while(!_loc1_ && this.temp.length > 0)
         {
            _loc1_ = this.temp.shift();
            if(_loc1_)
            {
               break;
            }
         }
         if(_loc1_)
         {
            this.load(_loc1_);
         }
      }
   }
}

