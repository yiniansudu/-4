package viewers.entitys.weapons
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EventManager;
   import flash.utils.getDefinitionByName;
   import models.managers.BattleModelManager;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleVo;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.skills.szs.SZRes;
   import viewers.entitys.weapons.titles.Title_zhuxieling;
   
   public class TakeTitle implements IAnimatable
   {
      
      private var _titleVo:TitleVo;
      
      private var param:Object;
      
      private var target:RoleEntity;
      
      private var userVo:UserVO;
      
      private var _time:Number;
      
      private var _skillNum:int;
      
      private var _all:Array = [];
      
      private var _titleId:int;
      
      public function TakeTitle(param1:UserVO, param2:int)
      {
         super();
         this.userVo = param1;
         _titleVo = ItemVoManager.getIns().getTitleVoById(param2);
         this._titleId = param2;
         if(this._titleVo.param)
         {
            this.param = JSON.parse(this._titleVo.param);
            this.param;
         }
      }
      
      public function get titleId() : int
      {
         return _titleId;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(!getAssetReady())
         {
            return;
         }
         this._time += param1;
         _loc2_ = 0;
         while(_loc2_ < _all.length)
         {
            _all[_loc2_].advanceTime(param1);
            _loc2_++;
         }
      }
      
      public function start() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:Class = null;
         var _loc2_:* = undefined;
         this._time = 0;
         if(!target)
         {
            this.target = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.entitieId) as RoleEntity;
         }
         if(param)
         {
            _loc4_ = 0;
            while(_loc4_ < param.length)
            {
               _loc3_ = param[_loc4_];
               if(_loc3_.effect_type == 1)
               {
                  loadRes();
               }
               if(_loc3_.hasOwnProperty("type"))
               {
                  Title_zhuxieling;
                  _loc1_ = getDefinitionByName("viewers.entitys.weapons.titles.Title_" + _loc3_.type) as Class;
                  _loc2_ = new _loc1_(this.userVo,_loc3_);
                  _all.push(_loc2_);
               }
               _loc4_++;
            }
            EventManager.on("evt_title_releaseSkill",this.evt_title_releaseSkill);
         }
      }
      
      private function evt_title_releaseSkill(param1:Object) : void
      {
         var _loc3_:Number = Number(param1.eid);
         if(this.userVo.entitieId != _loc3_)
         {
            return;
         }
         var _loc2_:Number = Number(param1.skillId);
         this.releaseSkill(_loc2_);
      }
      
      private function releaseSkill(param1:int) : void
      {
         var _loc2_:SkillConfigVO = SkillModelManager.getIns().getSkillConfigVOByID(param1);
         this.target.releaseSkc(_loc2_,true);
      }
      
      public function getSkillIds() : Array
      {
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         var _loc4_:Array = [];
         if(!param)
         {
            return _loc4_;
         }
         _loc6_ = 0;
         while(_loc6_ < param.length)
         {
            _loc3_ = param[_loc6_];
            if(_loc3_.effect_type == 1)
            {
               _loc1_ = _loc3_.trigger || [];
               _loc5_ = 0;
               while(_loc5_ < _loc1_.length)
               {
                  _loc2_ = _loc1_[_loc5_];
                  if(_loc2_.skillId > 0)
                  {
                     _loc4_.push(_loc2_.skillId);
                  }
                  _loc5_++;
               }
            }
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function loadRes() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = this.getSkillIds();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _skillNum = _skillNum + 1;
            new SZRes(_loc1_[_loc2_],onFacComplete);
            _loc2_++;
         }
      }
      
      private function onFacComplete(param1:*) : void
      {
         _skillNum = _skillNum - 1;
         if(_skillNum == 0)
         {
            SimpleTextLog.getIns().log2("TakeTitle onFacComplete");
         }
      }
      
      public function getAssetReady() : Boolean
      {
         return _skillNum == 0;
      }
      
      public function destroy() : void
      {
         this.target = null;
         this.userVo = null;
         EventManager.off("evt_title_releaseSkill",this.evt_title_releaseSkill);
         while(_all.length > 0)
         {
            _all[0].destroy();
            _all.shift();
         }
         _all = null;
      }
   }
}

