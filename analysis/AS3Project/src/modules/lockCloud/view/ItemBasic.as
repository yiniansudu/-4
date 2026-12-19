package modules.lockCloud.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.DungeonRewardVo;
   import modules.basic.BasicView;
   import modules.basic.IData;
   
   public class ItemBasic extends BasicView implements IData
   {
      
      protected var cdkeyTxt:TextField;
      
      protected var vo:DungeonRewardVo;
      
      public function ItemBasic()
      {
         super();
      }
      
      public function get container() : MovieClip
      {
         return mainPanel;
      }
      
      public function setData(param1:Object) : void
      {
         vo = param1 as DungeonRewardVo;
      }
      
      public function get cdkey() : String
      {
         return cdkeyTxt.text;
      }
      
      public function update() : void
      {
      }
   }
}

