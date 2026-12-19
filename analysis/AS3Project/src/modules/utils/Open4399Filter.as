package modules.utils
{
   import com.game.utils.Singleton;
   import flash.text.TextField;
   import models.proxys.RequestProxy;
   import open4399Tools.Open4399ToolsApi;
   import open4399Tools.events.Open4399ToolsEvent;
   
   public class Open4399Filter extends Singleton
   {
      
      private var open4399ToolsApi:Open4399ToolsApi = Open4399ToolsApi.getInstance();
      
      private var txt:TextField;
      
      private var value:String;
      
      private var checkCallBack:Function;
      
      public function Open4399Filter()
      {
         super();
      }
      
      public static function getIns() : Open4399Filter
      {
         return Singleton.getIns(Open4399Filter);
      }
      
      public function init() : void
      {
         open4399ToolsApi.addEventListener("check_bad_words",onCheckBadWords);
      }
      
      public function setString(param1:TextField, param2:String) : void
      {
         this.txt = param1;
         this.value = param2;
         open4399ToolsApi.checkBadWords(param2);
      }
      
      public function checkString(param1:Object, param2:Function) : void
      {
         var data:Object = param1;
         var checkCallBack:Function = param2;
         var proxy:RequestProxy = new RequestProxy();
         proxy.sendMessage("scene.socialHandler.checkFilterword",function(param1:*):void
         {
            if(param1.code == 200)
            {
               checkCallBack(true);
            }
         },data);
      }
      
      private function onCheckBadWords(param1:Open4399ToolsEvent) : void
      {
         var _loc2_:Object = JSON.parse(param1.data);
         Unify.log("jsonObj");
         Unify.log(_loc2_);
         Unify.log("jsonObj.code:");
         Unify.log(_loc2_.code);
         Unify.log("jsonObj.data:");
         Unify.log(_loc2_.data);
         if(this.txt)
         {
            if(_loc2_.code == 10000)
            {
               txt.text = this.value;
            }
         }
         if(Boolean(this.checkCallBack))
         {
            if(_loc2_.code == 10000)
            {
               this.checkCallBack(true);
            }
            else
            {
               this.checkCallBack(false);
            }
         }
      }
   }
}

