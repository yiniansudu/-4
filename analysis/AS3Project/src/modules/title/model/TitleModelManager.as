package modules.title.model
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.configs.LevelConfigVO;
   import models.managers.BuffSceneManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleOpenVo;
   import models.vo.module.TitleVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import modules.union.model.UnionModelManager;
   import modules.utils.Unify;
   
   public class TitleModelManager extends Singleton
   {
      
      public var titleOpenVos:Vector.<TitleOpenVo>;
      
      public var allTitleVos:Vector.<TitleVo> = new Vector.<TitleVo>();
      
      public var activeTitleVos:Vector.<TitleVo> = new Vector.<TitleVo>();
      
      private var _titleVoDic:Dictionary;
      
      public function TitleModelManager()
      {
         super();
      }
      
      public static function getIns() : TitleModelManager
      {
         return Singleton.getIns(TitleModelManager);
      }
      
      public function getTitleOpenVoByAT1(param1:int) : TitleOpenVo
      {
         var _loc3_:TitleOpenVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < titleOpenVos.length)
         {
            _loc3_ = titleOpenVos[_loc2_];
            if(_loc3_.attributeT1 == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getTitleOpenVoByAT2(param1:int) : TitleOpenVo
      {
         var _loc3_:TitleOpenVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < titleOpenVos.length)
         {
            _loc3_ = titleOpenVos[_loc2_];
            if(_loc3_.attributeT2 == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getTitleOpenVoById(param1:int) : TitleOpenVo
      {
         var _loc3_:TitleOpenVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < titleOpenVos.length)
         {
            _loc3_ = titleOpenVos[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getTitleVoById(param1:int) : TitleVo
      {
         return ItemVoManager.getIns().getTitleVoById(param1);
      }
      
      public function changeTitleStatus(param1:int, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc4_:TitleVo = null;
         var _loc3_:BagVO = UserModelManager.getIns().getCurretPlayerInfo().titleBag;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.itemVos.length)
         {
            _loc5_ = _loc3_.itemVos[_loc6_];
            if(_loc5_.id == param1)
            {
               _loc5_.status = param2;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < activeTitleVos.length)
         {
            _loc4_ = activeTitleVos[_loc6_];
            if(_loc4_.id == param1)
            {
               _loc4_.status = param2;
            }
            _loc6_++;
         }
      }
      
      public function pushTitleStatus(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc11_:TitleVo = null;
         var _loc10_:int = 0;
         var _loc13_:ItemVo = null;
         var _loc8_:UserVO = null;
         var _loc7_:TitleVo = null;
         var _loc2_:TitleVo = null;
         var _loc5_:ItemVo = null;
         if(UserModelManager.getIns().getCurretPlayerInfo().titleBag == null)
         {
            UserModelManager.getIns().getCurretPlayerInfo().titleBag = new BagVO();
         }
         var _loc3_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().titleBag.itemVos;
         var _loc6_:ItemVo = new ItemVo();
         _loc6_.buildFromObject(param1.title);
         var _loc12_:TitleVo = getTitleVoById(_loc6_.id);
         var _loc4_:Boolean = true;
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc11_ = getTitleVoById(_loc3_[_loc9_].id);
            if(_loc12_.series == _loc11_.series)
            {
               _loc3_.splice(_loc9_,1,_loc6_);
               activeTitleVos.splice(_loc9_,1,_loc12_);
               _loc4_ = false;
            }
            _loc9_++;
         }
         if(_loc4_)
         {
            UserModelManager.getIns().getCurretPlayerInfo().titleBag.addItem(_loc6_);
            activeTitleVos.push(_loc12_);
         }
         if(param1.equipTitle)
         {
            _loc10_ = int(param1.pNum);
            if(_loc10_ == 1)
            {
               _loc8_ = UserModelManager.getIns().getCurretPlayerInfo().p1;
            }
            else
            {
               _loc8_ = UserModelManager.getIns().getCurretPlayerInfo().p2;
            }
            _loc13_ = _loc8_.equipments.title;
            if(_loc13_)
            {
               _loc7_ = ItemVoManager.getIns().getTitleVoById(_loc13_.id);
               _loc2_ = ItemVoManager.getIns().getTitleVoById(param1.equipTitle.id);
               if(_loc7_.series == _loc2_.series)
               {
                  _loc5_ = new ItemVo();
                  _loc5_.buildFromObject(param1.equipTitle);
                  _loc8_.equipments.removeItemById(_loc13_.id);
                  _loc8_.equipments.addItem(_loc5_);
               }
            }
         }
      }
      
      public function seek(param1:Object) : Object
      {
         var _loc8_:TitleOpenVo = null;
         var _loc4_:Vector.<TitleVo> = undefined;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Object = {};
         var _loc2_:int = int(param1);
         if(String(_loc2_).substr(0,1) == "1")
         {
            _loc7_ = titleOpenVos.length - 1;
            while(_loc7_ > 0)
            {
               _loc8_ = titleOpenVos[_loc7_];
               if(_loc8_.type == 7)
               {
                  if(_loc8_.attributeT1 == _loc2_)
                  {
                     _loc2_ = _loc8_.id;
                     break;
                  }
               }
               _loc7_--;
            }
            _loc4_ = allTitleVos;
         }
         else
         {
            _loc4_ = activeTitleVos;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            if(_loc2_ == _loc4_[_loc6_].id)
            {
               _loc3_ = _loc6_ + 1;
               _loc5_.index = _loc3_;
               _loc5_.page = int(_loc3_ / 8);
               _loc5_.select = _loc6_ % 8;
               break;
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function checkTitleIsOpen(param1:TitleVo) : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:Vector.<LevelConfigVO> = undefined;
         var _loc7_:int = 0;
         var _loc6_:LevelConfigVO = null;
         var _loc4_:ItemVo = null;
         if(param1.is2pShow == 1 && Unify.hasP2 == false)
         {
            return false;
         }
         var _loc2_:TitleOpenVo = getTitleOpenVoById(param1.id);
         switch(_loc2_.type - 1)
         {
            case 0:
            case 1:
            case 2:
            case 3:
               break;
            case 4:
               _loc3_ = LevelModelManager.getIns().getAllPassLevel();
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  _loc6_ = _loc3_[_loc7_];
                  if(_loc6_.id == _loc2_.attributeT1)
                  {
                     return true;
                  }
                  _loc7_++;
               }
               break;
            case 5:
               break;
            case 6:
               _loc5_ = _loc2_.attributeT1;
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc5_);
               if(_loc4_ && _loc4_.count >= _loc2_.attributeT2)
               {
                  return true;
               }
               break;
            case 8:
               if(UnionModelManager.getIns().unionData)
               {
                  if(UnionModelManager.getIns().unionData.camp > 0)
                  {
                     if(UnionModelManager.getIns().unionData.level >= _loc2_.attributeT1)
                     {
                        return true;
                     }
                  }
               }
         }
         return false;
      }
      
      public function checkAllTitleIsOpen() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < allTitleVos.length)
         {
            if(checkTitleIsOpen(allTitleVos[_loc1_]))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function setTitleBuff1(param1:Object) : void
      {
         if(param1.buffs)
         {
            BuffSceneManager.getIns().data = param1;
            ApplicationFacade.getInstance().sendNotification("NF_UPDATE_BUFF_SCENE");
         }
      }
      
      public function takeJumpWalkSpeedTitle() : Array
      {
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc1_:TitleVo = null;
         var _loc4_:Array = [0,0];
         var _loc2_:BagVO = UserModelManager.getIns().getCurretPlayerInfo().titleBag;
         if(_loc2_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc2_.itemVos.length)
            {
               _loc3_ = _loc2_.itemVos[_loc5_];
               _loc1_ = TitleModelManager.getIns().getTitleVoById(_loc3_.id);
               if(_loc1_.jumpSpeed1 > 0)
               {
                  if(_loc1_.jumpSpeed1 > _loc4_[0])
                  {
                     _loc4_[0] = _loc1_.jumpSpeed1;
                  }
               }
               if(_loc1_.walkSpeed > 0 && _loc1_.walkSpeed > _loc4_[1])
               {
                  _loc4_[1] = _loc1_.walkSpeed;
               }
               _loc5_++;
            }
         }
         return _loc4_;
      }
   }
}

