package controllers.battle
{
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import controllers.UICommnd;
   import flash.geom.Point;
   import models.configs.ShipEquConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.BuffVO;
   import models.vo.DropVO;
   import models.vo.RequestVO;
   import models.vo.ResourceVO;
   import models.vo.ShipVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   import viewers.container.NianshouABattleMap;
   import viewers.container.NianshouBBattleMap;
   import viewers.container.uis.RoleInfoViewerMediator;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.others.DropEntity;
   import viewers.entitys.others.FlyItemEntity;
   
   public class PickUpDropItemCmd extends UICommnd
   {
      
      public function PickUpDropItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PropVo = null;
         var _loc22_:ResourceVO = null;
         var _loc26_:String = null;
         var _loc15_:Class = null;
         var _loc21_:AnimationMovieclip = null;
         var _loc25_:BuffVO = null;
         var _loc5_:Boolean = false;
         var _loc3_:PropVo = null;
         var _loc10_:Point = null;
         var _loc6_:ItemVo = null;
         var _loc24_:PropVo = null;
         var _loc20_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc8_:ShipEquConfigVO = null;
         var _loc12_:RoleInfoViewerMediator = null;
         var _loc11_:BagVO = null;
         var _loc19_:int = 0;
         _loc2_ = null;
         var _loc17_:FlyItemEntity = null;
         var _loc13_:Point = null;
         var _loc14_:Vector2D = null;
         var _loc7_:DropEntity = param1.getBody()[0] as DropEntity;
         var _loc23_:DropVO = param1.getBody()[2] as DropVO;
         var _loc9_:RoleEntity = param1.getBody()[1] as RoleEntity;
         if(_loc23_ && _loc23_.getIsXP())
         {
            _loc9_.userVo.updateXP(_loc23_.num);
            return;
         }
         if(_loc23_ && _loc23_.getIsReFatigue())
         {
            _loc9_.userVo.addReFatigue(_loc23_.num);
            return;
         }
         if(_loc23_ && _loc23_.getIsAddSpeed())
         {
            EventManager.emit("onPickAddSpeed",_loc23_.num);
            _loc9_.pickAddSpeed(_loc23_.num);
            _loc9_.addWalkVelocity(_loc9_.getPickAddSpeed(),0);
            _loc9_.addRunVelocity(_loc9_.getPickAddSpeed(),0);
            return;
         }
         if(_loc23_ && _loc23_.getIsAddSkill())
         {
            _loc2_ = ItemVoManager.getIns().getPropVoById(_loc7_.drovo.id);
            _loc22_ = ResourceManager.getIns().getResourcesByID(_loc2_.resourceId);
            _loc26_ = _loc22_.normal;
            _loc26_ = AssetsURL.getPropUrl(_loc26_);
            _loc15_ = AssetManager.getIns().getClass(_loc26_,"dead");
            if(_loc15_)
            {
               _loc21_ = new AnimationMovieclip(_loc15_,false);
               addChild(_loc21_);
               _loc21_.x = _loc9_.position.x;
               _loc21_.y = _loc9_.position.y;
            }
            _loc25_ = new BuffVO();
            _loc25_.config = BuffModelManager.getIns().getBuffById(_loc2_.buffId);
            _loc25_.level = 1;
            _loc25_.targetId = _loc9_.userVo.entitieId;
            _loc25_.userVo = _loc9_.userVo;
            _loc25_.totalTime = _loc25_.config.time;
            _loc25_.interval = _loc25_.config.interval;
            _loc25_.children = [];
            facade.sendNotification("cmdBuffAdd",_loc25_);
            return;
         }
         if(_loc7_.drovo.getIsItem())
         {
            _loc3_ = ItemVoManager.getIns().getPropVoById(_loc7_.drovo.id);
            if(_loc3_ && _loc3_.propType == 20)
            {
               _loc5_ = true;
            }
         }
         if(_loc7_.drovo.getIsItem() && _loc5_ == false && UserModelManager.getIns().getCurretPlayerInfo().getIsItemBgFull())
         {
            return;
         }
         if(_loc7_.drovo.getIsEquip() && UserModelManager.getIns().getCurretPlayerInfo().getIsEquipBgFull())
         {
            return;
         }
         if(_loc7_.drovo.getIsFeather() && UserModelManager.getIns().getCurretPlayerInfo().getIsFeatherBgFull())
         {
            return;
         }
         if(_loc7_.drovo.getIsSoul() && UserModelManager.getIns().getCurretPlayerInfo().getIsSoulBgFull())
         {
            return;
         }
         if(_loc23_.getIsLuX())
         {
            return;
         }
         var _loc18_:String = ResourceManager.getIns().getAssetURLByName("sound");
         var _loc4_:String = "pickup";
         MusicManager.getIns().playSoundEffect(_loc18_,_loc4_);
         "cmdPickUpDropItem";
         if(!_loc7_)
         {
            if(_loc23_.getIsXP())
            {
               _loc9_.userVo.updateXP(_loc23_.num);
            }
            return;
         }
         _loc10_ = getBottomLayer().getBagPos();
         if(_loc7_.drovo.getIsItem() || _loc7_.drovo.getIsFeather())
         {
            _loc6_ = new ItemVo();
            _loc6_.id = _loc7_.drovo.id;
            _loc6_.count = _loc7_.drovo.num;
            _loc24_ = ItemVoManager.getIns().getPropVoById(_loc6_.id);
            if(_loc24_ && _loc24_.propType == 20)
            {
               if(_loc24_.attributeT1 == "hpMax")
               {
                  _loc20_ = _loc24_.attributV1 * _loc9_.userVo.hpMax;
                  if(_loc9_.userVo.getEquSkillByTan())
                  {
                     _loc20_ += _loc9_.userVo.getEquSkillByTanHp(_loc24_.attributV1);
                  }
                  _loc9_.userVo.updateHP(_loc20_,true);
                  _loc6_ = null;
               }
               else if(_loc24_.attributeT1 == "mpMax")
               {
                  _loc16_ = _loc24_.attributV1 * _loc9_.userVo.mpMax;
                  if(_loc9_.userVo.getEquSkillByTan())
                  {
                     _loc16_ += _loc9_.userVo.getEquSkillByTanMP(_loc24_.attributV1);
                  }
                  _loc9_.userVo.updateMp(_loc16_,true);
                  _loc6_ = null;
               }
               else if(_loc24_.attributeT1 == "buff")
               {
                  BuffModelManager.getIns().createBuff([_loc24_.attributV1],null,1,_loc9_.userVo);
                  _loc6_ = null;
               }
               else if(isNaN(_loc24_.shipEquId) == false && _loc24_.shipEquId > 0)
               {
                  _loc8_ = ItemVoManager.getIns().getShipEquById(_loc24_.shipEquId);
                  ShipVO(_loc9_.userVo).addPart(_loc8_);
                  facade.sendNotification("nfAddShipEqu",_loc8_);
                  if(_loc9_)
                  {
                     _loc9_.updateWalkSpeed(_loc9_.userVo.walkSpeed);
                  }
                  _loc6_ = null;
               }
               _loc12_ = facade.retrieveMediator(RoleInfoViewerMediator["NAME" + _loc9_.userVo.ps]) as RoleInfoViewerMediator;
               _loc10_ = null;
            }
            if(_loc24_ && _loc24_.isUse == 2)
            {
               BattleModelManager.getIns().addDropBaoXian({
                  "item":_loc24_,
                  "pNum":_loc9_.userVo.ps
               });
            }
         }
         else if(_loc7_.drovo.getIsEquip())
         {
            _loc6_ = _loc7_.drovo.itemvo;
         }
         else if(_loc7_.drovo.getIsSoul())
         {
            _loc6_ = _loc7_.drovo.soulItemvo;
         }
         if(_loc6_)
         {
            BattleModelManager.getIns().pickDrop(_loc23_);
            _loc6_.isNew = true;
            if(_loc24_ && _loc24_.isUse == 2)
            {
               _loc11_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag;
               if(_loc11_.itemCount - 1 == _loc11_.itemVos.length)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().addBagItemByVo(_loc6_);
               }
            }
            else
            {
               UserModelManager.getIns().getCurretPlayerInfo().addBagItemByVo(_loc6_);
            }
         }
         if(_loc7_.AllPick)
         {
            _loc7_.tempallPick.pop();
            if(_loc7_.tempallPick.length == 0)
            {
               _loc19_ = 0;
               while(_loc19_ < _loc7_.AllPick.length)
               {
                  _loc2_ = null;
                  if(_loc7_.AllPick[_loc19_].drovo.getIsItem())
                  {
                     _loc2_ = ItemVoManager.getIns().getPropVoById(_loc7_.AllPick[_loc19_].drovo.id);
                  }
                  if(_loc2_ && _loc2_.isUse == 2)
                  {
                     facade.sendNotification("PICK_UP_BATTLE_BOX",{
                        "item":_loc2_,
                        "pNum":_loc9_.userVo.ps
                     });
                     break;
                  }
                  _loc19_++;
               }
            }
         }
         if(_loc24_ && _loc24_.isUse == 2)
         {
            return;
         }
         if(_loc10_)
         {
            _loc17_ = new FlyItemEntity();
            _loc17_.drop(_loc7_.drovo);
            _loc13_ = _loc7_.display.localToGlobal(new Point());
            _loc14_ = new Vector2D(_loc13_.x,_loc13_.y);
            _loc17_.position = _loc14_;
            getTopLayer().fly(_loc17_,_loc10_);
         }
         if(BattleMap.Ins && (BattleMap.Ins is NianshouABattleMap || BattleMap.Ins is NianshouBBattleMap))
         {
            this.pickSync();
            BattleModelManager.getIns().clearPick();
         }
      }
      
      private function pickSync() : void
      {
         var _loc2_:Object = BattleModelManager.getIns().getFinishCopyToServer(false);
         if(!_loc2_)
         {
            _loc2_ = {};
         }
         else
         {
            _loc2_ = JSON.parse(JSON.stringify(_loc2_));
         }
         var _loc1_:int = int(_loc2_.completed);
         if(_loc2_.mobIds.length == 0 && _loc2_.pickItems.length == 0)
         {
            return;
         }
         var _loc3_:RequestVO = new RequestVO("scene.copyHandler.syncDropInfo1",_loc2_);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
   }
}

