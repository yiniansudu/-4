package controllers.battle
{
   import com.game.net.AssetManager;
   import flash.events.Event;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.KeySetVO;
   import models.vo.MonsterConfigVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   import viewers.container.CatchPetBattleMap;
   
   public class CatchPetCmd extends SimpleCommand
   {
      
      public static var CATCH_ANI_COMPLETE:Boolean = false;
      
      public static var ANI:AnimationMovieclip;
      
      private var ivo:ItemVo;
      
      private var uvo:UserVO;
      
      public function CatchPetCmd()
      {
         super();
         "cmdCatchPet";
      }
      
      override public function execute(param1:INotification) : void
      {
         uvo = param1.getBody().user;
         var _loc8_:int = int(param1.getBody().key);
         var _loc9_:Point = param1.getBody().pos;
         var _loc6_:int = int(param1.getBody().dir);
         var _loc5_:CatchPetBattleMap = BattleMap.Ins as CatchPetBattleMap;
         if(_loc5_.getDisByEntity(uvo.entitieId) == false)
         {
            uvo.isCatchingPet = false;
            return;
         }
         var _loc4_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemByPropType(56);
         var _loc3_:int = int(KeySetVO["SKILL_KEY" + uvo.ps].indexOf(_loc8_));
         if(_loc3_ == -1)
         {
            uvo.isCatchingPet = false;
            return;
         }
         if(_loc4_.length <= _loc3_ || _loc4_.length == 0)
         {
            CreateComponent.createAutoWarnBar("",3,65);
            uvo.isCatchingPet = false;
            return;
         }
         ivo = _loc4_[_loc3_];
         var _loc7_:int = ItemVoManager.getIns().getPropQuality(ivo.id);
         var _loc2_:Class = AssetManager.getIns().getClass("mission","catchPetAni" + _loc7_);
         ANI = new AnimationMovieclip(_loc2_,false);
         ANI.addEventListener("complete",onAniComplete);
         ANI.x = _loc9_.x;
         ANI.y = _loc9_.y - 70;
         ANI.scaleX = _loc6_;
         BattleMap.Ins.tipsprite.addChild(ANI);
      }
      
      protected function onAniComplete(param1:Event) : void
      {
         var _loc2_:CatchPetBattleMap = null;
         var _loc4_:String = null;
         var _loc3_:RequestVO = null;
         CATCH_ANI_COMPLETE = true;
         if(uvo.isCatchingPet)
         {
            _loc2_ = BattleMap.Ins as CatchPetBattleMap;
            _loc4_ = "scene.animalHandler.catchPet";
            _loc3_ = new RequestVO(_loc4_,{
               "cType":2,
               "copyId":BattleModelManager.getIns().levelInfo.id,
               "itemId":ivo.id,
               "pId":MonsterConfigVO(_loc2_.pet.manConfigVo).petId
            });
            _loc3_.callBackFunc = onComplete;
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
      }
      
      private function onComplete(param1:Object) : void
      {
         uvo.isCatchingPet = false;
         facade.sendNotification("CMD_CATCH_PET_COMPLETE",param1);
         BattleMap.Ins.completeCatch(2,param1.hasOwnProperty("pet") ? 1 : 0);
      }
   }
}

