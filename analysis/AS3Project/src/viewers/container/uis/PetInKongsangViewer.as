package viewers.container.uis
{
   import com.game.engine.animation.IAnimatable;
   import com.ywxgame.models.manager.EventManager;
   import controllers.battle.ContinueGameCmd;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.managers.ResourceManager;
   import models.vo.ManConfigVO;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import models.vo.players.UpdateVo;
   import modules.ApplicationFacade;
   import modules.backPack.model.BackpackModelManager;
   import org.moon.TipsManager;
   import viewers.component.ViewerBasic;
   
   public class PetInKongsangViewer extends ViewerBasic implements IAnimatable
   {
      
      private var _petIcons:Array = [];
      
      private var mc:MovieClip;
      
      private var userVos:Vector.<PetUserVO>;
      
      public function PetInKongsangViewer(param1:Vector.<PetUserVO>)
      {
         this.userVos = param1;
         super();
      }
      
      override protected function init() : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc2_:MovieClip = null;
         super.init();
         var _loc1_:Class = _ass.getClass("mission","kongsong_main");
         mc = new _loc1_();
         addChild(mc);
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            if(userVos.length <= _loc4_)
            {
               mc["p" + (_loc4_ + 1)].visible = false;
            }
            else
            {
               mc["p" + (_loc4_ + 1)].userVo = this.userVos[_loc4_];
            }
            _loc4_++;
         }
         var _loc3_:int = 4;
         _loc4_ = 0;
         while(_loc4_ < this.userVos.length)
         {
            _loc2_ = this.mc["p" + (_loc4_ + 1)];
            _loc2_.x = _loc3_;
            updatePetNoChange(_loc2_,this.userVos[_loc4_]);
            updatePetHp(_loc2_,this.userVos[_loc4_]);
            _loc3_ += _loc2_.width;
            _loc4_++;
         }
         _loc3_ += 4;
         mc.bg.width = _loc3_;
         mc.btn_rev.x = _loc3_ + 20;
         mc.btn_rev.visible = false;
         mc.btn_rev.addEventListener("mouseOver",this.onBtnRevMouseOver);
         mc.btn_rev.addEventListener("click",this.onBtnRevClick);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         TipsManager.getIns().removeTips();
      }
      
      protected function onBtnRevClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestVO = null;
         if(BackpackModelManager.getIns().resurrectionItemNum < 1)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_FAST_BUY_ITEM",{
               "itemId":CommonConfig.resurrectionItem,
               "totalNum":1,
               "backFun":this.onbuyComplete
            });
         }
         else
         {
            _loc2_ = new RequestVO("scene.playerHandler.useItem1",{
               "useNum":1,
               "itemId":CommonConfig.resurrectionItem,
               "pNum":1
            },backFunction);
            _loc2_.loading = true;
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function onbuyComplete() : void
      {
         this.onBtnRevClick(null);
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               ContinueGameCmd.CREATED = false;
               _loc2_ = new UpdateVo();
               _loc2_.type = 2;
               _loc2_.itemId = param1.itemId;
               _loc2_.num = param1.useNum;
               ApplicationFacade.getInstance().sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
               EventManager.emit("on_revive_pets");
               mc.btn_rev.visible = false;
            }
         }
      }
      
      protected function onBtnRevMouseOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimpleById(938,mc.btn_rev);
      }
      
      protected function updatePetNoChange(param1:MovieClip, param2:UserVO) : void
      {
         var _loc3_:int = 0;
         param1.txt_lev.text = param2.level.toString();
         var _loc4_:ManConfigVO = param2.configVo;
         _loc3_ = _loc4_.resourcesId;
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc3_);
         if(_loc5_)
         {
            param1.head.gotoAndStop(_loc5_.frame);
         }
      }
      
      protected function updatePetHp(param1:MovieClip, param2:UserVO) : void
      {
         if(param2.isDie)
         {
            if(!mc.btn_rev.visible)
            {
               mc.btn_rev.visible = true;
            }
            param2.hp = 0;
         }
         if(param1.nowHp != param2.hp)
         {
            param1.txt_hp.text = Math.round(param2.hp) + "/" + Math.round(param2.hpMax);
            param1.mcHp.mcMask.scaleX = Math.min(param2.hp / param2.hpMax,1);
         }
         param1.nowHp = param2.hp;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         _loc3_ = 0;
         while(_loc3_ < this.userVos.length)
         {
            _loc2_ = this.mc["p" + (_loc3_ + 1)];
            updatePetHp(_loc2_,this.userVos[_loc3_]);
            _loc3_++;
         }
      }
   }
}

