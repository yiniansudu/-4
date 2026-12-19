package modules.activityAlone.view
{
   import modules.activityAlone.iface.IActivityAlone;
   import modules.activityAlone.iface.IActivityAloneFactory;
   
   public class ActivtiyAloneFactory implements IActivityAloneFactory
   {
      
      private var product:IActivityAlone;
      
      public function ActivtiyAloneFactory()
      {
         super();
      }
      
      public function create(param1:String) : IActivityAlone
      {
         switch(param1)
         {
            case "fightGm":
               product = new FightGm();
               break;
            case "autumnGift":
               product = new AutumnGift();
               break;
            case "thankGift":
               product = new ThankGift();
               break;
            case "yearMin":
               product = new YearMin();
               break;
            case "fightZn":
               product = new FightZn();
               break;
            case "fightMonkey":
               product = new FightMonkey();
               break;
            case "argotReward":
               product = new ArgotReward();
               break;
            case "qingmingGift":
               product = new QingmingGift();
               break;
            case "liuyiGift":
               product = new LiuyiGift();
               break;
            case "shuQiJiaYou":
               product = new ShuQiJiaYou();
               break;
            case "ruiXueFengNian":
               product = new RuiXueFengNian();
               break;
            case "fuManYingChun":
               product = new FuManYingChun();
         }
         return product;
      }
   }
}

