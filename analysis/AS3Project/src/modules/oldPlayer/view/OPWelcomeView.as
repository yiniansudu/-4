package modules.oldPlayer.view
{
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.oldPlayer.model.OldPlayerProxy;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   
   public class OPWelcomeView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      protected var propMessage:PropMessage;
      
      public function OPWelcomeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc6_:int = 0;
         mainPanel = addMovieClip("welcome_panel");
         super.render();
         var _loc3_:Object = Unify.currPlayer.oldPlayerReturn;
         var _loc4_:Number = Number(_loc3_.logoutTime);
         var _loc2_:String = Unify.currPlayer.name;
         var _loc1_:String = DateModelManager.getIns().getFullDateTime(_loc4_);
         txtCurr = this.createtTitleTextMultiline(332,220,400,90,"",0,18,16777215,true);
         txtCurr.htmlText = Unify.tip(375,[_loc2_,_loc1_]);
         propMessage = this.createPropBodyMessage(370,320,4,4,28);
         var _loc5_:RewardVo = Unify.vo(OldPlayerProxy.help.rewardId.split(";")[0],"Reward.xml");
         _loc6_ = 0;
         while(_loc6_ < _loc5_.itemIds.length)
         {
            propMessage.propBodys[_loc6_].addPropByItemVo(new ItemVo(_loc5_.itemIds[_loc6_],_loc5_.nums[_loc6_]));
            _loc6_++;
         }
         this.addPropBodyEvent(propMessage);
      }
   }
}

