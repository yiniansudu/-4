package modules.yuanXiao.model
{
   import com.peachpit.aas3wdp.iterators.ArrayIterator;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.YuanXiaoVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class YXRequestProxy extends RequestProxy
   {
      
      private var _iterator:IIterator;
      
      private var _infoVo:YXInfoVo;
      
      public function YXRequestProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         initData();
      }
      
      private function initData() : void
      {
         var _loc1_:Array = Unify.getRandomArrayByArray(ItemVoManager.getIns().yuanXiaoGuessVos.concat());
         _iterator = new ArrayIterator(_loc1_);
      }
      
      private function setInfoVo(param1:Object) : void
      {
         _infoVo = new YXInfoVo();
         _infoVo.buildFromObject(param1.info);
         _infoVo.yuanxiaoCoin = param1.yuanxiaoCoin;
         RecordNewManager.getIns().setYuanxiaoCoin(param1.yuanxiaoCoin);
      }
      
      public function request() : void
      {
         sendMessage("scene.holidayHandler.getYuanxiaoInfo",backRequest);
      }
      
      private function backRequest(param1:Object) : void
      {
         setInfoVo(param1);
         facade.sendNotification("UPDATE_DATA",_infoVo);
      }
      
      public function commit(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.answerYuanxiao",backCommit,param1);
      }
      
      private function backCommit(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc5_:int = _infoVo.yuanxiaoCoin;
         var _loc4_:YuanXiaoVo = ItemVoManager.getIns().yuanXiaoVos[0];
         setInfoVo(param1);
         _loc5_ = _infoVo.yuanxiaoCoin - _loc5_;
         var _loc3_:Object = {};
         if(_loc4_.sucIntegral == _loc5_)
         {
            _loc3_.num = 1;
            _loc2_ = ItemVoManager.getIns().getTipsContentById(121);
         }
         else
         {
            _loc3_.num = 2;
            _loc2_ = ItemVoManager.getIns().getTipsContentById(122);
         }
         _loc3_.tip = _loc2_.split("N")[0] + _loc5_;
         facade.sendNotification("OPEN_YX_RESULT",_loc3_);
         facade.sendNotification("UPDATE_DATA",_infoVo);
      }
      
      public function buyNum() : void
      {
         sendMessage("scene.holidayHandler.buyYuanxiaoCnt",backBuyNum);
      }
      
      private function backBuyNum(param1:Object) : void
      {
         setInfoVo(param1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         facade.sendNotification("UPDATE_DATA",_infoVo);
         CreateComponent.createAutoWarnBar("购买成功");
      }
      
      public function openShop() : void
      {
         facade.sendNotification("CMD_CREATE_SHOP",12);
      }
      
      public function get iterator() : IIterator
      {
         return _iterator;
      }
      
      public function updateCoin() : void
      {
         _infoVo.yuanxiaoCoin = RecordNewManager.getIns().yuanxiaoCoin;
         facade.sendNotification("UPDATE_DATA",_infoVo);
      }
   }
}

