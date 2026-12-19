package modules.soul.model
{
   import controllers.SecondPassWordCmd;
   import flash.display.MovieClip;
   import flash.utils.setTimeout;
   import models.managers.BuffSceneManager;
   import models.managers.ClickRoleHead;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class SoulProxy extends RequestProxy
   {
      
      public static const NAME:String = "soul";
      
      private var timeNum:int = 800;
      
      public function SoulProxy(param1:String = null, param2:Object = null)
      {
         super("soul",param2);
      }
      
      private function get effectMc() : MovieClip
      {
         return SoulModelManager.getIns().getEffect();
      }
      
      public function toaHun(param1:Object) : void
      {
         sendMessage("scene.soulHandler.refine",toaHunBack,param1);
      }
      
      private function toaHunBack(param1:Object) : void
      {
         var data:Object = param1;
         this.updateSaveData(data);
         setTimeout(function():void
         {
            facade.sendNotification("UPDATE_SOUL_AND_BAG",data.soul);
            facade.sendNotification("UPDATE_LUCK",data.luck);
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s5",
            "effect":effectMc
         });
      }
      
      public function xiLing(param1:Object) : void
      {
         if(Unify.hasCdTime("xiLing",2))
         {
            return;
         }
         if(SecondPassWordCmd.doSecond("scene.soulHandler.tryReset",param1,xiLingBack))
         {
            sendMessage("scene.soulHandler.tryReset",xiLingBack,param1);
         }
      }
      
      private function xiLingBack(param1:Object) : void
      {
         var data:Object = param1;
         this.updateSaveData(data);
         setTimeout(function():void
         {
            facade.sendNotification("UPDATE_XL",data.newEquip);
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s4",
            "effect":effectMc
         });
      }
      
      public function xiLingSure(param1:Object) : void
      {
         sendMessage("scene.soulHandler.confirmResetSoul",xiLingSureBack,param1);
      }
      
      private function xiLingSureBack(param1:Object) : void
      {
      }
      
      public function fenJie(param1:Object) : void
      {
         if(SecondPassWordCmd.doSecond("scene.soulHandler.discard",param1,fenJieBack))
         {
            sendMessage("scene.soulHandler.discard",fenJieBack,param1);
         }
      }
      
      private function fenJieBack(param1:Object) : void
      {
         var data:Object = param1;
         this.updateSaveData(data);
         setTimeout(function():void
         {
            facade.sendNotification("UPDATE_SOUL_AND_BAG",data.soul);
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s2",
            "effect":effectMc
         });
         facade.sendNotification("CMD_SHOW_ITEM",data);
      }
      
      public function chaiJie(param1:Object) : void
      {
         if(SecondPassWordCmd.doSecond("scene.soulHandler.discard",param1,chaiJieBack))
         {
            sendMessage("scene.soulHandler.discard",chaiJieBack,param1);
         }
      }
      
      private function chaiJieBack(param1:Object) : void
      {
         var data:Object = param1;
         this.updateSaveData(data);
         setTimeout(function():void
         {
            facade.sendNotification("UPDATE_SOUL_AND_BAG",data.soul);
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s1",
            "effect":effectMc
         });
      }
      
      public function compose(param1:Object) : void
      {
         sendMessage("scene.soulHandler.compose",composeBack,param1);
      }
      
      private function composeBack(param1:Object) : void
      {
         var data:Object = param1;
         this.updateSaveData(data);
         setTimeout(function():void
         {
            var _loc1_:ItemVo = new ItemVo();
            _loc1_.buildFromObject(data.soul);
            ClickRoleHead.playerInfo.soulBag.addItem(_loc1_);
            facade.sendNotification("UPDATE_VIEW");
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s3",
            "effect":effectMc
         });
      }
      
      public function composeFb(param1:Object) : void
      {
         if(SecondPassWordCmd.doSecond("scene.soulHandler.compose_fb",param1,composeFbBack))
         {
            sendMessage("scene.soulHandler.compose_fb",composeFbBack,param1);
         }
      }
      
      private function composeFbBack(param1:Object) : void
      {
         var data:Object = param1;
         this.updateSaveData(data);
         setTimeout(function():void
         {
            facade.sendNotification("UPDATE_VIEW");
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s3",
            "effect":effectMc
         });
      }
      
      override public function updateSaveData(param1:Object) : void
      {
         facade.sendNotification("CMD_ADD_REMOVE_ITEM",param1);
         if(param1.hasOwnProperty("spirit"))
         {
            ClickRoleHead.playerInfo.spirit = param1.spirit;
         }
         if(param1.hasOwnProperty("gem"))
         {
            ClickRoleHead.playerInfo.pointTicket = param1.gem;
         }
      }
      
      public function soulBeadCompose(param1:Object) : void
      {
         sendMessage("scene.soulHandler.composeSoulBead",soulBeadComposeBack,param1);
      }
      
      public function soulBeadComposeBack(param1:Object) : void
      {
         var data:Object = param1;
         setTimeout(function():void
         {
            updateSaveData(data);
            facade.sendNotification("UPDATE_VIEW",1);
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s3",
            "effect":effectMc
         });
      }
      
      public function soulBeadResolve(param1:Object) : void
      {
         if(SecondPassWordCmd.doSecond("scene.soulHandler.resolveSoulBead",param1,soulBeadResolveBack))
         {
            sendMessage("scene.soulHandler.resolveSoulBead",soulBeadResolveBack,param1);
         }
      }
      
      private function soulBeadResolveBack(param1:Object) : void
      {
         var data:Object = param1;
         setTimeout(function():void
         {
            updateSaveData(data);
            facade.sendNotification("UPDATE_VIEW");
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s2",
            "effect":effectMc
         });
      }
      
      public function soulBeadChange(param1:Object) : void
      {
         sendMessage("scene.soulHandler.exchangeSoulBead",soulBeadChangeBack,param1);
      }
      
      private function soulBeadChangeBack(param1:Object) : void
      {
         var data:Object = param1;
         setTimeout(function():void
         {
            updateSaveData(data);
            facade.sendNotification("UPDATE_VIEW");
         },timeNum);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s6",
            "effect":effectMc
         });
      }
      
      public function soulBeadUp(param1:Object) : void
      {
         sendMessage("scene.soulHandler.inlay",soulBeadUpBack,param1);
      }
      
      private function soulBeadUpBack(param1:Object) : void
      {
         soulBeadToBag(param1,-1);
         facade.sendNotification("UPDATE_VIEW",param1.soul);
         BuffSceneManager.getIns().updateBuff(param1);
      }
      
      public function soulBeadDown(param1:Object) : void
      {
         sendMessage("scene.soulHandler.uninlay",soulBeadDownBack,param1);
      }
      
      private function soulBeadDownBack(param1:Object) : void
      {
         soulBeadToBag(param1,1);
         facade.sendNotification("UPDATE_VIEW",param1.soul);
         BuffSceneManager.getIns().updateBuff(param1);
      }
      
      private function soulBeadToBag(param1:*, param2:*) : void
      {
         var _loc3_:Number = Number(param1.beadId);
         if(param2 == 1)
         {
            ClickRoleHead.playerInfo.soulBeadBag.addItemById(_loc3_,1);
         }
         else
         {
            ClickRoleHead.playerInfo.soulBeadBag.removeItemById(_loc3_,1);
         }
      }
   }
}

