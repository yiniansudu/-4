package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   
   public class E3362 extends E3278
   {
      
      private var _eff5:Boolean;
      
      private var _proSkill:SkillConfigVO;
      
      public function E3362()
      {
         super();
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         var _loc5_:Vector2D = null;
         var _loc3_:Vector.<Texture> = undefined;
         var _loc4_:BitmapSprite = null;
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            if(_AI)
            {
               _AI.destroy();
            }
            _eff5 = true;
            this.display.alpha = 1;
            _proSkill = param1;
            isReadyCanAI = false;
            this.display.visible = false;
            GameFrame.juggler.delayCall(addsss,1254);
            _loc5_ = this.position.clone();
            _loc3_ = _assetDict["ac"]["effect5"];
            _loc4_ = new BitmapSprite(_loc3_);
            _loc4_.x = _loc5_.x;
            _loc4_.y = _loc5_.y;
            GameFrame.juggler.add(_loc4_);
            _loc4_.loop = false;
            _loc4_.playCompleteRemove = true;
            BattleMap.Ins.addChild(_loc4_);
            GameFrame.juggler.delayCall(show,1485);
         }
      }
      
      private function show() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.display.visible = true;
         _eff5 = false;
         isReadyCanAI = true;
         toIdle();
      }
      
      private function addsss() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         checkZhaoHuan(_proSkill);
      }
   }
}

