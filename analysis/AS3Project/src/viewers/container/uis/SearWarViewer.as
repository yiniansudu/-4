package viewers.container.uis
{
   import com.game.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.CombineConfigVO;
   import models.configs.ShipEquConfigVO;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.utils.buff.IconBasic;
   import viewers.component.ViewerBasic;
   
   public class SearWarViewer extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var _smallMap:Sprite;
      
      private var _smallMapItems:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var _sepmcs:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public function SearWarViewer()
      {
         super();
      }
      
      override public function initialization() : void
      {
         var _loc1_:Class = null;
         super.initialization();
         _smallMap = new Sprite();
         _loc1_ = _ass.getClass("seaWarUI","smallMapMask");
         var _loc2_:MovieClip = new _loc1_();
         _smallMap.mask = _loc2_;
         _loc2_.x = 882;
         _loc2_.y = 62;
         _loc1_ = _ass.getClass("seaWarUI","searwarui");
         if(_mc)
         {
            removeChild(_mc);
         }
         _mc = null;
         _mc = new _loc1_();
         addChild(_mc);
         addChild(_smallMap);
         _mc.btn_back.addEventListener("click",onC);
         _mc.btn_bb.addEventListener("click",onBBC);
         updateHpmax();
         drawSmallMap();
      }
      
      private function drawSmallMap() : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc1_:Class = _ass.getClass("seaWarUI","smallMap");
         var _loc2_:CombineConfigVO = BattleModelManager.getIns().getCombine();
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.GridRow)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.GridCol)
            {
               _loc4_ = new _loc1_();
               _loc4_.id = int(_loc2_.CombineDungeon[_loc5_]);
               _loc4_.x = _loc3_ * _loc4_.width;
               _loc4_.y = _loc6_ * _loc4_.height;
               _loc4_.gotoAndStop(3);
               _smallMap.addChild(_loc4_);
               _smallMapItems.push(_loc4_);
               _loc5_++;
               _loc3_++;
            }
            _loc6_++;
         }
         _smallMap.x = 882 - _smallMap.width / 2;
         _smallMap.y = 62 - _smallMap.height / 2;
         gotoLevel(BattleModelManager.getIns().levelInfo.id);
      }
      
      private function gotoLevel(param1:int) : void
      {
         for each(var _loc2_:MovieClip in _smallMapItems)
         {
            if(_loc2_.id == param1)
            {
               _loc2_.gotoAndStop(1);
            }
            else if(BattleModelManager.getIns().searWarClearMaps.indexOf(_loc2_.id) > -1)
            {
               _loc2_.gotoAndStop(2);
            }
         }
      }
      
      private function onC(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification(Const.CMD_SYNC_DROP,{
            "res":false,
            "bid":1004,
            "must":true
         });
      }
      
      private function onBBC(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_BACKPACK");
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function update() : void
      {
         var _loc1_:UserVO = UserModelManager.getIns().getShip(1);
         updatePer(_mc,_loc1_.hp / _loc1_.hpMax);
      }
      
      private function updatePer(param1:MovieClip, param2:Number) : void
      {
         param1.mcMask.scaleX = param2;
      }
      
      public function addPart(param1:ShipEquConfigVO) : void
      {
         var _loc4_:String = null;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(param1.resourcesId);
         if(!_loc3_)
         {
            throw new Error("ResourceVO=null" + param1.name);
         }
         _loc4_ = _loc3_.normal;
         _loc4_ = AssetsURL.getPropUrl(_loc4_);
         var _loc2_:IconBasic = new IconBasic(_loc4_);
         if(param1.part == "battery")
         {
            addIcon(_mc.btn_p,_loc2_);
         }
         else if(param1.part == "shell")
         {
            addIcon(_mc.btn_d,_loc2_);
         }
         else if(param1.part == "sail")
         {
            addIcon(_mc.btn_f,_loc2_);
         }
         else if(param1.part == "shipArmor")
         {
            addIcon(_mc.btn_j,_loc2_);
         }
      }
      
      private function addIcon(param1:MovieClip, param2:IconBasic) : void
      {
         if(param1.mcPic.numChildren > 0)
         {
            param1.mcPic.removeChildAt(0);
         }
         param1.mcPic.addChild(param2);
      }
      
      public function updateHpmax() : void
      {
         var _loc1_:Class = null;
         var _loc7_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc2_:UserVO = UserModelManager.getIns().getShip(1);
         if(_loc2_.hpMax - 1 == _sepmcs.length)
         {
            return;
         }
         for each(var _loc8_:MovieClip in _sepmcs)
         {
            if(_loc8_.parent && _loc8_.parent.contains(_loc8_))
            {
               _loc8_.parent.removeChild(_loc8_);
            }
         }
         _sepmcs.length = 0;
         _loc1_ = _ass.getClass("seaWarUI","hpspe");
         var _loc3_:Number = 130;
         var _loc5_:int = UserModelManager.getIns().getShip(1).hpMax;
         var _loc6_:int = _loc3_ / _loc5_;
         _loc7_ = 1;
         while(_loc7_ < _loc5_)
         {
            _loc4_ = new _loc1_();
            _loc4_.name = "spmc" + _loc7_;
            addChild(_loc4_);
            _loc4_.x = 78 + _loc6_ * _loc7_;
            _loc4_.y = 29;
            _sepmcs.push(_loc4_);
            _loc7_++;
         }
      }
   }
}

