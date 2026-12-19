package viewers.entitys.man.enemys
{
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4117 extends MonsterEntity
   {
      
      private var isSkill5:Boolean;
      
      private var skill4_showLayers:Array;
      
      private var skill5_showLayers:Array;
      
      private var showLayer4Time:int;
      
      private var showLayer5Time:int;
      
      private var skill4_showLayerTime:int;
      
      private var skill5_showLayerTime:int;
      
      public function E4117()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill4_showLayers = this.userVo.configVo.param2.skill4.showLayers;
               this.skill4_showLayerTime = this.userVo.configVo.param2.skill4.showLayerTime;
               this.skill5_showLayers = this.userVo.configVo.param2.skill5.showLayers;
               this.skill5_showLayerTime = this.userVo.configVo.param2.skill5.showLayerTime;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(isSkill5 && currentActionState != 75)
         {
            toResumeAI();
            this.isCloseAI = false;
            isSkill5 = false;
         }
         if(showLayer4Time > 0)
         {
            showLayer4Time -= param1;
            if(showLayer4Time <= 0 || isDie)
            {
               showBgs(this.skill4_showLayers,false);
            }
         }
         if(showLayer5Time > 0)
         {
            showLayer5Time -= param1;
            if(showLayer5Time <= 0 || isDie)
            {
               showBgs(this.skill5_showLayers,false);
            }
         }
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param1.id == this.protectSkillConfigVo.id)
         {
            toPauseAI();
            isCloseAI = true;
            toAttack(75);
            isSkill5 = true;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         showLayer4Time = skill4_showLayerTime;
         showBgs(this.skill4_showLayers,true);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         showLayer5Time = skill5_showLayerTime;
         showBgs(this.skill5_showLayers,true);
      }
      
      private function showBgs(param1:Array, param2:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc3_:TMXLayer = null;
         var _loc4_:MovieClip = null;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = this.getBgByName(param1[_loc5_]);
            if(_loc3_)
            {
               _loc3_.visible = param2;
               if(_loc3_.ar)
               {
                  _loc3_.ar.animation.gotoAndPlay("idle");
               }
               else
               {
                  _loc4_ = _loc3_.getChildAt(0) as MovieClip;
                  if(_loc4_ && param2)
                  {
                     _loc4_.gotoAndPlay(1);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

