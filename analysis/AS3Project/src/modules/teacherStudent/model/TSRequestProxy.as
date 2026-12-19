package modules.teacherStudent.model
{
   import com.peachpit.aas3wdp.iterators.ArrayIterator;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.constants.Const;
   import models.managers.BuffSceneManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.BuffSceneConfigVo;
   import models.vo.PlayerInfoVO;
   import models.vo.module.AccountInfoVo;
   import models.vo.module.FriendVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LearnSkillVo;
   import models.vo.module.TeacherConditionVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.chatPrivate.mvc.model.ChatPrivateProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   
   public class TSRequestProxy extends RequestProxy
   {
      
      private static var teacherBodyData:Object;
      
      private static var teacherData:Object;
      
      private static var socialData:Object;
      
      private var _requests:Array = [];
      
      private var _friends:Array = [];
      
      private var _students:Array = [];
      
      private var _brothers:Array = [];
      
      private var _hasTeacher:Boolean;
      
      private var playInfo:PlayerInfoVO;
      
      private var time:ITime;
      
      public function TSRequestProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         playInfo = UserModelManager.getIns().getCurretPlayerInfo();
      }
      
      public static function getTeacherAtkPoint(param1:Number) : Number
      {
         var _loc2_:Object = null;
         if(socialData.info)
         {
            _loc2_ = socialData.info.friends[param1];
            if(_loc2_)
            {
               return _loc2_.atkPoint;
            }
         }
         return 0;
      }
      
      public function setSocial() : void
      {
         time = TimeFactory.getIns().createTime("socialData");
         setSocialByData(time,null,socialData);
      }
      
      private function setSocialByData(param1:ITime, param2:Object, param3:Object) : void
      {
         if(param1.time == 0)
         {
            sendMessage("scene.socialHandler.getSocialInfo",getSocial,param2,allWayCb);
            param1.setTimeStart(10);
         }
         else
         {
            setTimeout(getSocial,100,param3);
         }
      }
      
      private function allWayCb(param1:Object) : void
      {
         facade.sendNotification(Const.CLOSE_MODULE);
      }
      
      private function getSocial(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc2_:FriendVo = null;
         var _loc5_:int = 0;
         var _loc4_:FriendVo = null;
         if(param1.targetId == GameData.uid)
         {
            socialData = param1;
            _requests.length = _friends.length = _students.length = 0;
            _brothers.length = 0;
            accountInfoVo.teacherVo = null;
            pushData(param1.info.request,_requests);
            pushData(param1.info.friends,_friends);
            pushData(param1.info.friends,_students,1);
            if(accountInfoVo.teacherVo)
            {
               time = TimeFactory.getIns().createTime("teacherData");
               _loc3_ = {"targetId":accountInfoVo.teacherVo.uid};
               setSocialByData(time,_loc3_,teacherData);
            }
         }
         else
         {
            teacherData = param1;
            pushData(param1.info.friends,_brothers);
            _loc5_ = 0;
            while(_loc5_ < _brothers.length)
            {
               _loc4_ = _brothers[_loc5_];
               if(_loc4_.uid == GameData.uid)
               {
                  _loc2_ = _brothers.splice(_loc5_,1)[0];
                  _loc5_--;
               }
               else if(_loc4_.type == 1)
               {
                  _brothers.splice(_loc5_,1)[0];
                  _loc5_--;
               }
               _loc5_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _brothers.length)
            {
               _loc4_ = _brothers[_loc5_];
               if(_loc4_.createTime < _loc2_.createTime)
               {
                  _loc4_.type = 4;
               }
               else
               {
                  _loc4_.type = 8;
               }
               _loc5_++;
            }
         }
         facade.sendNotification("INIT_INFO");
      }
      
      private function pushData(param1:Object, param2:Array, param3:Number = -1) : void
      {
         var i:String;
         var friendVo:FriendVo;
         var data:Object = param1;
         var list:Array = param2;
         var removeType:Number = param3;
         for(i in data)
         {
            friendVo = new FriendVo();
            friendVo.buildFromObject(data[i]);
            if(removeType == -1 || friendVo.type != removeType)
            {
               list.push(friendVo);
            }
            else if(removeType == 1)
            {
               accountInfoVo.teacherVo = friendVo;
            }
         }
         list.sort((function():*
         {
            var onSortByData:Function;
            return onSortByData = function(param1:Object, param2:Object):Number
            {
               var _loc4_:Number = Number(param1.createTime);
               var _loc3_:Number = Number(param2.createTime);
               if(_loc4_ < _loc3_)
               {
                  return -1;
               }
               if(_loc4_ > _loc3_)
               {
                  return 1;
               }
               return 0;
            };
         })());
      }
      
      private function getHasTeacher() : Boolean
      {
         if(accountInfoVo.teacherVo)
         {
            return true;
         }
         return false;
      }
      
      public function setNote(param1:Number, param2:String) : void
      {
         var _loc3_:Object = {
            "type":param1,
            "desc":refreshData(param2)
         };
         sendMessage("scene.socialHandler.setDescirbe",getNode,_loc3_);
      }
      
      private function getNode(param1:Object) : void
      {
         trace(param1);
         var _loc2_:Object = param1.accountInfo;
         if(_loc2_.hasOwnProperty("masterDesc"))
         {
            accountInfoVo.masterDesc = _loc2_.masterDesc;
         }
         if(_loc2_.hasOwnProperty("prenticeDesc"))
         {
            accountInfoVo.prenticeDesc = _loc2_.prenticeDesc;
         }
         CreateComponent.createAutoWarnBar("设置成功");
      }
      
      public function setRecommend() : void
      {
         var _loc1_:TeacherConditionVo = ItemVoManager.getIns().teacherConditionVos[0];
         if(accountInfoVo.level < _loc1_.level)
         {
            if(playInfo.p1.level <= accountInfoVo.level)
            {
               CreateComponent.createAutoWarnBar("等级不足");
            }
            else
            {
               CreateComponent.createAutoWarnBar("需要读档进来才能刷新数据");
            }
            return;
         }
         if(accountInfoVo.atkPoint < _loc1_.power)
         {
            if(BackpackModelManager.getIns().totalFight <= accountInfoVo.atkPoint)
            {
               CreateComponent.createAutoWarnBar("战力不足");
            }
            else
            {
               CreateComponent.createAutoWarnBar("需要读档进来才能刷新数据");
            }
            return;
         }
         sendMessage("scene.socialHandler.toSystemRecommend",getRecommend,{});
      }
      
      private function getRecommend(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("收徒请求已发送；（24小时内有效）");
      }
      
      public function setRecommendList() : void
      {
         sendMessage("scene.socialHandler.getMasterRecommendList",getRecommendList,{});
      }
      
      private function getRecommendList(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("scene.socialHandler.getMasterRecommendList",param1.list);
      }
      
      public function setApprentice(param1:Object) : void
      {
         sendMessage("scene.socialHandler.apprentice",getApprentice,param1);
      }
      
      private function getApprentice(param1:Object) : void
      {
         trace(param1);
         accountInfoVo.apprenticeCnt++;
         CreateComponent.createAutoWarnBar("拜师请求已发送，请等待对方审核");
         facade.sendNotification("scene.socialHandler.apprentice");
      }
      
      public function setApprenticeRequest(param1:Object) : void
      {
         sendMessage("scene.socialHandler.processApprenticeRequest",getApprenticeRequest,param1);
      }
      
      private function getApprenticeRequest(param1:Object) : void
      {
         trace(param1);
         var _loc3_:Number = Number(param1.targetId);
         if(_loc3_ > 0)
         {
            if(param1.hasOwnProperty("error"))
            {
               param1.isAgree = false;
               CreateComponent.createAutoWarnBar(param1.error);
            }
            else if(param1.isAgree == true)
            {
               CreateComponent.createAutoWarnBar("收徒成功");
            }
            else
            {
               CreateComponent.createAutoWarnBar("拒绝成功");
            }
         }
         var _loc4_:Boolean = false;
         if(param1.hasOwnProperty("targetIsOnline"))
         {
            _loc4_ = Boolean(param1.targetIsOnline);
         }
         var _loc2_:Object = {
            "targetId":_loc3_,
            "isAgree":param1.isAgree,
            "online":_loc4_
         };
         removeItemData(_loc2_);
         facade.sendNotification("scene.socialHandler.processApprenticeRequest");
      }
      
      private function removeItemData(param1:Object) : void
      {
         var _loc4_:FriendVo = null;
         var _loc3_:Number = Number(param1.targetId);
         var _loc2_:Boolean = Boolean(param1.isAgree);
         var _loc5_:Boolean = Boolean(param1.online);
         if(_loc3_ == 0)
         {
            _requests.length = 0;
         }
         else
         {
            _loc4_ = Unify.getObjByArray(_requests,"uid",_loc3_) as FriendVo;
            if(_loc4_)
            {
               _requests.splice(_requests.indexOf(_loc4_),1);
               if(_loc2_ == true)
               {
                  if(_loc4_.level >= 39)
                  {
                     _loc4_.status = 1;
                  }
                  _loc4_.online = _loc5_;
                  _students.push(_loc4_);
               }
            }
         }
      }
      
      public function setRemoveFriend(param1:Object) : void
      {
         sendMessage("scene.socialHandler.removeFriend",getRemoveFriend,param1);
      }
      
      private function getRemoveFriend(param1:Object) : void
      {
         trace(param1);
         var _loc2_:FriendVo = Unify.getObjByArray(_students,"uid",param1.targetId) as FriendVo;
         if(_loc2_)
         {
            _students.splice(_students.indexOf(_loc2_),1);
         }
         _loc2_ = Unify.getObjByArray(_friends,"uid",param1.targetId) as FriendVo;
         if(_loc2_)
         {
            _friends.splice(_friends.indexOf(_loc2_),1);
            if(_loc2_.type == 1)
            {
               accountInfoVo.teacherVo = null;
            }
         }
         facade.sendNotification("scene.socialHandler.removeFriend");
      }
      
      public function setChushi(param1:Object) : void
      {
         sendMessage("scene.socialHandler.chushi",getChushi,param1);
      }
      
      private function getChushi(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("出师成功");
         getTeacherGift(param1);
      }
      
      public function setTeacherData() : void
      {
         time = TimeFactory.getIns().createTime("teacherBodyData");
         if(time.time == 0)
         {
            sendMessage("scene.socialHandler.getUserShowFigure",getTeacherData,{
               "targetId":accountInfoVo.teacherVo.uid,
               "rid":accountInfoVo.teacherVo.rid
            });
            time.setTimeStart(10);
         }
         else
         {
            setTimeout(getTeacherData,100,teacherBodyData);
         }
      }
      
      public function getTeacherData(param1:Object) : void
      {
         teacherBodyData = param1;
         facade.sendNotification("scene.socialHandler.getUserShowFigure",param1.info.p1);
      }
      
      public function get requests() : Array
      {
         return _requests;
      }
      
      public function get students() : Array
      {
         return _students;
      }
      
      public function get brothers() : Array
      {
         return _brothers;
      }
      
      public function get hasTeacher() : Boolean
      {
         _hasTeacher = getHasTeacher();
         return _hasTeacher;
      }
      
      public function get accountInfoVo() : AccountInfoVo
      {
         return RecordNewManager.getIns().accountInfoVo;
      }
      
      public function setChatParivate(param1:FriendVo) : void
      {
         var _loc2_:ChatPrivateProxy = null;
         if(param1.online)
         {
            _loc2_ = facade.retrieveProxy("ChatPrivateProxy") as ChatPrivateProxy;
            _loc2_.push(param1);
            facade.sendNotification("CMD_CREATE_CHAT_PRIVATE");
         }
         else
         {
            CreateComponent.createAutoWarnBar("只有对方在线才能私聊");
         }
      }
      
      public function setPK(param1:FriendVo) : void
      {
         if(param1.online)
         {
            facade.sendNotification("qcCmdInvitePlayer",{
               "inviteeUserId":param1.uid,
               "isNew":true
            });
         }
         else
         {
            CreateComponent.createAutoWarnBar("只有对方在线才能切磋");
         }
      }
      
      public function setCheckPerson(param1:FriendVo) : void
      {
         var _loc2_:Object = {
            "uid":param1.uid,
            "rid":param1.rid
         };
         facade.sendNotification("CMD_CREATE_PERSON",_loc2_);
      }
      
      public function setStudentGift(param1:Object) : void
      {
         sendMessage("scene.socialHandler.getPrenticeLevelGift",getStudentGift,param1);
      }
      
      public function getStudentGift(param1:Object) : void
      {
         trace(param1);
         accountInfoVo.gift[param1.giftId] = param1.giftId;
         facade.sendNotification("CMD_GET_REWARD",param1);
         facade.sendNotification("scene.socialHandler.getPrenticeLevelGift");
      }
      
      public function getTeacherGift(param1:Object) : void
      {
         trace(param1);
         var _loc2_:Object = Unify.getObjByArray(_students,"uid",param1.targetId);
         if(_loc2_)
         {
            _loc2_.status = 1;
         }
         facade.sendNotification("CMD_GET_REWARD",param1);
         facade.sendNotification("scene.socialHandler.getPrenticeLevelGift");
      }
      
      private function refreshData(param1:String) : String
      {
         return param1;
      }
      
      public function setSecondPassWord(param1:Object, param2:String = "setRemoveFriend") : void
      {
         var warnBar:WarnBar;
         var data:Object = param1;
         var funName:String = param2;
         var warnStr:String = "";
         var myself:* = this;
         if(funName == "setRemoveFriend")
         {
            warnStr = "是否解除师徒关系?";
         }
         warnBar = CreateComponent.createWarnBar(warnStr);
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarn:Function;
            return onWarn = function(param1:MoonEvent):void
            {
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
               {
                  facade.sendNotification("CMD_SECOND_PASSWORD","PROXY_REQUEST","input");
               }
               else
               {
                  myself[funName](data);
               }
            };
         })());
      }
      
      public function get learnSkill() : Array
      {
         var _loc3_:LearnSkillVo = null;
         var _loc2_:IIterator = new ArrayIterator(ItemVoManager.getIns().learnSkillVos);
         var _loc1_:Array = [];
         while(_loc2_.hasNext())
         {
            _loc3_ = _loc2_.next() as LearnSkillVo;
            if(_loc1_.length != 2 && VipModelManager.getIns().vipVo.id == _loc3_.vip && _loc3_.day >= accountInfoVo.teacherVo.getDay())
            {
               if(_loc1_.length == 0)
               {
                  _loc1_.push(_loc3_);
               }
               else if(_loc1_[0].day == _loc3_.day)
               {
                  _loc1_.push(_loc3_);
               }
            }
         }
         return _loc1_;
      }
      
      public function setLearnSkill(param1:Object) : void
      {
         var warnBar:WarnBar;
         var data:Object = param1;
         var onWarn:* = function(param1:MoonEvent):void
         {
            sendMessageSPWByType("scene.socialHandler.learnSkill",getLearnSkill,data,param1 != null);
         };
         if(data.gem > 0)
         {
            warnBar = CreateComponent.createWarnBar("你确定使用" + data.gem + "点券学艺？");
            warnBar.newAddEventListener("sure",onWarn);
         }
         else
         {
            onWarn(null);
         }
      }
      
      public function getLearnSkill(param1:Object) : void
      {
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         UserModelManager.getIns().totalSpirit = param1.spirit;
         BuffSceneManager.getIns().data = param1;
         accountInfoVo.learnSkill = param1.learnSkill;
         facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         facade.sendNotification("scene.socialHandler.learnSkill");
         var _loc2_:BuffSceneConfigVo = ItemVoManager.getIns().getBuffSceneConfigVoById(param1.buffId);
         CreateComponent.createAutoWarnBar("学艺成功,获得" + _loc2_.name);
      }
   }
}

