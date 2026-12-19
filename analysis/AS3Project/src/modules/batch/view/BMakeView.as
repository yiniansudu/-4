package modules.batch.view
{
   import models.managers.UserModelManager;
   import models.vo.module.ComposeVo;
   import models.vo.players.ItemVo;
   import modules.refine.model.RefineModelManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class BMakeView extends ABasicBatchView
   {
      
      private var composeVo:ComposeVo;
      
      private var itemIds:Array = [];
      
      public function BMakeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.setView("makePanel");
         propMessage = this.createPropBodyMessage(451,221,4,1,0,55);
         this.createTitleText(331,183,291,"获得以下道具【请预留足够的背包】",0,"center",18,16770464,true);
         this.createTitleText(331,294,291,"合成需要消耗三个道具",0,"center",18,16770464,true);
      }
      
      override protected function setPropMessage() : void
      {
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc7_:Number = NaN;
         var _loc8_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc4_:Array = null;
         var _loc1_:int = 0;
         var _loc2_:PropBody = null;
         this.removePropBodyAll(this.propMessage);
         this.propMessage.propBodys[1].addPropByItemVo(new ItemVo(propVo.id,totalPage));
         if(propVo.composeTargetId > 0)
         {
            composeVo = RefineModelManager.getIns().getComposeVoById(propVo.composeTargetId);
         }
         else
         {
            _loc5_ = [propVo.id,propVo.id,propVo.id];
            composeVo = RefineModelManager.getIns().getComposeVoByIds(_loc5_.join(","));
         }
         if(composeVo)
         {
            itemIds = composeVo.itemId.split(",");
            _loc3_ = 0;
            _loc7_ = Number(itemIds[0]);
            _loc8_ = 1;
            while(_loc8_ < itemIds.length)
            {
               if(_loc7_ != itemIds[_loc8_])
               {
                  _loc3_++;
               }
               _loc8_++;
            }
            _loc6_ = new ItemVo();
            _loc6_.id = composeVo.id;
            _loc6_.count = 1;
            this.propMessage.propBodys[0].addPropByItemVo(_loc6_);
            if(_loc3_ === 0)
            {
               this.propMessage.propBodys[2].visible = false;
               this.propMessage.propBodys[3].visible = false;
            }
            else
            {
               _loc4_ = [];
               _loc1_ = 0;
               _loc8_ = 0;
               while(_loc8_ < itemIds.length)
               {
                  _loc6_ = new ItemVo();
                  _loc6_.id = itemIds[_loc8_];
                  _loc6_.count = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(_loc6_.id);
                  if(_loc8_ == 0)
                  {
                     _loc1_ = _loc6_.count;
                  }
                  _loc1_ = Math.min(_loc1_,_loc6_.count);
                  _loc2_ = this.propMessage.propBodys[_loc8_ + 1];
                  _loc2_.addPropByItemVo(_loc6_);
                  if(_loc6_.count == 0)
                  {
                     _loc2_.addFenShu("0");
                  }
                  _loc4_.push(_loc2_);
                  _loc8_++;
               }
               totalPage = _loc1_;
               mcNumberBar.totalPage = totalPage;
               mcNumberBar.setCurrentPageAndUpdatePage(1);
               Unify.displayRank(_loc4_,3,10,0,-60,105);
            }
         }
         this.addPropBodyEvent(this.propMessage);
         this.resetTotal();
      }
      
      override protected function resetTotal() : void
      {
         var _loc1_:int = propVo.composeTargetId > 0 ? 1 : 3;
         totalPage = Math.floor(totalPage / _loc1_);
         mcNumberBar.totalPage = totalPage;
      }
      
      override protected function openShowView() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:Object = {};
         _loc4_ = 0;
         while(_loc4_ < itemIds.length)
         {
            _loc1_ = itemIds[_loc4_];
            if(!_loc3_[_loc1_])
            {
               _loc3_[_loc1_] = 0;
            }
            var _loc5_:String = _loc1_;
            var _loc6_:Number = _loc3_[_loc5_] + 1;
            _loc3_[_loc5_] = _loc6_;
            _loc4_++;
         }
         for(_loc1_ in _loc3_)
         {
            _loc2_ = int(_loc3_[_loc1_]);
            if(Unify.getItemNumById(Number(_loc1_)) < _loc2_)
            {
               this.alert(0,"道具不足");
               return;
            }
         }
         super.openShowView();
      }
      
      override protected function onStart(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_.itemId = composeVo.id;
         _loc2_.itemIds = itemIds;
         this.newDispatchEvent("start",_loc2_);
      }
   }
}

