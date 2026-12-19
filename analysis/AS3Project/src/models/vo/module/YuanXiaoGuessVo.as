package models.vo.module
{
   import com.game.utils.VoBasic;
   import modules.utils.Unify;
   
   public class YuanXiaoGuessVo extends VoBasic
   {
      
      public var id:int;
      
      public var question:String;
      
      public var answer_0:String;
      
      public var answer_1:String;
      
      public var answer_2:String;
      
      public var answer_3:String;
      
      public var rightAnswer:String;
      
      public function YuanXiaoGuessVo()
      {
         super();
      }
      
      public function get titles() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push({
            "answer":answer_0,
            "num":0
         },{
            "answer":answer_1,
            "num":1
         },{
            "answer":answer_2,
            "num":2
         },{
            "answer":answer_3,
            "num":3
         });
         return Unify.getRandomArrayByArray(_loc1_);
      }
   }
}

