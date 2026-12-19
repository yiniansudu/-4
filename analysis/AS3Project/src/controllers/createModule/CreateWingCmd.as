package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import flash.utils.setTimeout;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import models.vo.module.ItemVoManager;
   import models.vo.wing.WingFacadeVo;
   import models.vo.wing.WingVo;
   import modules.wing.WingMediator;
   import modules.wing.WingModule;
   import modules.wing.model.WingModelManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateWingCmd extends UICommnd
   {
      
      private var param:Object;
      
      private var index:int;
      
      public function CreateWingCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Vector.<WingVo> = undefined;
         var _loc7_:int = 0;
         var _loc6_:WingVo = null;
         var _loc3_:Vector.<WingFacadeVo> = undefined;
         var _loc5_:WingFacadeVo = null;
         var _loc4_:int = 0;
         addLoad();
         param = param1.getBody();
         if(param)
         {
            _loc2_ = WingModelManager.getIns().wingVos;
            index = -1;
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               _loc6_ = _loc2_[_loc7_];
               if(_loc6_.consumeItemId === param.itemId)
               {
                  index = _loc7_;
               }
               _loc7_++;
            }
            if(index === -1)
            {
               _loc3_ = ItemVoManager.getIns().wingFacadeVos;
               _loc7_ = 0;
               loop1:
               while(_loc7_ < _loc3_.length)
               {
                  _loc5_ = _loc3_[_loc7_];
                  if(_loc5_.consumeItemId === param.itemId)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < _loc2_.length)
                     {
                        _loc6_ = _loc2_[_loc4_];
                        if(_loc6_.facadeId.indexOf(String(_loc5_.id)) >= 0)
                        {
                           index = _loc4_;
                           break loop1;
                        }
                        _loc4_++;
                     }
                  }
                  _loc7_++;
               }
            }
         }
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("wing"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         var module:WingModule;
         var mediator:WingMediator;
         var arg:Array = rest;
         this.removeChild(load);
         load = null;
         module = new WingModule();
         mediator = new WingMediator(null,module);
         facade.registerMediator(mediator);
         addChild(module);
         ModuleManager.getIns().add(mediator);
         if(index > 0)
         {
            setTimeout(function():void
            {
               facade.sendNotification("SELECT_WING_INDEX",index);
            },300);
         }
      }
   }
}

