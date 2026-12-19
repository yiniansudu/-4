package modules.giftBag
{
   import modules.ModuleBasic;
   
   public class GiftBagModule extends ModuleBasic
   {
      
      public function GiftBagModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "giftBag";
         mainContent = getMovieClip("mainPanel");
      }
   }
}

