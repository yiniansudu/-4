package modules.activity.controller
{
   import com.game.engine.utils.SimpleTextLog;
   import controllers.SecondPassWordCmd;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import modules.sword.model.SwordModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AgainFightCmd extends SimpleCommand
   {
      
      private var levo:LevelConfigVO;
      
      private var YB:Number;
      
      private var cb:Object;
      
      private var alawyCb:Object;
      
      private var fail:Object;
      
      private var exeData:Object;
      
      public function AgainFightCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var type:String;
         var addStr:String;
         var space:String;
         var str:String;
         var obj1:Object;
         var warnBar:WarnBar;
         var notification:INotification = param1;
         exeData = notification.getBody();
         "AGAIN_FIGHT";
         levo = LevelModelManager.getIns().getLevelByID(notification.getBody().copyId);
         YB = notification.getBody().YB;
         type = notification.getType();
         if(YB > UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
         {
            CreateComponent.createAutoWarnBar("",3,49);
            return;
         }
         addStr = "";
         space = "";
         if(levo.id == 2003)
         {
            space = "     ";
            addStr = "<br>（原有掉宝率加成将被新获得的掉宝率加成替换）";
         }
         else if(levo.id == 2020)
         {
            space = "    ";
            addStr = "<br>（原有的灵魂加成将被新获得的灵魂加成替换）";
         }
         else if(levo.id == 2046)
         {
            space = "    ";
            addStr = "<br>（原有的经验加成将被新获得的经验加成替换）";
         }
         str = "点券再次挑战";
         if(type == "-1")
         {
            str = "点券挑战";
         }
         if(levo.canEquipSword == false)
         {
            obj1 = SwordModelManager.getIns().getHasSword();
            if(obj1)
            {
               CreateComponent.createAutoWarnBar("携带诛仙剑阵无法进入罗汉堂副本");
               return;
            }
         }
         warnBar = CreateComponent.createWarnBar(space + "你确定花费" + YB + str + levo.name + "吗？" + addStr);
         warnBar.newAddEventListener("sure",onWarnBar);
         cb = notification.getBody().cb;
         fail = notification.getBody().fail;
         alawyCb = notification.getBody().alawyCb;
         if(fail)
         {
            warnBar.newAddEventListener("cancel",function():void
            {
               fail && fail();
            });
         }
      }
      
      private function getPropId(param1:int) : int
      {
         if(param1 == 2015)
         {
            return 900000002;
         }
         if(param1 == 2016)
         {
            return 900000003;
         }
         if(param1 == 2017)
         {
            return 900000004;
         }
         if(param1 == 2018)
         {
            return 900000005;
         }
         if(param1 == 2019)
         {
            return 900000006;
         }
         if(param1 == 2007)
         {
            return 900000007;
         }
         if(param1 == 2003)
         {
            return 900000008;
         }
         if(param1 == 2020)
         {
            return 900000009;
         }
         if(param1 == 2001)
         {
            return 900000010;
         }
         return -1;
      }
      
      private function onWarnBar(param1:MoonEvent) : void
      {
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         var onInputComplete:* = function():void
         {
            alawyCb && alawyCb();
            if(levo.isPantao() || levo.isPantao2() || levo.isMiJingHard)
            {
               levo.addCount();
            }
            else
            {
               levo.dailyCount = levo.dailyCountMax - 1;
            }
            SimpleTextLog.getIns().log2("levo.dailyCount=" + (levo.dailyCount + "/" + levo.dailyCountMax));
            facade.sendNotification("CMD_PROPLIST_COLLECT",{
               "itemId":getPropId(levo.id),
               "YB":YB
            },"AGAIN_FIGHT");
            facade.sendNotification("cmdCreateBattle",levo.id,"-1");
            facade.sendNotification("CLOSE_MAIN");
         };
         cb && cb();
         warnBar = e.currentTarget as WarnBar;
         warnBar.newRemoveEventListener("sure",onWarnBar);
         if(exeData.hasOwnProperty("noInput") && exeData.noInput == true)
         {
            onInputComplete();
         }
         else if(Unify.hasSaveSW)
         {
            onInputComplete();
         }
         else
         {
            SecondPassWordCmd.doSecond(null,{},null,onInputComplete);
         }
      }
   }
}

