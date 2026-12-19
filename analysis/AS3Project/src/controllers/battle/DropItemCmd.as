package controllers.battle
{
   import com.game.utils.Vector2D;
   import controllers.UICommnd;
   import flash.geom.Point;
   import models.GameData;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.DropVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.container.BattleMap;
   import viewers.entitys.others.DropEntity;
   import viewers.entitys.others.FlyItemEntity;
   
   public class DropItemCmd extends UICommnd
   {
      
      private var _hasBaoXian:Boolean;
      
      public function DropItemCmd()
      {
         super();
         "cmdDropItem";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc12_:DropVO = null;
         var _loc19_:int = 0;
         var _loc10_:Boolean = false;
         var _loc13_:FlyItemEntity = null;
         var _loc11_:Vector2D = null;
         var _loc9_:Point = null;
         var _loc25_:int = 0;
         var _loc7_:DropVO = null;
         var _loc22_:int = 0;
         var _loc21_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:FlyItemEntity = null;
         var _loc18_:int = 0;
         var _loc5_:DropEntity = null;
         var _loc15_:Vector2D = null;
         var _loc8_:int = 0;
         var _loc23_:PropVo = null;
         var _loc3_:Vector.<DropEntity> = undefined;
         var _loc26_:int = 0;
         var _loc24_:Vector.<DropVO> = param1.getBody().drops;
         var _loc4_:Vector2D = param1.getBody().pos;
         var _loc20_:Point = param1.getBody().gloPoint;
         var _loc6_:int = int(param1.getBody().isBoss);
         var _loc14_:Vector.<DropEntity> = new Vector.<DropEntity>();
         var _loc2_:Vector.<DropEntity> = new Vector.<DropEntity>();
         _loc19_ = 0;
         while(_loc19_ < _loc24_.length)
         {
            _loc12_ = _loc24_[_loc19_];
            if(_loc12_.getIsExp())
            {
               UserModelManager.getIns().addExp(_loc12_.num);
               BattleModelManager.getIns().pickDrop(_loc12_);
               facade.sendNotification(Const.CMD_HORSE_UPGRADE,_loc12_.num);
            }
            else if(_loc12_.getIsFu())
            {
               BattleModelManager.getIns().levelInfo.addFU(_loc12_.num);
            }
            else if(_loc12_.getIsShou())
            {
               BattleModelManager.getIns().levelInfo.addFU(_loc12_.num);
            }
            else
            {
               _loc10_ = false;
               if(_loc12_.isAutoPickup && _loc12_.getIsItem() && UserModelManager.getIns().getCurretPlayerInfo().getIsItemBgFull())
               {
                  _loc10_ = true;
               }
               else if(_loc12_.isAutoPickup && _loc12_.getIsEquip() && UserModelManager.getIns().getCurretPlayerInfo().getIsEquipBgFull())
               {
                  _loc10_ = true;
               }
               if(_loc12_.isAutoPickup && !_loc10_)
               {
                  _loc13_ = new FlyItemEntity();
                  _loc13_.drop(_loc12_);
                  _loc11_ = new Vector2D(_loc20_.x,_loc20_.y);
                  _loc13_.position = _loc11_;
                  _loc9_ = getBottomLayer().getBagPos();
                  getTopLayer().fly(_loc13_,_loc9_);
                  facade.sendNotification("cmdPickUpDropItem",[_loc13_,BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId),_loc12_]);
               }
               else if(_loc12_.getIsSpirit())
               {
                  BattleModelManager.getIns().pickDrop(_loc12_);
                  _loc25_ = 1;
                  if(_loc12_.num > 0)
                  {
                     _loc22_ = 3;
                     _loc21_ = 20;
                     if(_loc6_ == 1)
                     {
                        _loc22_ = 12;
                        _loc21_ = 60;
                     }
                     _loc16_ = 0;
                     while(_loc16_ < _loc22_)
                     {
                        _loc7_ = _loc12_.clone();
                        if(_loc16_ > 0)
                        {
                           _loc7_.num = 0;
                        }
                        _loc17_ = new FlyItemEntity();
                        _loc17_.drop(_loc7_);
                        _loc25_ = Math.random() > 0.5 ? -1 : 1;
                        _loc17_.position = new Vector2D(_loc4_.x + _loc25_ * _loc21_ * Math.random(),_loc4_.y + 100 + _loc25_ * _loc21_ * Math.random());
                        _loc17_.setLayerIndex(500);
                        BattleMap.Ins.addChild1(_loc17_.display,false);
                        _loc17_.follow(BattleMap.Ins.player1);
                        _loc16_++;
                     }
                     if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2 && BattleMap.Ins.player2)
                     {
                        _loc18_ = 0;
                        while(_loc18_ < _loc22_)
                        {
                           _loc7_ = _loc12_.clone();
                           if(_loc18_ > 0)
                           {
                              _loc7_.num = 0;
                           }
                           _loc17_ = new FlyItemEntity();
                           _loc17_.drop(_loc7_);
                           _loc25_ = Math.random() > 0.5 ? -1 : 1;
                           _loc17_.position = new Vector2D(_loc4_.x + _loc25_ * _loc21_ * Math.random(),_loc4_.y + 100 + _loc25_ * _loc21_ * Math.random());
                           _loc17_.setLayerIndex(500);
                           BattleMap.Ins.addChild1(_loc17_.display,false);
                           _loc17_.follow(BattleMap.Ins.player2);
                           _loc18_++;
                        }
                     }
                  }
               }
               else
               {
                  _loc5_ = new DropEntity();
                  _loc15_ = _loc4_.clone();
                  _loc4_ = _loc4_.clone();
                  _loc8_ = 1;
                  if(Math.random() < 0.5)
                  {
                     _loc8_ = -1;
                  }
                  if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isSeaWar())
                  {
                     _loc4_.y += 70;
                  }
                  else if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isSkyWar())
                  {
                     _loc5_.addSkill = true;
                  }
                  else if(!(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isNianShou()))
                  {
                     _loc4_.x += Math.random() * 10 * _loc8_;
                     _loc4_.y -= Math.random() * 20;
                  }
                  if(param1.getBody().charID == 3712)
                  {
                     _loc5_.setGravity(0);
                     _loc4_.x = _loc15_.x;
                     _loc4_.y = _loc15_.y + 60;
                  }
                  if(false && (GameData.uid == 100 || GameData.uid == 682337385))
                  {
                     _loc4_.x += Math.random() * 110 * _loc8_;
                  }
                  _loc5_.position = _loc4_;
                  _loc5_.drop(_loc12_);
                  getBattleMap().addDropEntity(_loc5_);
                  if(param1.getBody().charID == 3712)
                  {
                     _loc5_.display.parent.addChild(_loc5_.display);
                     _loc4_.x = _loc15_.x;
                     _loc4_.y = _loc15_.y + 60;
                  }
                  BattleModelManager.getIns().addDropItems(_loc5_);
                  if(_loc5_.drovo.getIsItem())
                  {
                     _loc23_ = ItemVoManager.getIns().getPropVoById(_loc12_.id);
                     if(_loc23_ && _loc23_.isUse == 2)
                     {
                        _hasBaoXian = true;
                     }
                  }
                  if(_loc12_.getIsLuX() == false)
                  {
                     if(_loc12_.getIsItem() || _loc12_.getIsEquip() || _loc12_.getIsFeather() || _loc12_.getIsSoul())
                     {
                        _loc14_.push(_loc5_);
                     }
                  }
               }
            }
            _loc19_++;
         }
         if(_hasBaoXian)
         {
            _loc3_ = _loc14_.concat();
            _loc26_ = 0;
            while(_loc26_ < _loc14_.length)
            {
               _loc14_[_loc26_].AllPick = _loc14_;
               _loc14_[_loc26_].tempallPick = _loc3_;
               _loc26_++;
            }
         }
         facade.sendNotification("nfPlayerInfoChange",UserModelManager.getIns().playerUserVo1);
         facade.sendNotification("nfPlayerInfoChange",UserModelManager.getIns().playerUserVo2);
      }
   }
}

