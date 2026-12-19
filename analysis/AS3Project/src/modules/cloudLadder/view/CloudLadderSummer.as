package modules.cloudLadder.view
{
   import flash.geom.Point;
   import flash.text.TextField;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class CloudLadderSummer extends CloudLadderBasic
   {
      
      public function CloudLadderSummer(param1:String)
      {
         super(param1);
      }
      
      override protected function initText() : void
      {
         this.txtLadder = this.createTextField(577,372,197,27,"center",20,16770360,true);
         this.txtRemain = this.createTextField(560,453,107,23,"center",15,4333857,false);
         this.createTitleText(687,453,94,"花费" + helpVo.assignPointTicket + "点券",0,"center",16,4333857);
         this.createTitleText(551,483,240,"",tipTime,"center",16,16769661,true);
         var _loc1_:TextField = TextManager.createTextMultiline(556,145,235,170,18,16775140,true);
         _loc1_.htmlText = TipsManager.align(Unify.tip(tipTop));
         this.addChild(_loc1_);
      }
      
      override protected function get rolePoint() : Point
      {
         return new Point(pointLadder.x,pointLadder.y + 10);
      }
      
      override protected function get tipPoint() : int
      {
         return 22227;
      }
      
      override protected function get tipTop() : int
      {
         return 22233;
      }
      
      override protected function get tipTime() : int
      {
         return 22234;
      }
      
      override protected function get tipReward() : int
      {
         return 22235;
      }
      
      override protected function get tipEnd() : int
      {
         return 22236;
      }
   }
}

