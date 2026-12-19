package viewers.container
{
   import com.game.net.AssetManager;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.managers.BattleModelManager;
   import models.vo.LandInfoVO;
   import models.vo.RequestVO;
   import modules.ApplicationFacade;
   import modules.union.model.UnionModelManager;
   import viewers.entitys.man.NpcEntity;
   import viewers.entitys.others.LandEntity;
   
   public class YaoYuanBattleMap extends BattleMap
   {
      
      private var nowTime:int = 0;
      
      private var _landVs:Vector.<NpcEntity>;
      
      private var time1Num:int = 0;
      
      public function YaoYuanBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         refresh();
         var _loc3_:Class = AssetManager.getIns().getClass("yaoyuanui","btn_storage");
         var _loc2_:SimpleButton = new _loc3_();
         _loc2_.addEventListener("click",onStorageClick);
         this.tipsprite.addChild(_loc2_);
         _loc2_.x = 300;
         _loc2_.y = 6;
         _loc3_ = AssetManager.getIns().getClass("yaoyuanui","btn_shop");
         var _loc5_:SimpleButton = new _loc3_();
         _loc5_.addEventListener("click",onShopClick);
         this.tipsprite.addChild(_loc5_);
         _loc5_.x = _loc2_.x + 69;
         _loc5_.y = _loc2_.y;
         _loc3_ = AssetManager.getIns().getClass("yaoyuanui","btn_back");
         var _loc4_:SimpleButton = new _loc3_();
         _loc4_.addEventListener("click",onBackClick);
         this.tipsprite.addChild(_loc4_);
         _loc4_.x = _loc5_.x + 69;
         _loc4_.y = _loc2_.y;
      }
      
      protected function onStorageClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdLandStorage");
      }
      
      protected function onShopClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_SHOP",3);
      }
      
      protected function onBackClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdCreateBattle",1004);
      }
      
      private function compare1(param1:NpcEntity, param2:NpcEntity) : int
      {
         if(param1.Id < param2.Id)
         {
            return -1;
         }
         if(param1.Id > param2.Id)
         {
            return 1;
         }
         return 0;
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         if(!_landVs)
         {
            _landVs = BattleModelManager.getIns().getNpcEntityChars(2026);
            _landVs.sort(compare1);
         }
         var _loc1_:LandInfoVO = UnionModelManager.getIns().landInfo;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.plantLandNum)
         {
            LandEntity(_landVs[_loc2_]).setLandData(_loc1_.landDatas[_loc2_]);
            _loc2_++;
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         this.nowTime += param1;
         if(this.nowTime >= 1000)
         {
            this.nowTime -= 1000;
            updateLandCdTime();
            this.time1Num++;
            if(this.time1Num >= 30)
            {
               this.time1Num -= 30;
               this.requestMyUnion();
            }
         }
      }
      
      private function updateLandCdTime() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _landVs.length)
         {
            LandEntity(_landVs[_loc1_]).updateCD();
            _loc1_++;
         }
      }
      
      private function requestMyUnion() : void
      {
         var _loc1_:RequestVO = new RequestVO("league.leagueHandler.getLeagueInfo1",{},getUnionInfoFunction);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function getUnionInfoFunction(param1:Object) : void
      {
         if(param1.hasOwnProperty("leagueInfo") && !this.isDeleted)
         {
            if(param1.leagueInfo.hasOwnProperty("plantLandInfo"))
            {
               UnionModelManager.getIns().landInfo.updateByLockCallBack(param1.leagueInfo.plantLandInfo);
               this.refresh();
            }
         }
      }
   }
}

