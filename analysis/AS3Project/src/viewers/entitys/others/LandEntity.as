package viewers.entitys.others
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.ResourceManager;
   import models.vo.LandDataVO;
   import models.vo.RequestVO;
   import models.vo.ResourceVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.ApplicationFacade;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MenuManager;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.basic.BasicLabel;
   import org.moon.event.MoonEvent;
   import org.moon.utils.Scale9Image;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   import viewers.container.YaoYuanBattleMap;
   import viewers.entitys.man.NpcEntity;
   
   public class LandEntity extends NpcEntity
   {
      
      private var _seedNormalUrl:String;
      
      private var _seedMc:MovieClip;
      
      private var landDateVo:LandDataVO;
      
      private var _cdMc:MovieClip;
      
      private var warnBar:WarnBar;
      
      private var _oldLand:LandDataVO;
      
      private var _des:MovieClip;
      
      private var warnBar2:WarnBar;
      
      private var lock_des:*;
      
      private var warnBarUnlock:WarnBar;
      
      private var btn_lock_icon:MovieClip;
      
      public function LandEntity()
      {
         super();
      }
      
      override protected function checkAssetLoaded() : Boolean
      {
         var _loc1_:AssetItem = AssetManager.getIns().getAsset(_normalUrl);
         if(_loc1_)
         {
            super.onNormalLoadComplete(_loc1_);
            AssetManager.getIns().addBattle(_loc1_);
            return true;
         }
         return false;
      }
      
      override public function draw() : void
      {
         super.draw();
         _display.mouseEnabled = _display.mouseChildren = false;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.type == "mouseOver")
         {
            if(param1.target && param1.target.name == "btn_lock_icon")
            {
               onLockIconMouseOver(param1);
            }
            else
            {
               showDes();
            }
         }
         else if(param1.type == "mouseOut")
         {
            if(param1.target && param1.target.name == "btn_lock_icon")
            {
               onLockIconMouseOut(param1);
            }
            else
            {
               removeDes();
            }
         }
         else if(param1.type == "click")
         {
            if(param1.target && param1.target.name == "btn_lock_icon")
            {
               onLockIconClick(param1);
            }
            else
            {
               removeDes();
               Enter();
            }
         }
      }
      
      public function setLandData(param1:LandDataVO) : void
      {
         if(this.landDateVo)
         {
            _oldLand = this.landDateVo;
         }
         this.landDateVo = param1;
         if(_seedMc)
         {
            if(_seedMc.parent && _seedMc.parent.contains(_seedMc))
            {
               _seedMc.parent.removeChild(_seedMc);
            }
         }
         _seedMc = null;
         removeDes();
         checkOpen();
         checkSeed();
         checkCD();
         checkOld();
         showLock();
      }
      
      private function showLock() : void
      {
         if(btn_lock_icon)
         {
            if(btn_lock_icon.parent && btn_lock_icon.parent.contains(btn_lock_icon))
            {
               btn_lock_icon.parent.removeChild(btn_lock_icon);
            }
            btn_lock_icon = null;
         }
         if(!this.landDateVo.lockSeedIds || this.landDateVo.lockSeedIds.length < 1)
         {
            return;
         }
         var _loc1_:Class = AssetManager.getIns().getClass("yaoyuanui","btn_lock_icon");
         btn_lock_icon = new _loc1_();
         btn_lock_icon.name = "btn_lock_icon";
         btn_lock_icon.y = -20;
         btn_lock_icon.x = 70;
         this.display.addChild(btn_lock_icon);
      }
      
      protected function onLockIconMouseOver(param1:MouseEvent) : void
      {
         var _loc8_:int = 0;
         var _loc5_:PropVo = null;
         var _loc4_:String = "该土地只可种植:\n";
         var _loc6_:Array = this.landDateVo.lockSeedIds || [];
         var _loc2_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc5_ = ItemVoManager.getIns().getPropVoById(_loc6_[_loc8_]);
            _loc2_++;
            _loc4_ += _loc5_.name + "\n";
            _loc8_++;
         }
         this.lock_des = TipsManager.getIns().getshowSimple(TipsManager.white(_loc4_));
         var _loc3_:Point = param1.target.localToGlobal(new Point(0));
         this.display.parent.addChild(this.lock_des);
         trace(this.lock_des.width,this.lock_des.height);
         if(_loc3_.x + 20 + this.lock_des.width > 940)
         {
            _loc3_.x -= 20 + this.lock_des.width;
         }
         else
         {
            _loc3_.x += 20;
         }
         if(_loc3_.y + 60 + this.lock_des.height > 590)
         {
            _loc3_.y = 590 - this.lock_des.height - 60;
         }
         var _loc7_:Point = this.display.parent.globalToLocal(_loc3_);
         this.lock_des.x = _loc7_.x;
         this.lock_des.y = _loc7_.y;
      }
      
      private function onLockIconClick(param1:MouseEvent) : void
      {
         if(UnionModelManager.getIns().unionPower)
         {
            warnBarUnlock = CreateComponent.createWarnBar("确定解除该土地的限制种植功能？");
            warnBarUnlock.newAddEventListener("sure",onWarnBarUnlock);
         }
      }
      
      protected function onLockIconMouseOut(param1:MouseEvent) : void
      {
         this.removeLockDes();
      }
      
      private function removeLockDes() : void
      {
         if(lock_des)
         {
            if(lock_des.parent && lock_des.parent.contains(lock_des))
            {
               lock_des.parent.removeChild(lock_des);
            }
         }
      }
      
      private function showLockDes(param1:String) : void
      {
         var _loc5_:Class = AssetManager.getIns().getClass("yaoyuanui","mc_des");
         this.lock_des = new _loc5_();
         this.lock_des.mouseChildren = this.lock_des.mouseEnabled = false;
         _loc5_ = AssetManager.getIns().getClass("yaoyuanui","czbj");
         var _loc3_:Scale9Image = new Scale9Image(new _loc5_(),"auto",true,new Rectangle(50,33,80,66));
         this.lock_des.mc_bg = _loc3_;
         this.lock_des.x = this.position.x;
         this.lock_des.y = this.position.y;
         var _loc2_:BasicLabel = new BasicLabel(18);
         _loc2_.color = 6749952;
         var _loc7_:PropVo = ItemVoManager.getIns().getPropVoById(landDateVo.seedId);
         _loc2_.text = param1;
         this.lock_des.addChild(_loc2_);
         _loc2_.x = 22;
         _loc2_.y = 19;
         var _loc9_:Number = 122;
         var _loc4_:Number = Number(this.lock_des.mc_bg.width);
         var _loc8_:Number = Number(this.lock_des.height);
         if(this.lock_des.width >= _loc4_)
         {
            this.lock_des.mc_bg.width = this.lock_des.width + 40;
         }
         this.lock_des.mc_bg.height = _loc9_ + 20;
         this.lock_des.addChildAt(this.lock_des.mc_bg,0);
         var _loc6_:Point = this.display.localToGlobal(new Point());
         if(_loc6_.y + this.lock_des.height >= 590)
         {
            _loc6_.y = 590 - this.lock_des.height - 20;
         }
         if(_loc6_.x + this.lock_des.width >= 940)
         {
            _loc6_.x = 940 - this.lock_des.width - 20;
         }
         this.lock_des.x = _loc6_.x;
         this.lock_des.y = _loc6_.y;
         this.display.stage.addChild(this.lock_des);
      }
      
      private function showDes() : void
      {
         var _loc4_:Class = null;
         var _loc2_:Scale9Image = null;
         var _loc1_:BasicLabel = null;
         var _loc6_:PropVo = null;
         var _loc8_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:int = 0;
         var _loc5_:Point = null;
         if(this.landDateVo.getCurrentState() >= 1 && this.landDateVo.getCurrentState() <= 4)
         {
            _loc4_ = AssetManager.getIns().getClass("yaoyuanui","mc_des");
            _des = new _loc4_();
            _des.mouseChildren = _des.mouseEnabled = false;
            _loc4_ = AssetManager.getIns().getClass("yaoyuanui","czbj");
            _loc2_ = new Scale9Image(new _loc4_(),"auto",true,new Rectangle(50,33,80,66));
            _des.mc_bg = _loc2_;
            _des.x = this.position.x;
            _des.y = this.position.y;
            _loc1_ = new BasicLabel(18);
            _loc1_.color = 6749952;
            _loc6_ = ItemVoManager.getIns().getPropVoById(landDateVo.seedId);
            _loc1_.text = _loc6_.name;
            _des.addChild(_loc1_);
            _loc1_.x = 22;
            _loc1_.y = 19;
            _loc1_ = new BasicLabel(18);
            _loc1_.text = landDateVo.grow + "/10";
            _des.addChild(_loc1_);
            _loc1_.x = 82;
            _loc1_.y = 45;
            _loc1_ = new BasicLabel(18);
            _loc1_.color = 16776960;
            _loc1_.text = landDateVo.farmerInfo.name;
            _des.addChild(_loc1_);
            _loc1_.x = 82;
            _loc1_.y = 70;
            _loc8_ = 122;
            _loc3_ = Number(_des.mc_bg.width);
            _loc7_ = _des.height;
            _loc9_ = 0;
            while(_loc9_ < this.landDateVo.helperList.length)
            {
               if(this.landDateVo.helperList[_loc9_].isFarmer != 1)
               {
                  _loc1_ = new BasicLabel(18);
                  _loc1_.color = 16756224;
                  _loc1_.text = this.landDateVo.helperList[_loc9_].name;
                  _des.addChild(_loc1_);
                  _loc1_.x = 22;
                  _loc1_.y = _loc8_;
                  _loc8_ += 30;
               }
               _loc9_++;
            }
            if(_des.width >= _loc3_)
            {
               _des.mc_bg.width = _des.width + 40;
            }
            _des.mc_bg.height = _loc8_ + 20;
            _des.addChildAt(_des.mc_bg,0);
            _loc5_ = this.display.localToGlobal(new Point());
            if(_loc5_.y + _des.height >= 590)
            {
               _loc5_.y = 590 - _des.height - 20;
            }
            if(_loc5_.x + _des.width >= 940)
            {
               _loc5_.x = 940 - _des.width - 20;
            }
            _des.x = _loc5_.x;
            _des.y = _loc5_.y;
            this.display.stage.addChild(_des);
         }
      }
      
      private function removeDes() : void
      {
         if(_des)
         {
            if(_des.parent && _des.parent.contains(_des))
            {
               _des.parent.removeChild(_des);
            }
         }
      }
      
      private function checkOld() : void
      {
         var _loc1_:Class = null;
         var _loc2_:AnimationMovieclip = null;
         if(this._oldLand && this.landDateVo)
         {
            if(this._oldLand.grow < this.landDateVo.grow)
            {
               _loc1_ = AssetManager.getIns().getClass("yaoyuanui","eff_grow");
               _loc2_ = new AnimationMovieclip(_loc1_,false);
               this.display.addChild(_loc2_);
            }
         }
      }
      
      private function removeCD() : void
      {
         if(_cdMc)
         {
            _cdMc.btn_clear.removeEventListener("click",onClearCdClick);
            this.display.removeChild(_cdMc);
            _cdMc = null;
         }
      }
      
      private function checkCD() : void
      {
         var _loc2_:Class = null;
         var _loc1_:TextField = null;
         removeCD();
         if(this.landDateVo.getCurrentState() == 6)
         {
            _loc2_ = AssetManager.getIns().getClass("yaoyuanui","cdsj");
            _cdMc = new _loc2_();
            _loc1_ = buildText(_cdMc.txt_time);
            _cdMc.txt_time = _loc1_;
            this.display.addChild(_cdMc);
            _cdMc.btn_clear.addEventListener("click",onClearCdClick);
            updateCD();
         }
      }
      
      private function buildText(param1:TextField) : TextField
      {
         var _loc3_:TextField = new TextField();
         _loc3_.embedFonts = true;
         var _loc2_:TextFormat = param1.defaultTextFormat;
         _loc3_.defaultTextFormat = _loc2_;
         param1.visible = false;
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         param1.parent.addChild(_loc3_);
         _loc3_.filters = param1.filters;
         _loc3_.selectable = false;
         _loc3_.mouseEnabled = false;
         return _loc3_;
      }
      
      private function onClearCdClick(param1:MouseEvent) : void
      {
         var _loc2_:int = Math.ceil(landDateVo.nextTime / 3600000) * CommonConfig.gardenCdPointTicket;
         warnBar = CreateComponent.createWarnBar("你确定花费" + _loc2_ + "点券消除土地冷却？");
         warnBar.newAddEventListener("sure",onWarnBar);
      }
      
      private function onWarnBar(param1:MoonEvent = null) : void
      {
         if(warnBar != null)
         {
            warnBar.newRemoveEventListener("sure",onWarnBar);
            warnBar.dispose();
            warnBar = null;
         }
         ApplicationFacade.getInstance().sendNotification("cmdLandClick",this.landDateVo);
      }
      
      private function onWarnBar2(param1:MoonEvent = null) : void
      {
         if(warnBar2 != null)
         {
            warnBar2.newRemoveEventListener("sure",onWarnBar);
            warnBar2.dispose();
            warnBar2 = null;
         }
         ApplicationFacade.getInstance().sendNotification("cmdLandOperate",{
            "route":"scene.leagueHandler.removeLand",
            "landData":this.landDateVo,
            "param":{}
         });
      }
      
      private function onWarnBarUnlock(param1:MoonEvent = null) : void
      {
         if(warnBarUnlock != null)
         {
            warnBarUnlock.newRemoveEventListener("sure",onWarnBarUnlock);
            warnBarUnlock.dispose();
            warnBarUnlock = null;
         }
         toUnlock();
      }
      
      private function toUnlock() : void
      {
         var _loc1_:Object = {
            "landNum":this.landDateVo.id,
            "seeds":[]
         };
         var _loc2_:RequestVO = new RequestVO("scene.leagueHandler.lockLand",_loc1_,onCallBack);
         _loc2_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onCallBack(param1:Object) : void
      {
         var _loc2_:YaoYuanBattleMap = null;
         if(param1.hasOwnProperty("plantLandInfo"))
         {
            UnionModelManager.getIns().landInfo.updateByLockCallBack(param1.plantLandInfo);
            _loc2_ = YaoYuanBattleMap(BattleMap.Ins);
            if(_loc2_)
            {
               _loc2_.refresh();
            }
         }
      }
      
      private function checkOpen() : void
      {
         if(this.landDateVo.isOpen)
         {
            toWalk();
            _display.mouseEnabled = _display.mouseChildren = true;
         }
      }
      
      private function checkSeed() : void
      {
         if(this.landDateVo.seedId > 0)
         {
            setSeed(ItemVoManager.getIns().getPropVoById(this.landDateVo.seedId));
         }
      }
      
      private function setSeed(param1:PropVo) : void
      {
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(param1.resourceId);
         _seedNormalUrl = _loc2_.getSeedURL();
         loadSeedAsset();
      }
      
      private function loadSeedAsset() : void
      {
         AssetManager.getIns().loadAsset(_seedNormalUrl,"swf",onSeedLoadComplete);
      }
      
      private function onSeedLoadComplete(... rest) : void
      {
         if(this.deleted)
         {
            return;
         }
         var _loc3_:AssetItem = rest[0];
         var _loc2_:Class = AssetManager.getIns().getClass(_seedNormalUrl,"idle");
         _seedMc = new _loc2_();
         _seedMc.gotoAndStop(this.landDateVo.getCurrentState());
         _display.addChild(_seedMc);
      }
      
      override public function Enter() : Boolean
      {
         var _loc1_:Class = null;
         if(this.landDateVo != null)
         {
            if(!_cdMc)
            {
               if(UnionModelManager.getIns().unionPower)
               {
                  if(this.landDateVo.getCurrentState() >= 1 && this.landDateVo.getCurrentState() < 4)
                  {
                     _loc1_ = AssetManager.getIns().getClass("yaoyuanui","menu_icon");
                     MenuManager.getIns().commonMenu(this._display,_loc1_);
                     MenuManager.getIns().backFunction = menuBackFunction;
                  }
                  else if(this.landDateVo.getCurrentState() == 0)
                  {
                     _loc1_ = AssetManager.getIns().getClass("yaoyuanui","menu_icon2");
                     MenuManager.getIns().commonMenu(this._display,_loc1_);
                     MenuManager.getIns().backFunction = menuBackFunction2;
                  }
                  else
                  {
                     ApplicationFacade.getInstance().sendNotification("cmdLandClick",this.landDateVo);
                  }
               }
               else
               {
                  ApplicationFacade.getInstance().sendNotification("cmdLandClick",this.landDateVo);
               }
            }
         }
         return false;
      }
      
      private function menuBackFunction(param1:int) : void
      {
         var _loc2_:String = null;
         if(param1 == 1)
         {
            ApplicationFacade.getInstance().sendNotification("cmdLandClick",this.landDateVo);
         }
         else if(param1 == 2)
         {
            _loc2_ = "<font color=\'#FFFFFF\' size=\'20\'><p align=\'center\'>确定铲除该植物?<br>(铲除后种植者和浇灌者无收获)</p></font>";
            warnBar2 = CreateComponent.createWarnBar(_loc2_);
            warnBar2.newAddEventListener("sure",onWarnBar2);
         }
         else
         {
            ApplicationFacade.getInstance().sendNotification("cmdLandLock",{"landData":this.landDateVo});
         }
      }
      
      private function menuBackFunction2(param1:int) : void
      {
         if(param1 == 1)
         {
            ApplicationFacade.getInstance().sendNotification("cmdLandClick",this.landDateVo);
         }
         else if(param1 == 2)
         {
            ApplicationFacade.getInstance().sendNotification("cmdLandLock",{"landData":this.landDateVo});
         }
      }
      
      public function updateCD() : void
      {
         var _loc1_:String = null;
         if(_cdMc)
         {
            _loc1_ = DateModelManager.getIns().getTimeFormatByNum(landDateVo.nextTime / 1000);
            if(landDateVo.nextTime < 1)
            {
               removeCD();
            }
            else
            {
               _cdMc.txt_time.text = _loc1_;
            }
         }
      }
   }
}

