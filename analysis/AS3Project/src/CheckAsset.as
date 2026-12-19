package
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.system.System;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.configs.LevelConfigVO;
   import models.managers.DragonResourceManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.HorseConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.NpcConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import models.vo.players.Equipment;
   
   public class CheckAsset extends Sprite
   {
      
      public static var OLD_MAN_RESOURCE:Array = [];
      
      private var _mans:Array;
      
      private var _lastTime:Number;
      
      private var levo:LevelConfigVO;
      
      private var szurl:Array = [];
      
      private var _mans2:Array;
      
      private var _newarr:Array;
      
      private var url12s:Array;
      
      public function CheckAsset()
      {
         super();
      }
      
      protected function onLoadC2(param1:Event) : void
      {
         trace("event",param1);
      }
      
      private function oncc(... rest) : void
      {
         var _loc4_:XML = new XML(rest[0].data);
         var _loc3_:XML = _loc4_.RECORD[0];
         trace(_loc3_.children().length());
         for each(var _loc2_ in _loc3_.children())
         {
            trace("item: ",_loc2_.name(),_loc2_.text());
         }
         trace(_loc4_);
      }
      
      private function getMansURls(param1:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = ManModelManager.getIns().getManById(param1[_loc5_],null).resourcesId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc3_);
            _loc2_ = _loc2_.concat(_loc4_.getManBattleURLS());
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function getMans12URls(param1:Array) : Object
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc6_:Object = null;
         _loc6_ = null;
         var _loc2_:Object = {};
         _loc2_["bytes"] = [];
         _loc2_["pic"] = [];
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc3_ = ManModelManager.getIns().getManById(param1[_loc8_],null).resourcesId;
            _loc5_ = ResourceManager.getIns().getResourcesByID(_loc3_);
            if(_loc5_.resourceType == 12)
            {
               _loc2_["bytes"] = _loc2_["bytes"].concat(_loc5_.getManBattleURL());
               _loc6_ = _loc5_.getManBattle2URL();
               if(_loc6_)
               {
                  for each(var _loc4_:Array in _loc6_)
                  {
                     _loc2_["bytes"].push(_loc4_[0]);
                     _loc2_["bytes"].push(_loc4_[1]);
                     _loc2_["pic"].push(_loc4_[2]);
                  }
               }
               SimpleTextLog.getIns().log2("getMans12URls",_loc2_);
            }
            else if(_loc5_.resourceType == 13)
            {
               _loc2_["bytes"].push(_loc5_.getManBattleURL() + ".swf");
               _loc6_ = _loc5_.getManBattle2URL();
               if(_loc6_)
               {
                  for each(var _loc7_:String in _loc6_)
                  {
                     _loc2_["bytes"].push(_loc7_ + ".swf");
                  }
               }
               SimpleTextLog.getIns().log2("getMans13URls",_loc2_);
            }
            _loc8_++;
         }
         return _loc2_;
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc10_:String = null;
         var _loc2_:AssetItem = null;
         _loc10_ = null;
         var _loc6_:Array = null;
         var _loc8_:Object = null;
         var _loc7_:Boolean = false;
         if(this.url12s.length > 0)
         {
            _loc11_ = 0;
            while(_loc11_ < _mans.length)
            {
               _loc9_ = int(_mans[_loc11_]);
               _loc4_ = ManModelManager.getIns().getManById(_loc9_,null).resourcesId;
               _loc5_ = ResourceManager.getIns().getResourcesByID(_loc4_);
               if(_loc5_.resourceType == 12 || _loc5_.resourceType == 13)
               {
                  if(_loc5_.resourceType == 12)
                  {
                     _loc10_ = _loc5_.getManBattleURL();
                     _loc2_ = AssetManager.getIns().getAsset(_loc10_);
                     DragonResourceManager.getIns().buildRes(_loc10_,_loc2_.data);
                  }
                  else if(_loc5_.resourceType == 13)
                  {
                     _loc10_ = _loc5_.getManBattleURL();
                     _loc6_ = [_loc10_ + "_skeleton.json",_loc10_ + "_texture.json",_loc10_ + "_texture.png"];
                     DragonResourceManager.getIns().build13(_loc10_);
                  }
                  _loc8_ = _loc5_.getManBattle2URL();
                  if(_loc8_)
                  {
                     for each(var _loc3_:String in _loc8_)
                     {
                        DragonResourceManager.getIns().build13(_loc3_);
                     }
                  }
               }
               _loc11_++;
            }
            _loc7_ = DragonResourceManager.getIns().getAllReady();
            SimpleTextLog.getIns().log2("getAllReady===",_loc7_);
            if(_loc7_)
            {
               setTimeout(onLoadC1,100);
            }
            else
            {
               this.checkDragon();
            }
         }
         else
         {
            setTimeout(onLoadC1,100);
         }
      }
      
      private function checkDragon() : void
      {
         var _loc1_:Boolean = DragonResourceManager.getIns().getAllReady();
         SimpleTextLog.getIns().log2("getAllReady===",_loc1_);
         if(_loc1_)
         {
            setTimeout(onLoadC1,100);
         }
         else
         {
            setTimeout(checkDragon,100);
         }
      }
      
      private function onLoadC1() : void
      {
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc13_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc5_:String = null;
         var _loc8_:AssetItem = null;
         var _loc12_:Boolean = false;
         var _loc11_:Array = null;
         var _loc7_:UserVO = null;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         _loc3_ = _mans;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc13_ = int(_loc3_[_loc6_]);
            if(isRole(_loc13_) == false)
            {
               if(levo)
               {
                  if(_newarr)
                  {
                     _newarr.push(_loc13_);
                  }
               }
            }
            _loc10_ = ManModelManager.getIns().getManById(_loc13_,null).resourcesId;
            _loc2_ = ResourceManager.getIns().getResourcesByID(_loc10_);
            _loc5_ = _loc2_.getManBattleURLS()[0];
            _loc8_ = AssetManager.getIns().getAsset(_loc5_);
            _loc12_ = false;
            _loc11_ = ["idle","walk","attack1","attack2","attack3","attack4","attack5","runNormal","hurtStand","dead"];
            _loc11_ = null;
            _loc12_ = false;
            ManResourceManager.getIns().buildResourceByMan(_loc13_,_loc8_,!_loc12_ ? true : false,1,_loc12_,false,false,null);
            _loc7_ = new UserVO();
            _loc7_.equipments = new Equipment();
            ManResourceManager.getIns().buildResourceByRoleInBattle(100,_loc13_,null,_loc7_,false,false);
            _loc6_++;
         }
         _loc4_ = 0;
         while(_loc4_ < szurl.length)
         {
            _loc1_ = SkillModelManager.getIns().getSkillConfigVOByID(szurl[_loc4_]).resourceId;
            if(_loc1_ > 0)
            {
               _loc2_ = ResourceManager.getIns().getResourcesByID(_loc1_);
               if(_loc2_ && _loc2_.battle)
               {
                  _loc5_ = AssetsURL.getAssetsUrl("skill/" + _loc2_.battle);
                  _loc8_ = AssetManager.getIns().getAsset(_loc5_);
                  ManResourceManager.getIns().buildResourceByMan(szurl[_loc4_],_loc8_,false,1,_loc12_);
               }
            }
            _loc4_++;
         }
         SimpleTextLog.getIns().log2("GoInBattleCmd onLoadC1",getTimer() - _lastTime);
         var _loc9_:Number = System.totalMemory / 1024 / 1024 - 156;
         trace(System.totalMemory / 1024 / 1024);
         SimpleTextLog.getIns().log2("==========资源大小",Math.round(_loc9_ * 100) / 100 + "M");
      }
      
      private function isRole(param1:int) : Boolean
      {
         var _loc2_:RoleConfigVO = ManModelManager.getIns().getManById(param1,null);
         if(_loc2_ is MonsterConfigVO || _loc2_ is PetConfigVO || _loc2_ is NpcConfigVO || _loc2_ is HorseConfigVO)
         {
            return false;
         }
         return true;
      }
   }
}

