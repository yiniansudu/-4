package modules.refine.controller
{
   import models.managers.UserModelManager;
   import models.vo.module.ComposeVo;
   import models.vo.players.ItemVo;
   import modules.refine.model.RefineModelManager;
   import modules.refine.utils.RefineConst;
   import modules.refine.view.BagMediator;
   import modules.refine.view.CompoundMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenCompoundCmd extends SimpleCommand
   {
      
      public function OpenCompoundCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:ItemVo = null;
         removeCompound();
         var _loc6_:int = int(param1.getBody().bookId);
         var _loc3_:ComposeVo = RefineModelManager.getIns().getComposeVoById(_loc6_);
         var _loc2_:Array = String(_loc3_.itemIds[0]).split(",");
         var _loc4_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc7_ = int(_loc2_[_loc8_]);
            _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc7_);
            if(_loc5_)
            {
               if(_loc2_[0] == _loc2_[1] && _loc2_[1] == _loc2_[2])
               {
                  if(_loc5_.count >= 3)
                  {
                     _loc4_.push(_loc7_);
                  }
               }
               else if(_loc2_[0] == _loc2_[1] || _loc2_[1] == _loc2_[2])
               {
                  if(_loc5_.count >= 2)
                  {
                     _loc4_.push(_loc7_);
                  }
               }
               else
               {
                  _loc4_.push(_loc7_);
               }
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc5_ = new ItemVo();
            _loc5_.setItemIdNum(_loc4_[_loc8_],1);
            facade.sendNotification(RefineConst.BOOK_TO_COMPOUND,_loc5_);
            _loc8_++;
         }
      }
      
      private function removeCompound() : void
      {
         var _loc3_:int = 0;
         var _loc1_:CompoundMediator = facade.retrieveMediator("COMPOUND_MEDIATOR") as CompoundMediator;
         var _loc2_:Array = _loc1_.propItemVos;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            facade.sendNotification("CLICK_NO_BAG_PROPBODY",_loc2_[_loc3_]);
            _loc3_++;
         }
         _loc1_.removeAllProp();
         removeClickPropBody();
      }
      
      private function removeClickPropBody() : void
      {
         (facade.retrieveMediator("BAG_MEDIATOR") as BagMediator).removeClickPropBody();
      }
   }
}

