package controllers
{
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.man.PlayerEntity;
   
   public class OnUseItemCmd extends SimpleCommand
   {
      
      public function OnUseItemCmd()
      {
         super();
         "onUseItem";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ResourceVO = null;
         var _loc8_:String = null;
         var _loc9_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc13_:int = 0;
         var _loc14_:UserVO = null;
         var _loc15_:PlayerEntity = null;
         var _loc16_:Array = null;
         var _loc11_:int = 0;
         var _loc7_:MonsterConfigVO = null;
         var _loc3_:UserVO = null;
         var _loc10_:Vector2D = null;
         var _loc12_:int = int(param1.getBody().itemId);
         var _loc5_:PropVo = ItemVoManager.getIns().getPropVoById(_loc12_);
         if(_loc5_.propType == 76)
         {
            _loc2_ = ResourceManager.getIns().getResourcesByID(_loc5_.resourceId);
            _loc8_ = AssetsURL.getAssetsUrl(_loc2_.battle);
            _loc9_ = 200 + Math.random() * 500;
            _loc6_ = 200 + Math.random() * 200;
            facade.sendNotification("playAnimation",{
               "url":_loc8_,
               "className":"eff",
               "x":_loc9_,
               "y":_loc6_
            });
         }
         if(_loc5_.propType == 27)
         {
            _loc13_ = int(param1.getBody().data.pNum);
            _loc14_ = UserModelManager.getIns().playerUserVo1;
            if(_loc13_ == 2)
            {
               _loc14_ = UserModelManager.getIns().playerUserVo2;
            }
            _loc15_ = BattleModelManager.getIns().getPlayerByEntityId(_loc14_.entitieId) as PlayerEntity;
            _loc16_ = _loc5_.attributeT1.split(";");
            _loc11_ = 0;
            while(_loc11_ < _loc16_.length)
            {
               _loc7_ = ManModelManager.getIns().getManById(_loc16_[_loc11_],"monster") as MonsterConfigVO;
               _loc7_.clone();
               _loc3_ = UserVO.buildFrom(_loc7_);
               _loc3_.type = _loc7_.getType();
               _loc3_.charID = _loc7_.id;
               _loc3_.configVo = _loc7_;
               _loc3_.campId = _loc14_.campId;
               _loc10_ = _loc15_.position.clone();
               _loc10_.y = _loc10_.y - 30;
               facade.sendNotification("addMonster",{
                  "userVo":_loc3_,
                  "pos":_loc10_,
                  "birthId":-1,
                  "parent":null,
                  "scaleX":_loc15_.direction
               });
               _loc11_++;
            }
         }
         var _loc4_:Object = param1.getBody().data;
         if(_loc4_ && _loc4_.hasOwnProperty("buffs"))
         {
            BuffSceneManager.getIns().updateBattle(_loc4_);
         }
      }
   }
}

