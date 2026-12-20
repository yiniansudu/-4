package modules.backPack
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BuffSceneManager;
   import models.managers.LevelModelManager;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.HorseConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.backPack.model.BackpackModelManager;
   import modules.backPack.view.AKeySaleMediator;
   import modules.backPack.view.RenewMediator;
   import modules.backPack.view.SelectPropBoxMediator;
   import modules.backPack.view.SelectUserMediator;
   import modules.backPack.view.SelectYiPanMediator;
   import modules.backPack.view.SoulBodyMediator;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.title.controller.TitleAllCollectCmd;
   import modules.title.model.TitleModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropType;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BackPackMediator extends MediatorBasic
   {
      
      private var _viewer:BackPackModule;
      
      private var sameName:int = 130200001;
      
      public function BackPackMediator(param1:String = null, param2:Object = null)
      {
         NAME = "BackPackMediator";
         super(NAME,param2);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "REFRESH_BAG":
               _viewer.updateBag();
               _viewer.setAttribute();
               break;
            case "OPEN_BOX_COMPLETE":
               backFunUse(param1.getBody());
               break;
            case "nfPlayerInfoChange":
               _viewer.updateHead();
               break;
            case "UPDATE_ALL_TITLE":
               if(TitleModelManager.getIns().checkAllTitleIsOpen())
               {
                  _viewer.showTitleBtnLight();
               }
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               if(_loc2_.hasOwnProperty("type"))
               {
                  _loc3_ = new RequestVO(_loc2_.type,_loc2_,_loc2_.backFun);
                  facade.sendNotification("cmdRequestServer",_loc3_);
               }
               break;
            case "PUT_DOWN_SOUL":
               this.backFunUnfix(param1.getBody());
               break;
            case "UPDATE_ITEM_BAG":
               if(_viewer.parent)
               {
                  _viewer.updateBag();
                  _viewer.updateSprite();
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["REFRESH_BAG","OPEN_BOX_COMPLETE","nfPlayerInfoChange","UPDATE_ALL_TITLE","NF_SECOND_PASSWORD_COMPLETE","PUT_DOWN_SOUL","UPDATE_ITEM_BAG"];
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new AKeySaleMediator("AKEYSALE_MEDIATOR",_viewer));
         facade.registerMediator(new SelectUserMediator("SELECT_USER_MEDIATOR",_viewer));
         facade.registerMediator(new RenewMediator("RENEW_MEDIATOR",_viewer));
         facade.registerMediator(new SelectPropBoxMediator("SELECT_PROP_BOX_MEDIATOR",_viewer));
         facade.registerMediator(new SoulBodyMediator("SOUL_BODY_MEDIATOR",_viewer,"backpack"));
         facade.registerMediator(new SelectYiPanMediator("SELECT_YIPAN_MEDIATOR",_viewer,"backpack"));
         facade.registerCommand("TITLE_ALL_COLLECT",TitleAllCollectCmd);
         facade.sendNotification("TITLE_ALL_COLLECT");
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as BackPackModule;
         super.onRegister();
         _viewer.backFunction = backFunction;
         _viewer.backRoleChangeFun = devLocal_backRoleChangeFun;
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_yjmc").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ck").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cb").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_yp").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_wardRobe").addEventListener("click",onSendMessage);
         if(LevelModelManager.getIns().getLevelByID(2022).passNum > 0)
         {
            _viewer.getBtn("btn_ck").visible = true;
         }
         else
         {
            _viewer.getBtn("btn_ck").visible = false;
         }
      }
      
      private function delayRemove() : void
      {
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               facade.removeMediator(NAME);
            };
         })(),100);
      }
      
      private function backFunction(param1:Object) : void
      {
         var rvo:RequestVO;
         var pNum:int;
         var proxy:RequestProxy;
         var backFun:Function;
         var param:Object;
         var itemVo:ItemVo;
         var data:Object = param1;
         if(data == "title")
         {
            removeMySelf();
            setTimeout((function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  facade.sendNotification("CMD_CREATE_TITLE");
               };
            })(),100);
            return;
         }
         pNum = UserModelManager.getIns().getCurretPlayerInfo().pNum;
         proxy = new RequestProxy();
         if(data.type == "batchUse")
         {
            if(DirectItemUse.supports(data.vo))
            {
               facade.sendNotification("CMD_CREATE_MODULE",{"prop":data.vo,"useOne":useOneForBatch},"batch");
            }
            return;
         }
         if(data.type == "openModule")
         {
            facade.sendNotification("OPEN_MODULE",data.vo);
            delayRemove();
            return;
         }
         if(data.way == 1)
         {
            if(data.type == "scene.playerHandler.useItem1")
            {
               if(data.propType == 27)
               {
                  if(GameData.playerIsInTown)
                  {
                     CreateComponent.createAutoWarnBar("只能在副本中使用");
                     return;
                  }
               }
               if(data.propType == 99 || data.propType == 49)
               {
                  if(UserModelManager.getIns().getCurretPlayerInfo().p2)
                  {
                     facade.sendNotification("OPEN_SELECT_USER",data);
                     return;
                  }
               }
               if(data.propType == 95)
               {
                  itemVo = new ItemVo(data.itemId);
                  facade.sendNotification("OPEN_SELECT_YIPAN",itemVo);
                  return;
               }
               if(data.propType == 96)
               {
                  itemVo = new ItemVo(data.itemId);
                  facade.sendNotification("OPEN_SELECT_PROP_BOX",itemVo);
                  return;
               }
               if(data.propType == 75)
               {
                  proxy.openModule("warehouse");
                  delayRemove();
                  return;
               }
               if(PropType.isHorsePropTpye(data.propType))
               {
                  facade.sendNotification("CMD_CREATE_HORSE","feed");
                  delayRemove();
                  return;
               }
               if(37 == data.propType)
               {
                  facade.sendNotification("CMD_CREATE_HORSE");
                  delayRemove();
                  return;
               }
               if(PropType.isPetFeedTpye(data.propType))
               {
                  facade.sendNotification("CMD_CREATE_PET","feed");
                  delayRemove();
                  return;
               }
               if(PropType.isPetFosterTpye(data.propType))
               {
                  facade.sendNotification("CMD_CREATE_PET","foster");
                  delayRemove();
                  return;
               }
               if(PropType.isPetSkillPropTpye(data.propType))
               {
                  facade.sendNotification("CMD_CREATE_PET","skill");
                  delayRemove();
                  return;
               }
               if(data.propType == 50)
               {
                  facade.sendNotification("CMD_CREATE_MAGICWEAPON");
                  delayRemove();
                  return;
               }
               if(data.propType == 8)
               {
                  facade.sendNotification("CMD_CREATE_SKILL");
                  delayRemove();
                  return;
               }
               if(data.propType == 19)
               {
                  facade.sendNotification("CMD_CREATE_REFINE",2);
                  delayRemove();
                  return;
               }
               if(data.propType == 44)
               {
                  facade.sendNotification("CMD_CREATE_TITLE",data.itemId);
                  removeMySelf();
                  return;
               }
               if(PropType.isWingPropTpye(data.propType))
               {
                  facade.sendNotification("CMD_CREATE_WING",data);
                  removeMySelf();
                  return;
               }
               if(data.propType == 29)
               {
                  facade.sendNotification("CMD_CREATE_BLESS",data.itemId);
                  removeMySelf();
                  return;
               }
               param = {
                  "itemId":data.itemId,
                  "pNum":pNum
               };
               backFun = backFunUse;
            }
            else if(data.type == "scene.playerHandler.sellItem")
            {
               param = {
                  "itemId":data.itemId,
                  "entityId":data.entityId
               };
               param.bagType = _viewer.tabbarIndex;
               backFun = backFunSell;
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
               {
                  if(data.isWarn || param.bagType == 1 || param.bagType == 2)
                  {
                     param.backFun = backFun;
                     param.type = data.type;
                     facade.sendNotification("CMD_SECOND_PASSWORD",param,"input");
                     return;
                  }
               }
            }
            else if(data.type == "scene.equipHandler.equip1")
            {
               if(isBuffCanDoEquip)
               {
                  return;
               }
               if(data.equType == 1)
               {
                  facade.sendNotification("CMD_CREATE_HORSE","equip");
                  setTimeout((function():*
                  {
                     var delay:Function;
                     return delay = function():void
                     {
                        facade.removeMediator(NAME);
                     };
                  })(),100);
                  return;
               }
               if(data.equType == 2)
               {
                  facade.sendNotification("CMD_CREATE_PET","equip");
                  setTimeout((function():*
                  {
                     var delay:Function;
                     return delay = function():void
                     {
                        facade.removeMediator(NAME);
                     };
                  })(),100);
                  return;
               }
               if(!checkMagicweaponCD(pNum,data.part,false))
               {
                  return;
               }
               param = {
                  "entityId":data.entityId,
                  "pNum":pNum
               };
               backFun = backFunPuton;
            }
            else if(data.type == "scene.equipHandler.unEquip1")
            {
               if(isBuffCanDoEquip)
               {
                  return;
               }
               if(!checkMagicweaponCD(pNum,data.part,true))
               {
                  return;
               }
               param = {
                  "part":data.part,
                  "itemId":data.itemId,
                  "putInBag":"yes",
                  "pNum":pNum
               };
               backFun = backFunUnfix;
            }
            else if(data.type == "scene.equipHandler.isShowFashion")
            {
               param = {"showFashion":data.showFashion};
               param.pNum = UserModelManager.getIns().getCurretPlayerInfo().pNum;
               backFun = backShowFashion;
            }
            else if(data.type == "scene.playerHandler.openBagCount")
            {
               if(_viewer.isSoulBag)
               {
                  data.type = "scene.playerHandler.openSoulBagCount";
               }
               param = {"num":data.num};
               backFun = backOpenBag;
            }
            if(data.propType == 27)
            {
               facade.sendNotification("cmdUseSummonItem",param);
               return;
            }
            if(data.type == "scene.playerHandler.useItem1")
            {
               facade.sendNotification("CMD_USE_ITEM",{
                  "type":data.type,
                  "propType":data.propType,
                  "param":param,
                  "callBack":backFun
               });
            }
            else
            {
               rvo = new RequestVO(data.type,param,backFun);
               facade.sendNotification("cmdRequestServer",rvo);
            }
         }
         else if(data.way == 2)
         {
            facade.sendNotification("OPEN_RENEW",data.vo);
         }
         else if(data.way == 3)
         {
            data.pNum = pNum;
            facade.sendNotification("cmdChnageProfession",data);
         }
         else if(data.way == 4)
         {
            param = {"eId":data.eId};
            if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
            {
               if(data.isWarn)
               {
                  param.backFun = backFunFenJie;
                  param.type = data.type;
                  facade.sendNotification("CMD_SECOND_PASSWORD",param,"input");
                  return;
               }
            }
            rvo = new RequestVO(data.type,param,backFunFenJie);
            facade.sendNotification("cmdRequestServer",rvo);
         }
      }
      
      private function devLocal_backRoleChangeFun(param1:int) : void
      {
         facade.sendNotification("CHANGE_ROLE_HEAD",param1);
      }
      
      private function get isBuffCanDoEquip() : Boolean
      {
         var _loc1_:UserVO = UserModelManager.getIns().getCurretPlayerInfo().p1;
         return _loc1_.buff_cannot_equip != null;
      }
      
      private function checkMagicweaponCD(param1:int, param2:String, param3:Boolean) : Boolean
      {
         var _loc5_:UserVO = null;
         var _loc4_:Boolean = false;
         if(GameData.playerIsInTown == false)
         {
            if(!BackpackModelManager.getIns().checkSoulUpDown(param2))
            {
               return false;
            }
            if(param1 == 1)
            {
               _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().p1.getCurrentUVO();
               if(param2 == "amulet" && _loc5_.magicWeapon && !_loc5_.magicWeapon.getCanReplace())
               {
                  CreateComponent.createAutoWarnBar("",3,7);
                  return false;
               }
               if(param2 == "amulet" && _loc5_.magicWeapon)
               {
                  _loc5_.magicWeapon.isPutDown = param3;
               }
               return true;
            }
            _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().p2.getCurrentUVO();
            if(param2 == "amulet" && _loc5_.magicWeapon && !_loc5_.magicWeapon.getCanReplace())
            {
               CreateComponent.createAutoWarnBar("",3,7);
               return false;
            }
            if(param2 == "amulet" && _loc5_.magicWeapon)
            {
               _loc5_.magicWeapon.isPutDown = param3;
            }
            return true;
         }
         return true;
      }
      
      private function useOneForBatch(prop:PropVo, playerNum:int, done:Function) : void
      {
         var player:Object = UserModelManager.getIns().getCurretPlayerInfo();
         if(facade.retrieveMediator(NAME) != this || !_viewer.stage || !DirectItemUse.supports(prop) ||
            player.pNum != playerNum || player.itemsBag.getItemNumById(prop.id) < 1)
         {
            done(null);
            return;
         }
         var request:RequestVO = new RequestVO("scene.playerHandler.useItem1",
            {"itemId":prop.id,"pNum":playerNum},function(result:Object):void
            {
               done(applyItemUse(result,true));
            });
         request.allwayCallBack = function(error:Object):void { done(null); };
         facade.sendNotification("cmdRequestServer",request);
      }

      private function backFunUse(param1:Object) : void
      {
         applyItemUse(param1,false);
      }

      private function applyItemUse(param1:Object, batchUse:Boolean) : String
      {
         var _loc3_:Object = null;
         trace("使用成功",param1.itemId);
         if(NewGuidManager.getIns().isVer2 && param1.itemId == 198000001)
         {
            _loc3_ = NewGuidManager.getIns().getCurr();
            if(_loc3_ && _loc3_.id == 62)
            {
               NewGuidManager.getIns().finish(6);
               NewGuidManager.getIns().next();
            }
         }
         var _loc2_:int = int(param1.pNum);
         updateBackground(2,param1.itemId,1,_loc2_);
         var result:String = checkIsOpenBox(param1,batchUse);
         if(_viewer.stage)
         {
            _viewer.updateBag();
         }
         facade.sendNotification("onUseItem",{
            "itemId":param1.itemId,
            "data":param1
         });
         return result;
      }
      
      private function checkIsOpenBox(param1:Object, batchUse:Boolean) : String
      {
         var _loc5_:UpdateVo = null;
         var _loc6_:int = 0;
         var _loc13_:HorseConfigVO = null;
         var _loc9_:PetConfigVO = null;
         var _loc4_:Number = NaN;
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:Object = null;
         var _loc11_:Vector.<UpdateVo> = new Vector.<UpdateVo>();
         if(param1["items"] && param1["items"].length)
         {
            _loc6_ = 0;
            while(_loc6_ < param1["items"].length)
            {
               _loc5_ = new UpdateVo();
               _loc5_.itemVo = new ItemVo();
               _loc5_.itemVo.buildFromObject(param1["items"][_loc6_]);
               _loc5_.type = 0;
               _loc11_.push(_loc5_);
               _loc6_++;
            }
         }
         if(param1["equips"] && param1["equips"].length)
         {
            _loc6_ = 0;
            while(_loc6_ < param1["equips"].length)
            {
               _loc5_ = new UpdateVo();
               _loc5_.itemVo = new ItemVo();
               _loc5_.itemVo.buildFromObject(param1["equips"][_loc6_]);
               _loc5_.type = 0;
               _loc11_.push(_loc5_);
               _loc6_++;
            }
         }
         if(param1["fashions"] && param1["fashions"].length)
         {
            _loc6_ = 0;
            while(_loc6_ < param1["fashions"].length)
            {
               _loc5_ = new UpdateVo();
               _loc5_.itemVo = new ItemVo();
               _loc5_.itemVo.buildFromObject(param1["fashions"][_loc6_]);
               _loc5_.type = 0;
               _loc11_.push(_loc5_);
               _loc6_++;
            }
         }
         if(param1["feathers"] && param1["feathers"].length)
         {
            _loc6_ = 0;
            while(_loc6_ < param1["feathers"].length)
            {
               _loc5_ = new UpdateVo();
               _loc5_.itemVo = new ItemVo();
               _loc5_.itemVo.buildFromObject(param1["feathers"][_loc6_]);
               _loc5_.type = 0;
               _loc11_.push(_loc5_);
               _loc6_++;
            }
         }
         if(param1["yiPans"] && param1["yiPans"].length)
         {
            _loc6_ = 0;
            while(_loc6_ < param1["yiPans"].length)
            {
               _loc5_ = new UpdateVo();
               _loc5_.itemVo = new ItemVo();
               _loc5_.itemVo.buildFromObject(param1["yiPans"][_loc6_]);
               _loc5_.type = 0;
               _loc11_.push(_loc5_);
               _loc6_++;
            }
         }
         var _loc8_:String = "恭喜你获得：\n";
         if(param1.itemId == sameName)
         {
            _loc8_ = "恭喜同步成功：";
            GameData.playName = param1.name;
            _viewer.updateName();
         }
         if(param1.horse)
         {
            _loc13_ = HorseModelManager.getIns().getHorseVoById(param1.horse.id);
            _loc8_ += "坐骑" + _loc13_.name;
            UserModelManager.getIns().getCurretPlayerInfo().horseListVo.addHorseInfo(param1.horse);
         }
         if(param1.pet)
         {
            _loc9_ = PetModelManager.getIns().getPetConfigById(param1.pet.id);
            _loc8_ += "宠物" + _loc9_.name;
            UserModelManager.getIns().getCurretPlayerInfo().petListVo.addPetInfo(param1.pet);
         }
         for each(_loc5_ in _loc11_)
         {
            _loc8_ += ItemVoManager.getIns().getPropName(_loc5_.itemVo.id) + "x" + _loc5_.itemVo.count + "\n";
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
         }
         var _loc2_:String = "";
         if(_loc11_.length > 0)
         {
            _loc8_ = _loc8_.substring(0,_loc8_.length - 1);
            _loc2_ = "\n";
         }
         if(param1.hasOwnProperty("totalSpirit"))
         {
            _loc4_ = param1.totalSpirit - UserModelManager.getIns().getCurretPlayerInfo().spirit;
            if(_loc4_ > 0)
            {
               _loc8_ += _loc2_ + _loc4_ + "灵魂";
               UserModelManager.getIns().totalSpirit = param1.totalSpirit;
               if(_viewer.stage)
               {
                  _viewer.updateSprite();
               }
            }
         }
         if(param1.hasOwnProperty("jjcMoney"))
         {
            _loc10_ = param1.jjcMoney - UserModelManager.getIns().getCurretPlayerInfo().arenaCoin;
            if(_loc10_ > 0)
            {
               _loc8_ += _loc2_ + _loc10_ + "竞技币";
               UserModelManager.getIns().getCurretPlayerInfo().arenaCoin = param1.jjcMoney;
            }
         }
         if(param1.hasOwnProperty("petjjcMoney"))
         {
            _loc12_ = param1.petjjcMoney - UserModelManager.getIns().getCurretPlayerInfo().petArenaCoin;
            if(_loc12_ > 0)
            {
               _loc8_ += _loc2_ + _loc12_ + "斗宠积分";
               UserModelManager.getIns().getCurretPlayerInfo().petArenaCoin = param1.petjjcMoney;
            }
         }
         if(param1.hasOwnProperty("exp"))
         {
            _loc3_ = {};
            _loc3_.currentLevel = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.level;
            if(param1.pNum == 1)
            {
               UserModelManager.getIns().addExp(0,param1.exp,0);
            }
            if(param1.pNum == 2)
            {
               UserModelManager.getIns().addExp(0,0,param1.exp);
            }
            if(param1.exp > 0)
            {
               _loc8_ += _loc2_ + param1.exp + "经验";
            }
            if(_viewer.stage)
            {
               _viewer.setAttribute();
               _loc3_.progress = _viewer.progressExp;
            }
            _loc3_.exp = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.experience;
            _loc3_.level = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.level;
            if(_loc3_.level != CommonConfig.levelMax)
            {
               facade.sendNotification("CMD_UPDATE_EXP",_loc3_,"1");
            }
         }
         if(param1.buffs)
         {
            _loc8_ += "BUFF加成" + BuffSceneManager.getIns().getNewBuffName(param1);
            BuffSceneManager.getIns().data = param1;
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         }
         var _loc7_:PropVo = ItemVoManager.getIns().getPropVoById(param1.itemId);
         if(_loc7_.propType == 28)
         {
            _loc8_ += _loc7_.attributV1 + "积分";
         }
         if(!batchUse)
         {
            CreateComponent.createAutoWarnBar(_loc8_);
         }
         if(_loc11_.length > 0 && _viewer.stage)
         {
            _viewer.updateBag();
         }
         return _loc8_.split("\n").slice(1).join("，");
      }
      
      private function backFunPuton(param1:Object) : void
      {
         trace("穿上成功",param1.entityId);
         var _loc2_:int = int(param1.pNum);
         updateBackground(3,-1,0,_loc2_,param1.entityId);
         var _loc3_:int = _viewer.isChangeEquip(param1.entityId);
         if(_loc3_ > 0)
         {
            facade.sendNotification("OPEN_EFFECT",{
               "label":"s" + _loc3_,
               "effect":_viewer.getMovieClip("effect_mc")
            });
         }
         _viewer.updateBag();
         _viewer.updateEquip();
         facade.sendNotification("UPDATE_SOUL_BODY");
         BuffSceneManager.getIns().updateBuff(param1);
         if(NewGuidManager.getIns().isVer2)
         {
            NewGuidManager.getIns().next();
         }
      }
      
      private function backFunSell(param1:Object) : void
      {
         trace("出售成功",param1.itemId,param1.entityId);
         UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         updateBackground(1,param1.itemId,-1,-1,param1.entityId);
         updatePlayerInfo(param1);
         _viewer.updateBag();
      }
      
      private function backFunUnfix(param1:Object) : void
      {
         if(!_viewer.parent)
         {
            return;
         }
         trace("脱下成功",param1.itemId);
         var _loc2_:int = int(param1.pNum);
         updateBackground(4,param1.itemId,0,_loc2_);
         _viewer.updateBag();
         _viewer.updateEquip();
      }
      
      private function backFunFenJie(param1:Object) : void
      {
         trace("分解成功",param1.itemId);
         var _loc2_:Number = param1.totalSpirit - UserModelManager.getIns().getCurretPlayerInfo().spirit;
         CreateComponent.createAutoWarnBar("分解成功，获得" + _loc2_ + "灵魂");
         UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         updateBackground(1,-1,-1,-1,param1.eId);
         _viewer.updateBag();
         _viewer.updateSprite();
      }
      
      private function backShowFashion(param1:Object) : void
      {
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.showFashion = param1.showFashion;
         _viewer.updateRoleDisplay();
         facade.sendNotification("nfPlayerChangeFashion",UserModelManager.getIns().getCurretPlayerInfo().pNum);
      }
      
      private function backOpenBag(param1:Object) : void
      {
         TipsManager.getIns().removeTips();
         var _loc2_:int = param1.totalCount / 25;
         CreateComponent.createAutoWarnBar("恭喜你开启背包第" + _loc2_ + "页");
         if(_viewer.isSoulBag)
         {
            UserModelManager.getIns().getCurretPlayerInfo().soulBag.itemCount = param1.totalCount;
         }
         else
         {
            UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemCount = param1.totalCount;
            UserModelManager.getIns().getCurretPlayerInfo().equipsBag.itemCount = param1.totalCount;
            UserModelManager.getIns().getCurretPlayerInfo().fashionsBag.itemCount = param1.totalCount;
         }
         UserModelManager.getIns().getCurretPlayerInfo().spirit = param1.spirit;
         _viewer.updateNumPage();
      }
      
      private function updateBackground(param1:int, param2:int, param3:int = 0, param4:int = -1, param5:String = null) : void
      {
         var _loc6_:UpdateVo = new UpdateVo();
         _loc6_.type = param1;
         if(param5)
         {
            _loc6_.entityId = param5;
         }
         else
         {
            _loc6_.itemId = param2;
         }
         _loc6_.num = param3;
         _loc6_.pNum = param4;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc6_);
      }
      
      private function updatePlayerInfo(param1:Object) : void
      {
         var _loc3_:UpdateVo = null;
         for(var _loc2_:String in param1)
         {
            _loc3_ = new UpdateVo();
            _loc3_.type = param1.type;
            _loc3_.key = _loc2_;
            _loc3_.num = int(param1[_loc2_]);
            facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc3_);
         }
         _viewer.setAttribute();
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_yjmc":
               facade.sendNotification("OPEN_AKEYSALE",_viewer.tabbarIndex);
               break;
            case "btn_ck":
               if(GameData.playerIsInTown == false)
               {
               }
               facade.sendNotification("CMD_CREATE_WAREHOUSE");
               removeMySelf();
               break;
            case "btn_gh":
               facade.sendNotification("CMD_CREATE_TITLE");
               removeMySelf();
               break;
            case "btn_yp":
               if(Unify.playerIsFight)
               {
                  Unify.alert(0,"副本内无法开启易盘界面");
                  return;
               }
               facade.sendNotification("CMD_CREATE_REFINE",7);
               removeMySelf();
               break;
            case "btn_cb":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_WING");
               break;
            case "btn_wardRobe":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_MODULE",null,"wardRobe");
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_yjmc").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ck").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cb").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_wardRobe").removeEventListener("click",onSendMessage);
         facade.removeMediator("AKEYSALE_MEDIATOR");
         facade.removeMediator("SELECT_USER_MEDIATOR");
         facade.removeMediator("RENEW_MEDIATOR");
         facade.removeMediator("SELECT_PROP_BOX_MEDIATOR");
         facade.removeMediator("SOUL_BODY_MEDIATOR");
         facade.removeMediator("SELECT_YIPAN_MEDIATOR");
         facade.removeCommand("TITLE_ALL_COLLECT");
         if(NewGuidManager.getIns().isVer2)
         {
            NewGuidManager.getIns().remove();
            NewGuidManager.getIns().enter();
         }
         _viewer.destroy();
         super.onRemove();
      }
   }
}

