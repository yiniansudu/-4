package modules.title.controller
{
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleOpenVo;
   import models.vo.module.TitleVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.title.model.TitleModelManager;
   import modules.union.model.UnionDataVo;
   import modules.union.model.UnionModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TitleAllCollectCmd extends SimpleCommand
   {
      
      public function TitleAllCollectCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "TITLE_ALL_COLLECT";
         TitleModelManager.getIns().allTitleVos.length = 0;
         TitleModelManager.getIns().activeTitleVos.length = 0;
         collectActiveTitle();
         checkAllTitle();
      }
      
      private function collectActiveTitle() : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc1_:TitleVo = null;
         var _loc2_:BagVO = UserModelManager.getIns().getCurretPlayerInfo().titleBag;
         if(_loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.itemVos.length)
            {
               _loc3_ = _loc2_.itemVos[_loc4_];
               _loc1_ = TitleModelManager.getIns().getTitleVoById(_loc3_.id);
               _loc1_.status = _loc3_.status;
               TitleModelManager.getIns().activeTitleVos.push(_loc1_);
               _loc4_++;
            }
         }
      }
      
      private function checkAllTitle() : void
      {
         var _loc4_:TitleVo = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Array = [];
         _loc5_ = 50;
         while(_loc5_ >= 1)
         {
            _loc6_.length = 0;
            _loc4_ = null;
            for each(var _loc1_:TitleVo in ItemVoManager.getIns().titleVos)
            {
               if(_loc1_.series == _loc5_)
               {
                  _loc6_.push(_loc1_);
               }
            }
            _loc2_ = int(TitleModelManager.getIns().activeTitleVos.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc1_ = TitleModelManager.getIns().activeTitleVos[_loc3_];
               if(_loc1_.series == _loc5_)
               {
                  _loc4_ = _loc1_;
               }
               _loc3_++;
            }
            if(_loc6_.length > 0)
            {
               checkAllTitleByActive(_loc6_,_loc4_);
            }
            _loc5_--;
         }
         facade.sendNotification("UPDATE_ALL_TITLE");
      }
      
      private function checkAllTitleByActive(param1:Array, param2:TitleVo) : void
      {
         var _loc5_:int = 0;
         var _loc4_:TitleVo = null;
         var _loc3_:TitleVo = null;
         if(param2)
         {
            _loc5_ = 0;
            while(_loc5_ < param1.length)
            {
               _loc4_ = param1[_loc5_];
               if(_loc4_.id == param2.id)
               {
                  if(int(_loc5_ + 1) < param1.length)
                  {
                     TitleModelManager.getIns().allTitleVos.push(param1[_loc5_ + 1]);
                  }
                  return;
               }
               _loc5_++;
            }
         }
         else if(param1.length > 0 && param2 == null)
         {
            _loc3_ = param1[0];
            if(_loc3_.type == 9)
            {
               collectUnion(param1);
            }
            else
            {
               TitleModelManager.getIns().allTitleVos.push(_loc3_);
            }
         }
      }
      
      private function collectRoleFight() : void
      {
      }
      
      private function collectRoleLevel() : void
      {
      }
      
      private function collectCopy() : void
      {
         var _loc6_:int = 0;
         var _loc5_:LevelConfigVO = null;
         var _loc2_:TitleOpenVo = null;
         var _loc1_:TitleVo = null;
         var _loc4_:Boolean = false;
         var _loc3_:Vector.<LevelConfigVO> = LevelModelManager.getIns().getAllPassLevel();
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            _loc2_ = TitleModelManager.getIns().getTitleOpenVoByAT1(_loc5_.id);
            if(_loc2_ && _loc2_.type == 5)
            {
               _loc1_ = TitleModelManager.getIns().getTitleVoById(_loc2_.id);
               _loc4_ = isActive(_loc1_.id);
               if(_loc4_ == false)
               {
                  TitleModelManager.getIns().allTitleVos.push(_loc1_);
               }
            }
            _loc6_++;
         }
      }
      
      private function collectProp() : void
      {
      }
      
      private function collectUnion(param1:Array) : void
      {
         var _loc6_:int = 0;
         var _loc3_:TitleOpenVo = null;
         var _loc2_:TitleVo = null;
         var _loc4_:Boolean = false;
         var _loc5_:UnionDataVo = UnionModelManager.getIns().unionData;
         if(_loc5_ && _loc5_.camp > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < param1.length)
            {
               _loc3_ = TitleModelManager.getIns().getTitleOpenVoById(param1[_loc6_].id);
               if(_loc3_.type == 9)
               {
                  if(_loc3_.attributeT2 == _loc5_.camp)
                  {
                     if(_loc3_.attributeT1 == 2)
                     {
                        _loc2_ = TitleModelManager.getIns().getTitleVoById(_loc3_.id);
                        if(TitleModelManager.getIns().allTitleVos.indexOf(_loc2_) == -1)
                        {
                           _loc4_ = isActive(_loc2_.id);
                           if(_loc4_ == false)
                           {
                              TitleModelManager.getIns().allTitleVos.push(_loc2_);
                           }
                        }
                     }
                  }
               }
               _loc6_++;
            }
         }
      }
      
      private function isActive(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:BagVO = UserModelManager.getIns().getCurretPlayerInfo().titleBag;
         if(_loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.itemVos.length)
            {
               _loc3_ = _loc2_.itemVos[_loc4_];
               if(_loc3_.id == param1)
               {
                  return true;
               }
               _loc4_++;
            }
            return false;
         }
         return false;
      }
   }
}

