package viewers.container.uis
{
   import com.bit101.components.Label;
   import com.bit101.components.VBox;
   import com.bit101.components.Window;
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import flash.display.DisplayObjectContainer;
   import models.vo.AttackInfoVO;
   
   public class DamageDebugWindow extends Window implements IAnimatable
   {
      
      private var totalDmg:int;
      
      private var started:Boolean;
      
      private var lastTime:Number;
      
      private var _miaoDmg:int;
      
      private var _fengDmg:int;
      
      private var _fengDmgs:Array = [];
      
      private var labTotal:Label;
      
      private var labMiao:Label;
      
      private var labFeng:Label;
      
      private var skills:Object = {};
      
      private var v:VBox;
      
      private var startTime:Number;
      
      private var labTime:Label;
      
      private var labPerSec:Label;
      
      private var labMp:Label;
      
      private var _fenMp:int;
      
      public function DamageDebugWindow(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:String = "Window")
      {
         super(param1,param2,param3,param4);
         v = new VBox(this);
         labTime = new Label(v);
         labTotal = new Label(v);
         labMiao = new Label(v);
         labFeng = new Label(v);
         labPerSec = new Label(v);
         labMp = new Label(v);
         this.height = 400;
      }
      
      public function showMp(param1:AttackInfoVO) : void
      {
         _fenMp += param1.damageValue;
      }
      
      public function showAtt(param1:AttackInfoVO) : void
      {
         var _loc2_:Label = null;
         if(!started)
         {
            started = true;
            GameFrame.juggler.add(this);
            lastTime = GameFrame.gameTime;
            startTime = GameFrame.gameTime;
         }
         if(GameFrame.gameTime - lastTime > 1000)
         {
            _miaoDmg = 0;
         }
         if(GameFrame.gameTime - startTime >= 60000)
         {
            _fengDmgs.push(_fengDmg);
            _loc2_ = new Label(v);
            _loc2_.text = _fengDmgs.length + "分钟伤害：" + _fengDmg;
            _loc2_ = new Label(v);
            _loc2_.text = "1分钟秒伤 ：" + _fengDmg / 60;
            _loc2_ = new Label(v);
            _loc2_.text = "1分钟耗蓝：" + _fenMp;
            _fengDmg = 0;
            _fenMp = 0;
            startTime = GameFrame.gameTime;
         }
         _miaoDmg += param1.damageValue;
         _fengDmg += param1.damageValue;
         this.totalDmg += param1.damageValue;
         labTotal.text = "总伤害：" + totalDmg;
         labMiao.text = "每秒累计伤害：" + _miaoDmg;
         labFeng.text = "每分钟累计伤害：" + _fengDmg;
         if(!skills[param1.attSkill.id])
         {
            skills[param1.attSkill.id] = [new Label(v),0,0];
         }
         var _loc3_:int = 1;
         var _loc4_:Number = skills[param1.attSkill.id][_loc3_] + param1.damageValue;
         skills[param1.attSkill.id][_loc3_] = _loc4_;
         skills[param1.attSkill.id][2]++;
         skills[param1.attSkill.id][0].text = param1.attSkill.name + "_伤害：" + skills[param1.attSkill.id][1] + "_打击次数：" + skills[param1.attSkill.id][2];
         this.width = v.width < 10 ? 200 : v.width;
         this.height = v.height + 40;
         lastTime = GameFrame.gameTime;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(started)
         {
            this.labTime.text = "time：" + int((GameFrame.gameTime - startTime) / 1000) + "s";
         }
      }
   }
}

