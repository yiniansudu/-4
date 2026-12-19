package modules.refine.controller
{
   import models.vo.module.ComposeTogetherVo;
   import models.vo.players.ItemVo;
   import modules.refine.utils.RefineConst;
   import modules.refine.view.BagMediator;
   import modules.refine.view.CompoundMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CheckCompoundCmd extends SimpleCommand
   {
      
      public function CheckCompoundCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Array = null;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc7_:ItemVo = null;
         var _loc8_:ItemVo = param1.getBody() as ItemVo;
         var _loc5_:ComposeTogetherVo = Unify.vo(_loc8_.id,"ComposeTogether.xml");
         var _loc6_:Array = [];
         if(_loc5_)
         {
            removeCompound();
            _loc3_ = _loc5_.itemId.split(",");
            _loc9_ = 0;
            while(_loc9_ < _loc3_.length)
            {
               _loc6_.push(_loc3_[_loc9_]);
               _loc9_++;
            }
         }
         else
         {
            _loc6_.push(_loc8_.id);
         }
         removeClickPropBody();
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc2_ = int(_loc6_[_loc9_]);
            if(_loc9_ > 0)
            {
               _loc4_ = new ItemVo();
               _loc4_.setItemIdNum(_loc2_,1);
               _loc7_ = null;
               if(String(_loc2_).substr(0,1) == "2")
               {
                  _loc7_ = Unify.currPlayer.equipsBag.hasItemById(_loc2_);
               }
               else if(String(_loc2_).substr(0,1) == "3")
               {
                  _loc7_ = Unify.currPlayer.fashionsBag.hasItemById(_loc2_);
               }
               if(_loc7_)
               {
                  _loc4_.buildFromObject(_loc7_.orgData);
               }
               facade.sendNotification(RefineConst.BOOK_TO_COMPOUND,_loc4_);
            }
            else
            {
               facade.sendNotification(RefineConst.BOOK_TO_COMPOUND,_loc8_);
            }
            _loc9_++;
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

