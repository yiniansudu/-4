package modules.moduleNotice.view
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ModuleNoticeVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class MNOneView extends BasicView
   {
      
      private var txtContent:TextField;
      
      private var icon:IconLoad;
      
      private var vo:ModuleNoticeVo;
      
      private var btn:SimpleButton;
      
      private var propMessage:PropMessage;
      
      public function MNOneView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         txtContent = TextManager.createTextMultiline(330,275,283,60,20,0);
         this.addChild(txtContent);
         icon = new IconLoad();
         icon.x = 433;
         icon.y = 190;
         this.addChild(icon);
         this.propMessage = this.createPropBodyMessage(439,351,1);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("onePanel");
         super.render();
         btn = this.getBtn("btn");
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:RewardVo = null;
         vo = Unify.vo(param1.taskId,"ModuleNotice.xml") as ModuleNoticeVo;
         if(vo)
         {
            txtContent.htmlText = TipsManager.align(vo.describe1);
            icon.load(icon.getIconUrlByType("moduleNotice",vo.iconId));
            _loc2_ = Unify.vo(vo.rewardId,"Reward.xml") as RewardVo;
            this.removePropBodyAll(propMessage);
            propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc2_.itemIds[0],_loc2_.nums[0]));
            this.addPropBodyEvent(propMessage);
         }
         else
         {
            this.removeFromParent();
         }
      }
      
      public function get param() : Object
      {
         return {"qId":vo.id};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

