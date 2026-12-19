package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.ResourceManager;
   import models.vo.PetConfigVO;
   import models.vo.RequestVO;
   import modules.arena.model.ArenaModelManager;
   import modules.notice.NoticeModule;
   import modules.pet.model.PetModelManager;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.basic.BasicButton;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateArenaRankCmd extends UICommnd
   {
      
      private var inputTxt:TextField;
      
      private var module:NoticeModule;
      
      public function CreateArenaRankCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_AREAN_RANK";
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("notice"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         module = new NoticeModule();
         module.text.selectable = true;
         module.getBtn("btn_close").addEventListener("click",onClick);
         addChild(module);
         inputTxt = CreateComponent.createInputTextField(210,120,100,25);
         inputTxt.text = "1";
         module.addChild(inputTxt);
         var _loc2_:BasicButton = new BasicButton();
         _loc2_.label = "开始查";
         _loc2_.x = 300;
         _loc2_.y = 110;
         module.addChild(_loc2_);
         _loc2_.addEventListener("click",onTestHandler);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         removeChild(module);
         module.destroy();
         module = null;
      }
      
      private function onTestHandler(param1:MouseEvent) : void
      {
         var _loc4_:RequestVO = null;
         var _loc3_:Array = inputTxt.text.split(",");
         var _loc2_:int = 1;
         if(_loc3_.length == 2)
         {
            _loc2_ = int(_loc3_[0]);
            _loc4_ = new RequestVO(PetPkModelManager.ARENA_RANK_INFO,{"arenaNum":_loc2_},backRankPetFunction);
         }
         else
         {
            _loc2_ = int(inputTxt.text);
            _loc4_ = new RequestVO(ArenaModelManager.ARENA_RANK_INFO,{"arenaNum":_loc2_},backRankFunction);
         }
         facade.sendNotification("cmdRequestServer",_loc4_);
      }
      
      private function backRankFunction(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         trace(param1);
         var _loc2_:String = "";
         _loc6_ = 0;
         while(_loc6_ < param1.rankInfo.length)
         {
            _loc4_ = param1.rankInfo[_loc6_];
            _loc5_ = int(_loc4_.chardId);
            _loc3_ = -1;
            if(_loc4_.hasOwnProperty("chardId2"))
            {
               _loc3_ = int(_loc4_.chardId2);
            }
            _loc2_ += TipsManager.white("第" + _loc4_.rank + "名,名称:" + _loc4_.name + ",uid:" + _loc4_.uid + ",战功值:" + (int(_loc4_.exploitPoint + _loc4_.atkPoint)) + ",职业:" + Unify.getRoleName(_loc5_,_loc3_)) + "<br>";
            _loc6_++;
         }
         module.text.htmlText = _loc2_;
      }
      
      private function backRankPetFunction(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         trace(param1);
         var _loc2_:String = "";
         _loc4_ = 0;
         while(_loc4_ < param1.rankInfo.length)
         {
            _loc3_ = param1.rankInfo[_loc4_];
            _loc2_ += TipsManager.white("第" + _loc3_.rank + "名,名称:" + _loc3_.name + ",uid:" + _loc3_.uid + ",战功值:" + (int(_loc3_.exploitPoint + _loc3_.atkPoint)) + ",宠物:" + getPetName(_loc3_.petList)) + "<br>";
            _loc4_++;
         }
         module.text.htmlText = _loc2_;
      }
      
      private function getPetName(param1:Array) : String
      {
         var _loc4_:int = 0;
         var _loc2_:PetConfigVO = null;
         var _loc3_:String = "";
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = PetModelManager.getIns().getPetConfigById(param1[_loc4_].id);
            _loc3_ += _loc2_.name;
            if(_loc4_ < 2)
            {
               _loc3_ += "/";
            }
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

