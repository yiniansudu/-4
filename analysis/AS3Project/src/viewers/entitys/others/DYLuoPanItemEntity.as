package viewers.entitys.others
{
   import com.greensock.TweenMax;
   import models.managers.BattleModelManager;
   import viewers.container.BattleMap;
   
   public class DYLuoPanItemEntity extends BattleItemEntity
   {
      
      private var bid:int;
      
      public function DYLuoPanItemEntity()
      {
         super();
      }
      
      override protected function die() : void
      {
         var _loc1_:Class = null;
         var _loc4_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         if(_actionState != 100)
         {
            _nowMc.parent.removeChild(_nowMc);
            _loc1_ = _at.loaderInfo.applicationDomain.getDefinition("dead") as Class;
            _nowMc = new _loc1_();
            display.addChildAt(_nowMc,0);
            _nowMc.g0.visible = false;
            _nowMc.g1.visible = false;
            _nowMc.g2.visible = false;
            _nowMc.g3.visible = false;
            _nowMc.g4.visible = false;
            _nowMc.mc_dead.visible = false;
            _loc4_ = [2008,2009,2011,2012,2010];
            _loc2_ = BattleModelManager.getIns().getRandom() * _loc4_.length;
            bid = _loc2_;
            if(BattleModelManager.getIns().getRandom() <= 0.16666666666666666)
            {
               TweenMax.to(_nowMc.mc,3,{
                  "rotation":1080 + BattleModelManager.getIns().getRandom() * 720,
                  "onComplete":onTweenC2
               });
            }
            else
            {
               _loc3_ = [227,307,16,86,160];
               _loc5_ = _loc3_[_loc2_] + 1800;
               TweenMax.to(_nowMc.mc,3,{
                  "rotation":_loc5_,
                  "onComplete":onTweenC
               });
            }
         }
      }
      
      private function onTweenC() : void
      {
         if(deleted)
         {
            return;
         }
         _nowMc["g" + bid].visible = true;
         BattleMap.Ins.showExitGateway(bid);
      }
      
      private function onTweenC2() : void
      {
         if(deleted)
         {
            return;
         }
         _nowMc.mc_dead.visible = true;
         _nowMc.mc.visible = false;
         BattleMap.Ins.showExitGateway(5);
      }
   }
}

