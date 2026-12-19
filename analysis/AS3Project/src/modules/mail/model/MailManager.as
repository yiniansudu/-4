package modules.mail.model
{
   import com.game.utils.Singleton;
   import models.vo.MailVo;
   
   public class MailManager extends Singleton
   {
      
      private var _datas:Array = [];
      
      public function MailManager()
      {
         super();
      }
      
      public static function getIns() : MailManager
      {
         return Singleton.getIns(MailManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MailVo = null;
         _datas = [];
         if(param1.hasOwnProperty("mails"))
         {
            _loc3_ = 0;
            while(_loc3_ < param1.mails.length)
            {
               _loc2_ = new MailVo();
               _loc2_.buildFromObject(param1.mails[_loc3_]);
               _datas.push(_loc2_);
               _loc3_++;
            }
         }
      }
      
      public function get data() : Array
      {
         return _datas;
      }
      
      public function removeData(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MailVo = null;
         _loc3_ = 0;
         while(_loc3_ < data.length)
         {
            _loc2_ = data[_loc3_] as MailVo;
            if(_loc2_.id == param1)
            {
               data.splice(_loc3_,1);
            }
            _loc3_++;
         }
      }
      
      public function get hasUnread() : int
      {
         var _loc3_:int = 0;
         var _loc2_:MailVo = null;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _datas.length)
         {
            _loc2_ = data[_loc3_] as MailVo;
            if(_loc2_.status == 0)
            {
               _loc1_++;
            }
            _loc3_++;
         }
         return _loc1_;
      }
   }
}

