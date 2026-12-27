package modules.utils
{
   import devlocal.OnlyLocal;
   import com.game.net.AssetManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import devlocal.SessionStore;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.net.navigateToURL;
   import flash.system.System;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.ClickRoleHead;
   import models.managers.DateModelManager;
   import models.managers.PlatformManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.module.ActivityVo;
   import models.vo.module.FashionSuitVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RoleChangeIdVo;
   import models.vo.module.SafeLevVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import modules.task.model.TaskModelManager;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.TextManager;
   import org.moon.WarnBar;
   import org.moon.basic.BasicUI;
   import org.puremvc.as3.interfaces.IMediator;
   import platforms.PlatformModelManager;
   
   public class Unify
   {
      
      public static var copyValue:String = "";
      
      private static var _showTime:Number;
      
      public function Unify()
      {
         super();
      }
      
      public static function sellPrice(param1:Number, param2:String = "backpack") : Number
      {
         if(param2 == "backpack")
         {
            return Math.ceil(CommonConfig.sellDiscount * param1);
         }
         if(param2 == "body")
         {
            return Math.ceil(CommonConfig.sellDiscount * param1);
         }
         return Math.ceil(param1);
      }
      
      public static function getMoney(param1:Number) : String
      {
         if(param1.toString().length >= 10)
         {
            return int(param1 / 100000000) + "亿";
         }
         if(param1.toString().length >= 6)
         {
            return int(param1 / 10000) + "万";
         }
         return param1.toString();
      }
      
      public static function isTimeWithin(param1:String, param2:String) : Boolean
      {
         param1 = param1.split("-")[0] + " " + param1.split("-")[1];
         param2 = param2.split("-")[0] + " " + param2.split("-")[1];
         var _loc4_:Date = new Date(param1);
         var _loc3_:Date = DateModelManager.getIns().getServeDate();
         var _loc5_:Date = new Date(param2);
         if(_loc3_.getTime() >= _loc4_.getTime() && _loc3_.getTime() <= _loc5_.getTime())
         {
            return true;
         }
         return false;
      }
      
      public static function getTimeNumber(param1:*) : int
      {
         var _loc5_:Array = String(param1).split("-");
         if(_loc5_.length == 2)
         {
            param1 = _loc5_[0] + " " + _loc5_[1];
         }
         else if(_loc5_.length == 3)
         {
            param1 = _loc5_[0] + "/" + _loc5_[1] + "/" + _loc5_[2];
         }
         var _loc2_:Date = new Date();
         var _loc4_:Date = new Date(param1);
         return int((_loc4_.getTime() - _loc2_.getTime()) / 1000);
      }
      
      public static function getTimeString(param1:*) : String
      {
         var _loc4_:int = getTimeNumber(param1);
         if(_loc4_ <= 0)
         {
            return "-1";
         }
         var _loc5_:int = _loc4_ / 86400;
         var _loc3_:int = (_loc4_ - _loc5_ * 24 * 60 * 60) / 3600;
         var _loc2_:int = (_loc4_ - _loc5_ * 24 * 60 * 60 - _loc3_ * 3600) / 60;
         if(_loc5_ > 0)
         {
            return _loc5_ + "天";
         }
         if(_loc3_ > 0)
         {
            return _loc3_ + "小时";
         }
         return _loc2_ + "分钟";
      }
      
      public static function getTimeArray(param1:*) : Array
      {
         var _loc5_:int = getTimeNumber(param1);
         if(_loc5_ <= 0)
         {
            return [];
         }
         var _loc6_:int = _loc5_ / 86400;
         var _loc4_:int = (_loc5_ - _loc6_ * 24 * 60 * 60) / 3600;
         var _loc2_:int = (_loc5_ - _loc6_ * 24 * 60 * 60 - _loc4_ * 3600) / 60;
         var _loc3_:int = _loc5_ - _loc6_ * 24 * 60 * 60 - _loc4_ * 3600 - _loc2_ * 60;
         return [_loc4_,_loc2_,_loc3_];
      }
      
      public static function getRoleNameByRoleType(param1:int) : String
      {
         return Unify.vo(param1,"CreateRole.xml").roleName;
      }
      
      public static function getRoleName(param1:int, param2:int = -1) : String
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:RoleChangeIdVo = null;
         if(param1 < 10)
         {
            _loc3_ = Unify.vos("RoleChangeId.xml");
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if(_loc4_.roleType == param1)
               {
                  param1 = _loc4_.id;
               }
               if(_loc4_.roleType == param2)
               {
                  param2 = _loc4_.id;
               }
               _loc5_++;
            }
         }
         if(param2 == -1)
         {
            return Unify.vo(param1,"RoleChangeId.xml").roleName;
         }
         return Unify.vo(param1,"RoleChangeId.xml").minName + "/" + Unify.vo(param2,"RoleChangeId.xml").minName;
      }
      
      public static function openWebByUrl(param1:String) : void
      {
         if(PlatformModelManager.air)
         {
            PlatformModelManager.openUrl(param1);
            return;
         }
         OnlyLocal.offline(OnlyLocal.request(param1),"_blank");
      }
      
      public static function sendUrlRequest(param1:String, param2:URLVariables, param3:Function = null, param4:String = "GET") : void
      {
         var urlLoader:URLLoader;
         var url:String = param1;
         var urlVar:URLVariables = param2;
         var callBack:Function = param3;
         var method:String = param4;
         var onError:* = function(param1:Event):void
         {
            Unify.log("接口出错:" + param1);
         };
         var onComplete:* = function(param1:Event):void
         {
            if(Boolean(callBack))
            {
               callBack(param1);
            }
         };
         // Some optional platform forms use this helper for external lookups.
         // Offline policy rejects those URLs before URLLoader can dispatch an
         // IOErrorEvent, so contain the synchronous rejection at this boundary.
         try
         {
            var request:URLRequest = OnlyLocal.request(url);
            request.method = method;
            request.data = urlVar;
            urlLoader = new URLLoader();
            urlLoader.addEventListener("ioError",onError);
            urlLoader.addEventListener("securityError",onError);
            urlLoader.addEventListener("complete",onComplete);
            urlLoader.load(request);
         }
         catch(error:Error)
         {
            Unify.log("离线模式跳过外部接口: " + error.message);
         }
      }
      
      public static function copyString(param1:String) : void
      {
         System.setClipboard(param1);
         CreateComponent.createAutoWarnBar("复制成功");
      }
      
      public static function getObjByArray(param1:Array, param2:String, param3:*) : Object
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            if(_loc4_[param2] == param3)
            {
               return _loc4_;
            }
            _loc5_++;
         }
         return null;
      }
      
      public static function getPartArray(param1:int, param2:int, param3:Array) : Array
      {
         var _loc5_:int = param1 * param2;
         var _loc6_:int = _loc5_ + param2;
         _loc6_ = _loc6_ > param3.length ? param3.length : _loc6_;
         return param3.slice(_loc5_,_loc6_);
      }
      
      public static function onSortByOrder(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.order);
         var _loc3_:Number = Number(param2.order);
         if(_loc4_ < _loc3_)
         {
            return -1;
         }
         if(_loc4_ > _loc3_)
         {
            return 1;
         }
         return 0;
      }
      
      public static function onSortByData(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.data);
         var _loc3_:Number = Number(param2.data);
         if(_loc4_ < _loc3_)
         {
            return -1;
         }
         if(_loc4_ > _loc3_)
         {
            return 1;
         }
         return 0;
      }
      
      public static function onSortByLevel(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.level);
         var _loc3_:Number = Number(param2.level);
         if(_loc4_ < _loc3_)
         {
            return -1;
         }
         if(_loc4_ > _loc3_)
         {
            return 1;
         }
         return 0;
      }
      
      public static function onSortById(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.id);
         var _loc3_:Number = Number(param2.id);
         if(_loc4_ < _loc3_)
         {
            return -1;
         }
         if(_loc4_ > _loc3_)
         {
            return 1;
         }
         return 0;
      }
      
      public static function onSortByParam(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.lv);
         var _loc3_:Number = Number(param2.lv);
         if(_loc4_ < _loc3_)
         {
            return -1;
         }
         if(_loc4_ > _loc3_)
         {
            return 1;
         }
         return 0;
      }
      
      public static function arraySortByParam(param1:Array, param2:String, param3:Boolean = false) : void
      {
         param1.sortOn(param2,16);
         if(param3)
         {
            param1.reverse();
         }
      }
      
      public static function arraySortByParams(param1:Array, param2:Array, param3:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_.push(16);
            _loc5_++;
         }
         param1.sortOn(param2,_loc4_);
         if(param3)
         {
            param1.reverse();
         }
      }
      
      public static function checkGem(param1:int) : Boolean
      {
         var _loc2_:Boolean = UserModelManager.getIns().getCurretPlayerInfo().pointTicket >= param1;
         if(_loc2_ == false)
         {
            CreateComponent.createAutoWarnBar("点券不足");
         }
         return _loc2_;
      }
      
      public static function checkSpirit(param1:Number) : Boolean
      {
         var _loc2_:Boolean = UserModelManager.getIns().getCurretPlayerInfo().spirit >= param1;
         if(_loc2_ == false)
         {
            CreateComponent.createAutoWarnBar("灵魂不足");
         }
         return _loc2_;
      }
      
      public static function getItemNumById(param1:int) : int
      {
         return currPlayer.itemsBag.getItemNumById(param1);
      }
      
      public static function getItemBagEmptyNum() : int
      {
         return currPlayer.itemsBag.hasEmptyNum;
      }
      
      public static function checkItemBagNum(param1:int) : Boolean
      {
         if(Unify.getItemBagEmptyNum() >= param1)
         {
            return true;
         }
         Unify.alert(0,Unify.tip(468,param1));
         return false;
      }
      
      public static function getItemNumByVo(param1:ItemVo) : int
      {
         var _loc2_:int = 0;
         if(String(param1.id).substr(0,1) == "1")
         {
            _loc2_ = currPlayer.itemsBag.getItemNumById(param1.id);
         }
         else if(String(param1.id).substr(0,1) == "3")
         {
            _loc2_ = currPlayer.fashionsBag.getItemNumById(param1.id);
         }
         else
         {
            _loc2_ = currPlayer.equipsBag.getItemNumById(param1.id);
         }
         return _loc2_;
      }
      
      public static function getLevelFormat(param1:int) : String
      {
         return "Lv." + param1;
      }
      
      public static function checkRoleLevel(param1:int) : Boolean
      {
         if(ClickRoleHead.playerInfo.p1.level >= param1)
         {
            return true;
         }
         if(ClickRoleHead.playerInfo.p2)
         {
            if(ClickRoleHead.playerInfo.p2.level >= param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function getSimpleString(param1:String, param2:int = 5) : String
      {
         if(Number(param1) > 0)
         {
            return param1.length > 12 ? param1.substr(0,12) + "..." : param1;
         }
         return param1.length > param2 ? param1.substr(0,param2) + "..." : param1;
      }
      
      public static function getArraySelyConcat(param1:Object, param2:int = 5) : Object
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param2)
         {
            param1 = param1.concat(param1);
            _loc3_++;
         }
         return param1;
      }
      
      public static function getArrayNumber(param1:int = 3) : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < param1)
         {
            _loc3_.push(_loc2_);
            _loc2_++;
         }
         return _loc3_;
      }
      
      public static function getReplaces(param1:String, param2:Array, param3:String = "num") : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = null;
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = param2[_loc5_];
            param1 = param1.replace(param3,_loc4_);
            _loc5_++;
         }
         return param1;
      }
      
      public static function tip(param1:int, param2:* = null, param3:Array = null) : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = "";
         if(param2 == null)
         {
            _loc4_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else if(param2 is String || param2 is Number)
         {
            _loc4_ = ItemVoManager.getIns().getTipReplace(param1,param2);
         }
         else
         {
            _loc4_ = ItemVoManager.getIns().getTipReplaces(param1,param2);
         }
         if(param3 != null)
         {
            _loc5_ = 0;
            while(_loc5_ < param3.length)
            {
               _loc4_ = _loc4_.replace(param3[_loc5_],param2[_loc5_]);
               _loc5_++;
            }
         }
         return _loc4_;
      }
      
      public static function getRandomArrayByArray(param1:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = param1;
         var _loc6_:Array = [];
         _loc5_ = 0;
         _loc2_ = int(_loc4_.length);
         while(_loc5_ < _loc2_)
         {
            _loc3_ = Math.floor(Math.random() * _loc4_.length);
            _loc6_[_loc5_] = _loc4_[_loc3_];
            _loc4_.splice(_loc3_,1);
            _loc5_++;
         }
         return _loc6_;
      }
      
      public static function LetterChange(param1:String, param2:int) : String
      {
         var _loc3_:String = null;
         if(param2 == 0)
         {
            _loc3_ = param1.toLowerCase();
         }
         else
         {
            _loc3_ = param1.toUpperCase();
         }
         return _loc3_;
      }
      
      public static function displayRank(param1:Array, param2:int = 1, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:Number = 0) : void
      {
         var _loc7_:DisplayObject = null;
         var _loc8_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc7_ = param1[_loc8_];
            _loc7_.x = param5 + int(_loc8_ % param2) * (_loc7_.width + param3);
            _loc7_.y = param6 + int(_loc8_ / param2) * (_loc7_.height + param4);
            _loc8_++;
         }
      }
      
      public static function centerLayout(param1:Array, param2:int = 1, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:Number = 0) : void
      {
         var _loc11_:int = 0;
         var _loc10_:int = int(param1.length);
         param2 = Math.min(_loc10_,param2);
         var _loc9_:DisplayObject = param1[0];
         var _loc7_:Number = param2 * (_loc9_.width + param3) - param3 >> 1;
         var _loc8_:Number = int(_loc10_ / param2) * (_loc9_.height + param4) - param4 >> 1;
         _loc11_ = 0;
         while(_loc11_ < param1.length)
         {
            _loc9_ = param1[_loc11_];
            _loc9_.x = param5 + int(_loc11_ % param2) * (_loc9_.width + param3) - _loc7_;
            _loc9_.y = param6 + int(_loc11_ / param2) * (_loc9_.height + param4) - _loc8_;
            _loc11_++;
         }
      }
      
      public static function getArrayValueByCount(param1:Array, param2:int) : Number
      {
         var _loc4_:int = 0;
         var _loc3_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            _loc3_ += Number(param1[_loc4_]);
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getItemIdByString(param1:String) : Array
      {
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Array = param1.split(";");
         var _loc7_:Array = [];
         if(_loc4_.length > 1)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc6_];
               _loc3_ = _loc2_.split(",");
               if(_loc3_.length > 1)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.length)
                  {
                     _loc7_.push(_loc3_[_loc5_]);
                     _loc5_++;
                  }
               }
               else
               {
                  _loc7_.push(_loc2_);
               }
               _loc6_++;
            }
         }
         else
         {
            _loc7_ = param1.split(",");
         }
         return _loc7_;
      }
      
      public static function getClassByName(param1:String) : Class
      {
         return getDefinitionByName(param1) as Class;
      }
      
      public static function show(... rest) : void
      {
         var _loc2_:int = 0;
         if(rest[0] is Array)
         {
            _loc2_ = 0;
            while(_loc2_ < rest[0].length)
            {
               rest[0][_loc2_].visible = true;
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < rest.length)
            {
               rest[_loc2_].visible = true;
               _loc2_++;
            }
         }
      }
      
      public static function hide(... rest) : void
      {
         var _loc2_:int = 0;
         if(rest[0] is Array)
         {
            _loc2_ = 0;
            while(_loc2_ < rest[0].length)
            {
               rest[0][_loc2_].visible = false;
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < rest.length)
            {
               rest[_loc2_].visible = false;
               _loc2_++;
            }
         }
      }
      
      public static function textClear(... rest) : void
      {
         var _loc2_:int = 0;
         if(rest[0] is Array)
         {
            _loc2_ = 0;
            while(_loc2_ < rest[0].length)
            {
               rest[0][_loc2_].text = "";
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < rest.length)
            {
               rest[_loc2_].text = "";
               _loc2_++;
            }
         }
      }
      
      public static function getRoleFrame(param1:int) : int
      {
         return getRoleIndex(param1) + 1;
      }
      
      public static function getRoleIndex(param1:int) : int
      {
         var _loc2_:Object = Unify.vo(param1,"RoleChangeId.xml");
         return _loc2_.index;
      }
      
      public static function getP1Frame() : int
      {
         return getRoleType(Unify.currPlayer.p1.charID);
      }
      
      public static function getRoleType(param1:int) : int
      {
         var _loc2_:Object = Unify.vo(param1,"RoleChangeId.xml");
         return _loc2_.roleType;
      }
      
      public static function getRoleFrameIndex(param1:int) : int
      {
         var _loc2_:Object = Unify.vo(param1,"RoleChangeId.xml");
         return _loc2_.frameIndex;
      }
      
      public static function objLength(param1:Object) : int
      {
         var _loc2_:int = 0;
         for(var _loc3_:String in param1)
         {
            _loc2_++;
         }
         return _loc2_;
      }
      
      public static function log(... rest) : void
      {
         try
         {
            ExternalInterface.call("console.log",rest);
         }
         catch(errObject:Error)
         {
            trace(rest);
         }
      }
      
      public static function get currPlayer() : PlayerInfoVO
      {
         return UserModelManager.getIns().getCurretPlayerInfo();
      }
      
      public static function get ticket() : Number
      {
         return UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
      }
      
      public static function checkTicket(param1:int) : Boolean
      {
         var _loc2_:Boolean = param1 <= ticket;
         if(!_loc2_)
         {
            alert(0,"点券不足");
         }
         return _loc2_;
      }
      
      public static function get ticketShow() : String
      {
         return "点券：" + Unify.ticket;
      }
      
      public static function ticketUni(param1:Number) : String
      {
         return param1 + "点券";
      }
      
      public static function get spirit() : Number
      {
         return UserModelManager.getIns().getCurretPlayerInfo().spirit;
      }
      
      public static function updateLimit(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         if(param1.gem)
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         if(param1.spirit)
         {
            UserModelManager.getIns().getCurretPlayerInfo().spirit = param1.spirit;
         }
         var _loc2_:Array = UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum;
         if(_loc2_ == null)
         {
            UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum = [];
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_].goodsId == param1.goodsId)
            {
               _loc2_[_loc4_].num = param1.curGoodsNum;
            }
            _loc4_++;
         }
         if(_loc3_ == false)
         {
            _loc2_.push({
               "goodsId":param1.goodsId,
               "num":param1.curGoodsNum
            });
         }
      }
      
      public static function getFashionSuit(param1:UserVO) : FashionSuitVo
      {
         var _loc5_:FashionVo = null;
         var _loc6_:FashionVo = null;
         var _loc7_:FashionSuitVo = null;
         var _loc2_:Equipment = param1.equipments;
         var _loc4_:ItemVo = _loc2_.suit;
         var _loc3_:ItemVo = _loc2_.fashionWeapon;
         if(_loc4_ && _loc3_)
         {
            _loc5_ = ItemVoManager.getIns().getFashionVoById(_loc4_.id);
            _loc6_ = ItemVoManager.getIns().getFashionVoById(_loc3_.id);
            _loc7_ = ItemVoManager.getIns().getFashionSuitVoById(_loc5_.suitId);
            if(_loc7_ != null)
            {
               _loc7_.fashionHasTime = _loc4_.fashionHasTime && _loc3_.fashionHasTime;
            }
            if(_loc5_.suitId == _loc6_.suitId)
            {
               return _loc7_;
            }
            return null;
         }
         return null;
      }
      
      public static function getVoByIdAndVos(param1:int, param2:Array) : Object
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_ = param2[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public static function vo(param1:*, param2:String = null) : *
      {
         return ItemVoManager.getIns().getConfigVoById(param1,param2);
      }
      
      public static function vos(param1:*) : Array
      {
         return ItemVoManager.getIns().getConfigVosByKey(param1);
      }
      
      public static function showTime(param1:int, param2:String = "") : void
      {
         var _loc3_:Number = NaN;
         if(param1 == 0)
         {
            _showTime = getTimer();
         }
         else
         {
            _loc3_ = getTimer();
            trace(param2 + "用时:" + (int(_loc3_ - _showTime)) + "毫秒");
         }
      }
      
      public static function get isTime() : Boolean
      {
         var _loc1_:Date = new Date();
         return false;
      }
      
      public static function get isOpen() : Boolean
      {
         if(Unify.isTime)
         {
            CreateComponent.createAutoWarnBar("4月4日暂停一日");
            return false;
         }
         return true;
      }
      
      public static function imageGray(param1:DisplayObject) : void
      {
         if(Unify.isTime)
         {
            Unify.imageIsGray(param1,true);
         }
      }
      
      public static function noShow(param1:DisplayObject) : void
      {
         if(Unify.isTime)
         {
            param1.alpha = 0;
            param1.visible = false;
            param1.y = 1000;
         }
      }
      
      public static function imageIsGray(param1:DisplayObject, param2:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc4_:ColorMatrixFilter = null;
         if(param2 == false)
         {
            param1.filters.length = 0;
            param1.filters = null;
         }
         else
         {
            _loc3_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc4_ = new ColorMatrixFilter(_loc3_);
            param1.filters = [_loc4_];
         }
      }
      
      public static function doSafeLev1(param1:MovieClip) : void
      {
         var hideBtn:*;
         var mainPanel:MovieClip = param1;
         if(RecordNewManager.getIns().safeLev == 1)
         {
            if(mainPanel)
            {
               hideBtn = function(param1:String):void
               {
                  var _loc2_:DisplayObject = mainPanel[param1];
                  if(_loc2_)
                  {
                     _loc2_.visible = false;
                  }
               };
               hideBtn("btn_ljcz");
               hideBtn("btn_cz");
            }
         }
      }
      
      public static function doSafeLev2(param1:MovieClip) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:SafeLevVo = null;
         var _loc2_:DisplayObject = null;
         if(RecordNewManager.getIns().safeLev == 2)
         {
            if(param1)
            {
               _loc3_ = Unify.vos("SafeLev.xml");
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc4_ = _loc3_[_loc5_];
                  _loc2_ = param1[_loc4_.content];
                  if(_loc2_)
                  {
                     _loc2_.visible = false;
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      public static function getRidById(param1:String) : String
      {
         return param1.substring(param1.indexOf("_") + 1,param1.lastIndexOf("_"));
      }
      
      public static function sendNotification(param1:String, param2:Object = null, param3:String = null) : void
      {
         ApplicationFacade.getInstance().sendNotification(param1,param2,param3);
      }
      
      public static function round(param1:Number) : int
      {
         return Math.round(param1);
      }
      
      public static function roundFdInt(param1:*) : int
      {
         return Math.round(Number(param1) + 1e-7);
      }
      
      public static function roundFd(param1:Number) : Number
      {
         return Math.round(param1 * 10000) / 10000;
      }
      
      public static function getFmAndFzById(param1:int, param2:int = 1) : Object
      {
         if(String(param1).substr(0,1) == "1")
         {
            return currPlayer.itemsBag.getFmAndFzById(param1,param2);
         }
         return currPlayer.equipsBag.getFmAndFzById(param1,param2);
      }
      
      public static function trim(param1:String) : String
      {
         return param1.replace(/([ ]{1})/g,"");
      }
      
      public static function showInputType() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc1_.push("league.leagueHandler.chatInLeague");
         _loc1_.push("scene.leagueHandler.updateLeagueName");
         _loc1_.push("scene.leagueHandler.changeAnnouncement");
         _loc1_.push("scene.leagueHandler.createLeague");
         _loc1_.push("league.leagueHandler.changeInviteNotice");
         _loc1_.push("scene.socialHandler.setDescirbe");
         _loc1_.push("scene.socialHandler.chat");
         _loc1_.push("scene.animalHandler.changeAnimalName");
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            trace(_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      public static function getShowFmFz(param1:int, param2:int, param3:int = 0) : Object
      {
         var _loc4_:* = 0;
         _loc4_ = 16711680;
         var _loc5_:* = 0;
         _loc5_ = 62470;
         var _loc6_:int = 0;
         if(param3 == 0)
         {
            _loc6_ = ClickRoleHead.playerInfo.itemsBag.getItemNumById(param1);
         }
         else if(param3 == 1)
         {
            _loc6_ = ClickRoleHead.playerInfo.soulBag.getItemNumById(param1);
         }
         else if(param3 == 2)
         {
            _loc6_ = ClickRoleHead.playerInfo.soulBeadBag.getItemNumById(param1);
         }
         var _loc7_:Object = {};
         _loc7_["numFormat"] = _loc6_ + "/" + param2;
         _loc7_["color"] = _loc6_ >= param2 ? 62470 : 16711680;
         _loc7_["hasItem"] = _loc6_ >= param2;
         return _loc7_;
      }
      
      public static function alert(param1:int = 0, param2:String = "") : void
      {
         var _loc3_:String = null;
         if(param1 > 0)
         {
            _loc3_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc3_ = param2;
         }
         CreateComponent.createAutoWarnBar(_loc3_);
      }
      
      public static function againSure(param1:int = 0, param2:String = "", param3:Boolean = false) : WarnBar
      {
         var _loc4_:String = null;
         if(param1 > 0)
         {
            _loc4_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc4_ = param2;
         }
         return CreateComponent.createWarnBar(_loc4_,param1,param3);
      }
      
      public static function redPoint(param1:Number = 5, param2:Number = 5, param3:Number = 4) : Sprite
      {
         var _loc4_:Sprite = BasicUI.getCircle(param3 + 1,0,param1,param2);
         _loc4_.addChild(BasicUI.getCircle(param3,16711680,param1,param2));
         _loc4_.name = "redPoint";
         return _loc4_;
      }
      
      public static function cloneToObject(param1:Object) : Object
      {
         var _loc3_:Object = {};
         for(var _loc2_:String in param1)
         {
            _loc3_[_loc2_] = param1[_loc2_];
         }
         return _loc3_;
      }
      
      public static function uidIsMySelf(param1:Number) : Boolean
      {
         return param1 == GameData.uid;
      }
      
      public static function checkConfig(param1:String) : void
      {
         var _loc2_:String = AssetManager.getIns().getAssetByName("config").fzDict[param1];
         if(_loc2_)
         {
            Unify.log(_loc2_);
         }
         else
         {
            Unify.log("未找到" + param1);
         }
      }
      
      public static function updateGem(param1:Object) : void
      {
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
      }
      
      public static function setLocalData(param1:String, param2:Object) : void
      {
         var _loc3_:SessionStore = SessionStore.getLocal(param1,"/");
         _loc3_.data.data = param2;
         _loc3_.flush();
      }
      
      public static function getLocalData(param1:String) : Object
      {
         var _loc2_:SessionStore = SessionStore.getLocal(param1,"/");
         return _loc2_.data.data;
      }
      
      public static function showTestVersion(param1:Sprite, param2:uint = 16777215, param3:int = 880, param4:int = 564) : void
      {
         var _loc5_:TextField = TextManager.createTextField(param3,param4,1,1,"center",18,param2);
         _loc5_.text = "测试版本";
         param1.addChild(_loc5_);
      }
      
      public static function get version() : String
      {
         return ItemVoManager.getIns().noticeVos[0].ver;
      }
      
      public static function get doNotPk() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = ["createTeam"];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(checkMediator(_loc1_[_loc2_]))
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public static function checkMediator(param1:String) : Boolean
      {
         var _loc2_:IMediator = ApplicationFacade.getInstance().retrieveMediator(param1);
         return !!_loc2_;
      }
      
      public static function get itemBgEmptyNum() : int
      {
         return UserModelManager.getIns().getCurretPlayerInfo().getItemBgEmptyNum();
      }
      
      public static function dateFormat(param1:String, param2:Date) : String
      {
         var _loc3_:* = undefined;
         var _loc5_:Object = {
            "Y+":param2.getFullYear().toString(),
            "M+":(param2.getMonth() + 1).toString(),
            "D+":param2.getDate().toString(),
            "h+":param2.getHours().toString(),
            "m+":param2.getMinutes().toString(),
            "s+":param2.getSeconds().toString(),
            "d+":param2.getDay().toString()
         };
         for(var _loc4_:String in _loc5_)
         {
            _loc3_ = new RegExp("(" + _loc4_ + ")").exec(param1);
            if(_loc3_)
            {
               param1 = param1.replace(_loc3_[1],_loc3_[1].length == 1 ? _loc5_[_loc4_] : (_loc5_[_loc4_].length == 2 ? _loc5_[_loc4_] : (_loc5_[_loc4_] = "0" + _loc5_[_loc4_])));
            }
         }
         return param1;
      }
      
      public static function hasCdTime(param1:String, param2:Number = 3, param3:String = "请稍后再点") : Boolean
      {
         var _loc4_:ITime = TimeFactory.getIns().getContentTime(param1);
         if(_loc4_ && _loc4_.time > 0)
         {
            if(param3)
            {
               if(param3.indexOf("num") >= 0)
               {
                  param3 = param3.replace("num",_loc4_.time);
               }
               Unify.alert(0,param3);
            }
            return true;
         }
         TimeFactory.getIns().createTime(param1).setTimeStart(param2);
         return false;
      }
      
      public static function getRoleIndexs() : Array
      {
         var _loc3_:Array = [];
         var _loc2_:int = 7;
         var _loc1_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         _loc3_.push(getRoleIndex(_loc1_.p1.charID));
         if(UserModelManager.hasOpenProfession(_loc1_.p1.charID))
         {
            _loc3_.push(getRoleIndex(_loc1_.p1.children.charID) + _loc2_);
         }
         if(_loc1_.p2)
         {
            _loc3_.push(getRoleIndex(_loc1_.p2.charID));
            if(UserModelManager.hasOpenProfession(_loc1_.p2.charID))
            {
               _loc3_.push(getRoleIndex(_loc1_.p2.children.charID) + _loc2_);
            }
         }
         return _loc3_;
      }
      
      public static function getRoleTypes() : Array
      {
         var _loc2_:Array = [];
         var _loc1_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         _loc2_.push(getRoleType(_loc1_.p1.charID));
         if(_loc1_.p2)
         {
            _loc2_.push(getRoleType(_loc1_.p2.charID));
         }
         return _loc2_;
      }
      
      public static function checkRoleType(param1:Object) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:Array = param1.roleType.split(";");
         var _loc3_:Array = Unify.getRoleTypes();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc2_.indexOf(String(_loc3_[_loc4_])) >= 0)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public static function get isLevel() : Boolean
      {
         return GameData.playerIsInTown == false;
      }
      
      public static function getEndTimeById(param1:int, param2:Boolean = true) : String
      {
         return getEndTime(Unify.vo(param1,"Activity.xml"),param2);
      }
      
      public static function getEndTime(param1:ActivityVo, param2:Boolean = true) : String
      {
         if(param1.offlineDungeon) return "副本长期开放";
         var _loc4_:String = "活动截止时间：";
         var _loc3_:String = param1.underTime.split("-")[0];
         _loc3_ = Unify.getReplaces(_loc3_,["年","月"],"/") + "日";
         if(!param2)
         {
            _loc3_ = _loc3_.split("年")[1];
         }
         return _loc4_ + _loc3_;
      }
      
      public static function get rid() : String
      {
         return UserModelManager.getIns().getCurretPlayerInfo()._id;
      }
      
      public static function glowFilter(param1:uint = 0) : Array
      {
         var _loc2_:GlowFilter = new GlowFilter(param1,1,4,4,12);
         return [_loc2_];
      }
      
      public static function openModule(param1:String, param2:Object = null, param3:Boolean = false) : void
      {
         Unify.sendNotification("OPEN_MODULE",{
            "openModule":param1,
            "openModuleParam":param2
         });
      }
      
      public static function setMouseEnabled(param1:*, param2:Boolean = true) : void
      {
         param1.mouseChildren = param2;
         param1.mouseEnabled = param2;
         param1.buttonMode = param2;
         param1.useHandCursor = param2;
      }
      
      public static function get playerIsFight() : Boolean
      {
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isXuMiS())
         {
            return false;
         }
         return !GameData.playerIsInTown;
      }
      
      public static function goTopUp() : void
      {
         PlatformManager.getIns().goTopUp();
      }
      
      public static function getIndexByArrayAndValue(param1:Array, param2:int) : int
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = int(param1[_loc6_]);
            if(_loc4_ == param2)
            {
               return _loc6_;
            }
            if(_loc6_ < param1.length - 1)
            {
               _loc5_ = _loc6_ + 1;
               _loc3_ = int(param1[_loc5_]);
               if(_loc4_ < param2 && param2 < _loc3_)
               {
                  return _loc6_;
               }
            }
            _loc6_++;
         }
         return param1.length - 1;
      }
      
      public static function strToNumByArray(param1:Array) : Array
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            param1[_loc2_] = Number(param1[_loc2_]);
            _loc2_++;
         }
         return param1;
      }
      
      public static function arrayAinB(param1:Array, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param2.indexOf(param1[_loc3_]) == -1)
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      public static function numFloorStr(param1:*) : String
      {
         return String(Math.floor(param1));
      }
      
      public static function get hasP2() : Boolean
      {
         return UserModelManager.getIns().playerUserVo2 != null;
      }
      
      public static function get showChangeMagic() : int
      {
         var _loc2_:UserVO = null;
         var _loc1_:UserVO = null;
         if(Unify.isLevel)
         {
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isCanEquMagicWeapon() == false)
            {
               return 1;
            }
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p1.getCurrentUVO();
            if(_loc2_.magicWeapon && _loc2_.magicWeapon.getCanReplace() == false)
            {
               return 2;
            }
            if(Unify.hasP2)
            {
               _loc1_ = UserModelManager.getIns().getCurretPlayerInfo().p2.getCurrentUVO();
               if(_loc1_ && _loc1_.magicWeapon && _loc1_.magicWeapon.getCanReplace() == false)
               {
                  return 2;
               }
            }
         }
         return 3;
      }
      
      public static function get p1Level() : int
      {
         return UserModelManager.getIns().getCurretPlayerInfo().p1.level;
      }
      
      public static function taskIsCom(param1:int) : Boolean
      {
         return TaskModelManager.getIns().getTaskHasPass1(param1);
      }
      
      public static function buttonIsActivy(param1:DisplayObject, param2:Boolean) : void
      {
         imageIsGray(param1,!param2);
         SimpleButton(param1).mouseEnabled = param2;
      }
      
      public static function checkBagItemIsEnough(param1:Number, param2:Number) : Boolean
      {
         return getItemNumById(param1) >= param2;
      }
      
      public static function itemIsEnough(param1:Number, param2:Number = 1) : Boolean
      {
         var _loc3_:Boolean = checkBagItemIsEnough(param1,param2);
         if(!_loc3_)
         {
            alert(0,"道具不足");
         }
         return _loc3_;
      }
      
      public static function getWashItem(param1:String) : Object
      {
         var _loc4_:Array = param1.split(",");
         var _loc2_:int = int(_loc4_[0]);
         var _loc3_:int = int(_loc4_[1]);
         var _loc6_:int = int(Unify.getItemNumById(_loc2_));
         var _loc5_:String = ItemVoManager.getIns().getPropName(_loc2_);
         return {
            "id":_loc2_,
            "num":_loc3_,
            "name":_loc5_,
            "bagNum":_loc6_
         };
      }
      
      public static function checkAndFastBuy(param1:Number, param2:Number, param3:Function) : void
      {
         var _loc5_:RequestProxy = null;
         var _loc4_:Object = null;
         if(Unify.checkBagItemIsEnough(param1,param2))
         {
            param3();
         }
         else
         {
            _loc5_ = new RequestProxy();
            _loc4_ = {
               "itemId":param1,
               "totalNum":param2,
               "backFun":param3
            };
            _loc5_.fastBuyItem(_loc4_);
         }
      }
      
      public static function get hasSaveSW() : Boolean
      {
         var _loc1_:Boolean = UserModelManager.getIns().getRootPlayInfo().isPassword == 3;
         var _loc2_:Boolean = UserModelManager.getIns().getRootPlayInfo().isPassword == 1;
         return _loc1_ || _loc2_;
      }
      
      public static function setActivityEndTime(param1:int, param2:Number) : void
      {
         var _loc3_:String = DateModelManager.getIns().getFullDatetimeOther(param2);
         var _loc4_:ActivityVo = Unify.vo(param1,"Activity.xml");
         _loc4_.underTime = _loc3_;
         _loc4_ = ItemVoManager.getIns().getActivityById(param1);
         _loc4_.underTime = _loc3_;
      }
      
      public static function get isWeek567() : Boolean
      {
         return DateModelManager.getIns().isWeek567;
      }
      
      public static function openTimeBoat() : void
      {
         var _loc1_:RequestProxy = new RequestProxy();
         _loc1_.openModule("timeBoat",1);
      }
      
      public function cloneToObject(param1:*) : Object
      {
         var _loc3_:Object = {};
         for(var _loc2_:String in param1)
         {
            _loc3_[_loc2_] = param1[_loc2_];
         }
         return _loc3_;
      }
   }
}

