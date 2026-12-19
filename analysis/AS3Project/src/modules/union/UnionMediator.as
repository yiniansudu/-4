package modules.union
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.managers.PlatformManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.npcChange.NpcChangeMediator;
   import modules.union.model.UnionDataVo;
   import modules.union.model.UnionModelManager;
   import modules.union.view.AddContributeMediator;
   import modules.union.view.CreateUnionMediator;
   import modules.union.view.MyUnionMediator;
   import modules.union.view.PersonLogMediator;
   import modules.union.view.RecommendMediator;
   import modules.union.view.UnionCampMediator;
   import modules.union.view.UnionContributeMediator;
   import modules.union.view.UnionIntroduceMediator;
   import modules.union.view.UnionListMediator;
   import modules.union.view.UnionLogMediator;
   import modules.union.view.UnionMemberMediator;
   import modules.union.view.UnionSetApplyMediator;
   import modules.union.view.UnionWelfareMediator;
   import modules.unionDecorate.model.UnionDecModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionMediator extends MediatorBasic
   {
      
      public static var MName:String;
      
      private var _viewer:UnionModule;
      
      private var _type:int = -1;
      
      public function UnionMediator(param1:String = null, param2:Object = null)
      {
         MName = NAME = "UnionMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as UnionModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_wdlm").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lmlb").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cjlm").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jrlm").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         openView();
      }
      
      private function backFunction() : void
      {
         trace("拜师");
         facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":167});
         facade.removeMediator(NAME);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new CreateUnionMediator("CREATE_UNION_MEDIATOR",_viewer));
         facade.registerMediator(new UnionListMediator("UNION_LIST_MEDIATOR",_viewer));
         facade.registerMediator(new MyUnionMediator("MY_UNION_MEDIATOR",_viewer));
         facade.registerMediator(new UnionContributeMediator("UNION_CONTRIBUTE_MEDIATOR",_viewer));
         facade.registerMediator(new UnionMemberMediator("UNION_MEMBER_MEDIATOR",_viewer));
         facade.registerMediator(new UnionWelfareMediator("UNION_WELFARE_MEDIATOR",_viewer));
         facade.registerMediator(new UnionCampMediator("UNION_CAMP_MEDIATOR",_viewer));
         facade.registerMediator(new UnionIntroduceMediator("UNION_INTRODUCE_MEDIATOR",_viewer));
         facade.registerMediator(new AddContributeMediator("UNION_ADD_CONTRIBUTE",_viewer));
         facade.registerMediator(new UnionLogMediator("UNION_LOG",_viewer));
         facade.registerMediator(new UnionSetApplyMediator("UNION_SETAPPLY",_viewer));
         facade.registerMediator(new RecommendMediator("UNION_RECOMMEND",_viewer));
         facade.registerMediator(new PersonLogMediator("UNION_PERSON_LOG",_viewer));
         facade.registerMediator(new NpcChangeMediator("CMD_CREATE_NPCCHANGE",_viewer.npcMain));
         facade.sendNotification("OPEN_NPCCHANGE",{
            "x":130,
            "y":150,
            "npcId":2020
         });
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("CLOSE_MAIN" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CLOSE_MAIN");
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         facade.sendNotification("CLOSE_VIEW");
         _viewer.hideMain();
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_wdlm":
               facade.sendNotification("OPEN_MY_UNION");
               break;
            case "btn_lmlb":
               facade.sendNotification("OPEN_UNION_LIST");
               break;
            case "btn_cjlm":
               facade.sendNotification("OPEN_CREATE_UNION");
               break;
            case "btn_jrlm":
               facade.sendNotification("OPEN_UNION_LIST");
         }
      }
      
      private function openView() : void
      {
         _viewer.hideMain();
         switch(_type)
         {
            case 0:
               if(UnionModelManager.getIns().unionId == "NONE" || UnionModelManager.getIns().unionId == null)
               {
                  _viewer.showMain(0);
                  PlatformManager.getIns().requestMedal(false);
               }
               else
               {
                  if(UnionDataVo.getRemoveMedalId() != 0)
                  {
                     PlatformManager.getIns().requestMedal(false);
                  }
                  requestMyUnion();
               }
               break;
            case 2:
               requestMyUnion();
               break;
            case 3:
               facade.sendNotification("OPEN_UNION_LIST");
         }
      }
      
      private function requestMyUnion() : void
      {
         var _loc1_:RequestVO = new RequestVO("league.leagueHandler.getLeagueInfo1",{},getUnionInfoFunction);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function getUnionInfoFunction(param1:Object) : void
      {
         if(param1.leagueInfo == null)
         {
            CreateComponent.createAutoWarnBar("联盟数据异常请联系GM");
            removeMySelf();
            return;
         }
         UnionModelManager.getIns().setUnionData(param1.leagueInfo);
         UnionModelManager.getIns().setLandInfo(param1.leagueInfo.plantLandInfo,param1.time);
         UnionDecModelManager.getIns().setData(param1.leagueInfo);
         PlatformManager.getIns().requestMedal(true);
         trace("得到自己联盟的排名---开始请求个人在联盟中的数据");
         var _loc2_:RequestVO = new RequestVO("league.leagueHandler.getUserLeagueInfo",{},getUnionPensonInfo);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function getUnionPensonInfo(param1:Object) : void
      {
         trace("得到个人在联盟中的数据");
         if(param1.userInfo == null)
         {
            CreateComponent.createAutoWarnBar("联盟数据异常请联系GM");
            removeMySelf();
            return;
         }
         UnionModelManager.getIns().setPersonData(param1.userInfo);
         UnionModelManager.getIns().personData.unionBuffDayNum = param1.unionBuffDayNum || 0;
         if(_type == 2)
         {
            facade.sendNotification("OPEN_MY_UNION");
         }
         else
         {
            _viewer.showMain(1);
         }
      }
      
      public function set type(param1:int) : void
      {
         _type = param1;
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("CREATE_UNION_MEDIATOR");
         facade.removeMediator("UNION_LIST_MEDIATOR");
         facade.removeMediator("MY_UNION_MEDIATOR");
         facade.removeMediator("UNION_CONTRIBUTE_MEDIATOR");
         facade.removeMediator("UNION_MEMBER_MEDIATOR");
         facade.removeMediator("UNION_WELFARE_MEDIATOR");
         facade.removeMediator("UNION_CAMP_MEDIATOR");
         facade.removeMediator("UNION_INTRODUCE_MEDIATOR");
         facade.removeMediator("UNION_ADD_CONTRIBUTE");
         facade.removeMediator("UNION_LOG");
         facade.removeMediator("UNION_SETAPPLY");
         facade.removeMediator("UNION_RECOMMEND");
         facade.removeMediator("UNION_PERSON_LOG");
         facade.removeMediator("CMD_CREATE_NPCCHANGE");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

